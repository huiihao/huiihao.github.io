#!/usr/bin/env ruby
# frozen_string_literal: true
#
# 从 OpenAlex 拉每篇论文的被引次数，写成 _data/citations.json。
#
# 为什么不用 Google Scholar：它没有公开 API，抓网页需要过 CAPTCHA，
# 从 GitHub Actions 的机房 IP 基本必被拦。OpenAlex 免费、无需 token、
# 覆盖全，适合每次构建刷一遍。两个库的口径不完全一样（Scholar 通常偏高），
# 所以页面上会注明来源。
#
# DOI 不在这里另存一份：直接从 _tabs/about.md 里扫 https://doi.org/...
# 新加一篇带 DOI 的论文，下次构建就自动带上引用数。
#
# 用法：
#   ruby tools/fetch-citations.rb
#   ruby tools/fetch-citations.rb --dump
#
# 失败时保留原有条目（单个 DOI 失败只保留它自己那条），退出码 0。

require 'net/http'
require 'json'
require 'uri'
require 'time'
require 'cgi'

ROOT = File.expand_path('..', __dir__)
ABOUT = File.join(ROOT, '_tabs', 'about.md')
OUT = File.join(ROOT, '_data', 'citations.json')
API = 'https://api.openalex.org/works/doi:'
RETRIES = 3

def dois
  text = File.read(ABOUT)
  text.scan(%r{https://doi\.org/([^\s"'<>]+)})
      .flatten
      .map { |d| d.sub(/[),.;]+$/, '').downcase }
      .uniq
end

def get_json(url)
  attempt = 0
  begin
    attempt += 1
    uri = URI(url)
    req = Net::HTTP::Get.new(uri)
    req['Accept'] = 'application/json'
    res = Net::HTTP.start(uri.host, uri.port, use_ssl: true,
                          open_timeout: 15, read_timeout: 30) { |http| http.request(req) }

    return nil if res.code.to_i == 404 # 这个 DOI 不在库里，不是错误

    unless res.code.to_i == 200
      raise "GET #{url} -> HTTP #{res.code}: #{res.body.to_s[0, 200]}"
    end

    JSON.parse(res.body)
  rescue StandardError => e
    raise if attempt >= RETRIES

    wait = attempt * 3
    warn "  #{e.message[0, 120]}（第 #{attempt} 次，#{wait}s 后重试）"
    sleep wait
    retry
  end
end

def load_previous
  return {} unless File.exist?(OUT)

  JSON.parse(File.read(OUT)).fetch('papers', {})
rescue StandardError
  {}
end

def main
  list = dois
  if list.empty?
    warn '_tabs/about.md 里没找到 DOI，跳过'
    return
  end

  previous = load_previous
  papers = {}

  list.each do |doi|
    rec = get_json("#{API}#{CGI.escape(doi)}?select=doi,cited_by_count,publication_year,title")

    if rec.nil?
      warn "  #{doi}: OpenAlex 里没有，保留旧值"
      papers[doi] = previous[doi] if previous[doi]
      next
    end

    papers[doi] = {
      'count' => rec['cited_by_count'].to_i,
      'year' => rec['publication_year'],
      'title' => rec['title']
    }
    puts format('  %-42s %3d', doi, rec['cited_by_count'].to_i)
  end

  if ARGV.include?('--dump')
    puts JSON.pretty_generate('papers' => papers)
  end

  total = papers.values.sum { |p| p['count'].to_i }
  payload = {
    'source' => 'OpenAlex',
    'source_url' => 'https://openalex.org',
    'updated_at' => Time.now.utc.strftime('%Y-%m-%dT%H:%M:%SZ'),
    'total' => total,
    'papers' => papers
  }

  File.write(OUT, JSON.pretty_generate(payload) + "\n")
  puts "写入 #{OUT}：#{papers.size} 篇，共被引 #{total} 次"
rescue StandardError => e
  # 构建不能因为引用数挂掉
  warn "引用数拉取失败：#{e.class}: #{e.message}"
  warn '保留 _data/citations.json 原有内容。'
end

main if $PROGRAM_NAME == __FILE__

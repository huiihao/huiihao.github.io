#!/usr/bin/env ruby
# frozen_string_literal: true
#
# 把本机 Claude Code 已安装的 skills（默认 ~/.claude/skills）同步进站点：
#
#   _data/skills.yml            /resources/ 渲染卡片用的元数据
#   assets/data/skills.json     弹窗里展示的正文 HTML 与文件清单
#   assets/skills/<name>/       原始文件拷贝（SKILL.md 去掉 YAML front matter，
#                               不然 Jekyll 会把带 front matter 的 .md 当页面渲染）
#
# 用法：
#   ruby tools/sync-skills.rb
#   CLAUDE_SKILLS_DIR=/path/to/skills ruby tools/sync-skills.rb
#
# 加分页/改分类：改下面的 CATEGORY_BY_NAME 或 guess_category。
# ~/.claude/skills 下的条目大多是指向外部的符号链接，这里用 realpath 解引用后复制。

require 'fileutils'
require 'json'
require 'yaml'
require 'kramdown'
require 'kramdown-parser-gfm'

ROOT = File.expand_path('..', __dir__)
SRC = File.expand_path(ENV['CLAUDE_SKILLS_DIR'] || '~/.claude/skills')
DEST_SKILLS = File.join(ROOT, 'assets', 'skills')
DATA_OUT = File.join(ROOT, '_data', 'skills.yml')
JSON_OUT = File.join(ROOT, 'assets', 'data', 'skills.json')

CATEGORIES = [
  %w[quant 量化金融],
  %w[docs 文档演示],
  %w[design 视觉设计],
  %w[dev 开发工程],
  %w[workflow 工作流与写作],
].freeze

# 已安装技能的显式归类。新装的技能没在这里也没关系，会走 guess_category。
CATEGORY_BY_NAME = {
  # 量化金融
  'grad-fama-french' => 'quant',
  'quantitative-research' => 'quant',
  'sickn33-antigravity-awesome-skills-quant-analyst' => 'quant',

  # 文档演示
  'daymade-claude-code-skills-ppt-creator' => 'docs',
  'doc-coauthoring' => 'docs',
  'doc-parser' => 'docs',
  'docx' => 'docs',
  'internal-comms' => 'docs',
  'minimax-ai-skills-slide-making-skill' => 'docs',
  'pdf' => 'docs',
  'pptx' => 'docs',
  'presentation-deck' => 'docs',
  'xlsx' => 'docs',

  # 视觉设计
  '3d-modeling' => 'design',
  'ai-image-generation' => 'design',
  'algorithmic-art' => 'design',
  'brand-guidelines' => 'design',
  'canvas-design' => 'design',
  'character-design-sheet' => 'design',
  'frontend-design' => 'design',
  'minimax-ai-skills-color-font-skill' => 'design',
  'prototype' => 'design',
  'slack-gif-creator' => 'design',
  'theme-factory' => 'design',
  'ui-design' => 'design',
  'web-design-guidelines' => 'design',

  # 开发工程
  'claude-api' => 'dev',
  'codebase-design' => 'dev',
  'diagnosing-bugs' => 'dev',
  'domain-modeling' => 'dev',
  'git-guardrails-claude-code' => 'dev',
  'improve-codebase-architecture' => 'dev',
  'karpathy-guidelines' => 'dev',
  'mcp-builder' => 'dev',
  'migrate-to-shoehorn' => 'dev',
  'scaffold-exercises' => 'dev',
  'scrapy-web-scraping' => 'dev',
  'setup-pre-commit' => 'dev',
  'tdd' => 'dev',
  'tech-leads-club-agent-skills-mermaid-studio' => 'dev',
  'web-artifacts-builder' => 'dev',
  'web-reader' => 'dev',
  'web-scraping' => 'dev',
  'webapp-testing' => 'dev',

  # 工作流与写作
  'ask-matt' => 'workflow',
  'find-skills' => 'workflow',
  'grill-me' => 'workflow',
  'grill-with-docs' => 'workflow',
  'grilling' => 'workflow',
  'handoff' => 'workflow',
  'setup-matt-pocock-skills' => 'workflow',
  'skill-creator' => 'workflow',
  'stop-slop' => 'workflow',
  'teach' => 'workflow',
  'template-skill' => 'workflow',
  'to-issues' => 'workflow',
  'to-prd' => 'workflow',
  'triage' => 'workflow',
  'writing-great-skills' => 'workflow',
}.freeze

def guess_category(name, desc)
  return 'quant' if name.start_with?('hithink-finance-')

  text = "#{name} #{desc}".downcase
  return 'quant' if text =~ /quant|trading|finance|fama|stock|invest|投资|金融|交易/
  return 'docs' if text =~ /doc|word|ppt|slide|pdf|excel|sheet|presentation|文档|演示|表格/
  return 'design' if text =~ /design|art|image|frontend|css|html|color|font|设计/
  return 'dev' if text =~ /code|git|test|debug|mcp|api|scrap|build|dev|架构|开发/

  'workflow'
end

def split_front_matter(text)
  text = text.gsub("\r\n", "\n")
  if text.start_with?("---\n")
    rest = text.sub(/\A---\n/, '')
    if (m = rest.match(/\A(.*?)\n---\s*\n?/m))
      return [m[1], m.post_match]
    end
  end
  ['', text]
end

def parse_meta(name, body, raw_fm)
  meta = {}
  begin
    parsed = YAML.safe_load(raw_fm, aliases: true)
    meta = parsed if parsed.is_a?(Hash)
  rescue StandardError
    # YAML 写坏的情况下兜底：抓 name / description 两行
    meta['name'] = raw_fm[/^name:\s*(.+)$/, 1]
    meta['description'] = raw_fm[/^description:\s*(.+)$/, 1]
  end
  meta = {} unless meta.is_a?(Hash)

  desc = meta['description'].to_s.strip
  desc = desc.gsub(/\A["']|["']\z/, '').strip
  if desc.empty? || desc == '>' || desc == '|'
    # 有些 SKILL.md 的 description 是占位符，退而取正文第一段文字
    para = body.split(/\n\s*\n/).map(&:strip).find { |p| p !~ /\A[#>*\-\s]/ && p.length > 20 }
    desc = para.to_s.gsub(/\s+/, ' ').strip
  end
  desc = desc.gsub(/\s+/, ' ').strip

  title = meta['name'].to_s.strip
  title = name if title.empty?

  [title, desc]
end

def relative_link_prefix(baseurl, name)
  "#{baseurl}/assets/skills/#{name}/"
end

def rewrite_html_links(html, baseurl, name, skill_dir)
  prefix = relative_link_prefix(baseurl, name)
  html.gsub(/(href|src)="([^"]+)"/) do
    attr = Regexp.last_match(1)
    url = Regexp.last_match(2)
    if url =~ /\A(?:[a-z][a-z0-9+.-]*:|\/\/|\/|#|\?)/i
      "#{attr}=\"#{url}\""
    else
      clean = url.split('#').first.split('?').first.sub(%r{\A\./}, '')
      target = File.expand_path(clean, skill_dir)
      if target.start_with?(skill_dir) && File.file?(target)
        escaped = url.split('#', 2)
        anchor = escaped[1] ? "##{escaped[1]}" : ''
        "#{attr}=\"#{prefix}#{clean}#{anchor}\""
      else
        "#{attr}=\"#{url}\""
      end
    end
  end
end

def render_markdown(body)
  Kramdown::Document.new(
    body,
    input: 'GFM',
    hard_wrap: false,
    syntax_highlighter: nil,
    auto_ids: true
  ).to_html
end

def json_files(baseurl, name, dir)
  Dir.glob('**/*', File::FNM_DOTMATCH, base: dir)
     .reject { |p| p == '.' || p.end_with?('/') || File.basename(p).start_with?('.') }
     .select { |p| File.file?(File.join(dir, p)) }
     .sort
     .map { |p| { 'path' => p, 'url' => "#{baseurl}/assets/skills/#{name}/#{p}" } }
end

def apply_baseurl(baseurl, path)
  "#{baseurl}#{path}"
end

if __dir__ == File.expand_path(__dir__) && File.basename($PROGRAM_NAME) == File.basename(__FILE__)
  unless File.directory?(SRC)
    warn "找不到 skills 目录：#{SRC}（可以用 CLAUDE_SKILLS_DIR 指定）"
    exit 1
  end

  cfg = begin
    YAML.safe_load(File.read(File.join(ROOT, '_config.yml'))) || {}
  rescue StandardError
    {}
  end
  baseurl = cfg['baseurl'].to_s

  FileUtils.mkdir_p(File.dirname(DATA_OUT))
  FileUtils.mkdir_p(File.dirname(JSON_OUT))
  FileUtils.rm_rf(DEST_SKILLS)
  FileUtils.mkdir_p(DEST_SKILLS)

  entries = Dir.children(SRC).sort.select do |name|
    path = File.join(SRC, name)
    File.directory?(path) && !name.start_with?('.')
  end

  skills = []
  json = {}
  skipped = []

  entries.each do |name|
    real = File.realpath(File.join(SRC, name))
    skill_md = File.join(real, 'SKILL.md')
    unless File.file?(skill_md)
      skipped << name
      next
    end

    raw = File.read(skill_md, mode: 'r:bom|utf-8')
    raw_fm, body = split_front_matter(raw)
    title, desc = parse_meta(name, body, raw_fm)
    title = name if title.empty?

    category = CATEGORY_BY_NAME[title] || CATEGORY_BY_NAME[name] || guess_category(title, desc)

    # 拷贝全部文件（保留目录结构），SKILL.md 用去掉 front matter 的正文覆盖
    dest = File.join(DEST_SKILLS, name)
    FileUtils.cp_r(real, dest, preserve: true)
    # 技能目录里可能自带 .git（例如从仓库直接 clone 的 skill），
    # 留着会让站点仓库把它当成嵌套子仓库，拷贝后统一清掉。
    Dir.glob(File.join(dest, '**', '.git'), File::FNM_DOTMATCH).each do |g|
      FileUtils.rm_rf(g)
    end
    File.write(File.join(dest, 'SKILL.md'), body)

    html = render_markdown(body)
    html = rewrite_html_links(html, baseurl, name, real)

    skills << {
      'name' => name,
      'title' => title,
      'category' => category,
      'desc' => desc,
      'raw' => "#{baseurl}/assets/skills/#{name}/SKILL.md"
    }
    json[name] = {
      'category' => category,
      'desc' => desc,
      'html' => html,
      'files' => json_files(baseurl, name, real)
    }
  end

  order = CATEGORIES.map(&:first)
  skills.sort_by! { |s| [order.index(s['category']) || 99, s['name'].downcase] }
  counts = CATEGORIES.map do |key, label|
    { 'key' => key, 'label' => label, 'count' => skills.count { |s| s['category'] == key } }
  end

  data = {
    'updated' => Time.now.strftime('%Y-%m-%d'),
    'total' => skills.size,
    'categories' => counts,
    'skills' => skills
  }

  File.open(DATA_OUT, 'w:utf-8') do |f|
    f.puts '# 由 tools/sync-skills.rb 生成，不要手改。'
    f.puts '# 源：~/.claude/skills（或 CLAUDE_SKILLS_DIR），重跑脚本即可更新。'
    f.puts
    f.write(YAML.dump(data, line_width: -1).sub(/\A---\n/, ''))
  end

  File.write(JSON_OUT, JSON.generate({ 'generated' => data['updated'], 'skills' => json }))

  puts "同步 #{skills.size} 个 skills（跳过 #{skipped.size}）"
  counts.each { |c| puts format('  %-8s %s  %d', c['key'], c['label'], c['count']) }
  puts "  数据 -> #{DATA_OUT}"
  puts "  JSON -> #{JSON_OUT}"
  puts "  文件 -> #{DEST_SKILLS}"
end

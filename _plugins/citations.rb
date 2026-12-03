#!/usr/bin/env ruby
# frozen_string_literal: true
#
# 在 Publications 里每篇论文的 DOI 后面贴一个「被引 N」的小标签。
#
# 数字来自 _data/citations.json（tools/fetch-citations.rb 在构建前刷新）。
# 这里不写 Liquid 循环，而是等整页渲染完再往 HTML 里插：DOI 在正文里本来
# 就是链接，按 href 匹配即可，新增一篇论文不用改模板，只要带 DOI。
#
# 只在 :site, :post_render 阶段改 page.output——那时所有页面都渲染完、
# 还没开始写盘，改动才会落到 _site 里。

require 'json'

module Citations
  module_function

  def data(site)
    @data ||= begin
      path = File.join(site.source, '_data', 'citations.json')
      File.exist?(path) ? JSON.parse(File.read(path)) : {}
    rescue StandardError => e
      Jekyll.logger.warn('Citations:', "读不到 citations.json（#{e.message}）")
      {}
    end
  end

  def badge(rec, meta)
    count = rec['count'].to_i
    source = meta['source'] || 'OpenAlex'
    day = meta['updated_at'].to_s[0, 10]
    tip = "#{source}#{day.empty? ? '' : " · updated #{day}"}"
    %(<span class="abt-cites" title="#{tip}">Cited by <b>#{count}</b></span>)
  end

  # 只认 Publications 里那种 <span class="abt-doi"><a href="https://doi.org/…">DOI</a></span>。
  # 必须带上外层 span：首页那张偶极示意图的下方也有 doi.org 链接（参考文献），
  # 那里不该冒出被引数。顺带这也让替换幂等——贴过标签的就不再匹配了。
  def patch(html, site)
    meta = data(site)
    papers = meta['papers'] || {}
    return html if papers.empty?

    html.gsub(
      %r{(<span class="abt-doi">\s*<a\b[^>]*?href="https://doi\.org/([^"]+)"[^>]*>.*?</a>)(\s*</span>)}m
    ) do
      # 先把分组取出来：下面的 .sub 会重置 Regexp.last_match
      m = Regexp.last_match
      anchor, raw_doi, closing = m[1], m[2], m[3]
      doi = raw_doi.downcase.sub(/[?#].*\z/, '')
      rec = papers[doi]
      rec ? anchor + badge(rec, meta) + closing : anchor + closing
    end
  end
end

Jekyll::Hooks.register :site, :post_render do |site|
  docs = site.collections.values.flat_map(&:docs)
  (site.pages + docs).each do |page|
    next unless page.output&.include?('https://doi.org/')

    page.output = Citations.patch(page.output, site)
  end
end

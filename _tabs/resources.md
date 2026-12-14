---
title: Resources
icon: fas fa-compass
order: 6
toc: false
---

{% assign groups = site.data.resources %}
{% assign total = 0 %}
{% for g in groups %}
  {% assign total = total | plus: g.items.size %}
{% endfor %}

<div id="resource-hub" data-total="{{ total }}">
  <p class="rh-intro">
    索引、工具、笔记库和一些常翻的外部入口。数据来自
    <code>_data/resources.yml</code>，改一行就能加一条。
  </p>
  <p class="rh-meta">{{ groups.size }} 个分组 · {{ total }} 条</p>

  <div class="rh-toolbar">
    <label class="rh-search">
      <i class="fas fa-search" aria-hidden="true"></i>
      <input
        id="rh-q"
        type="search"
        placeholder="搜索名称、说明、标签…"
        autocomplete="off"
        spellcheck="false"
        aria-label="搜索资源"
      >
    </label>

    <div class="rh-chips" role="group" aria-label="按分组筛选">
      <button type="button" class="rh-chip is-active" data-group="all">
        全部 <span class="rh-n">{{ total }}</span>
      </button>
      {% for g in groups %}
        <button type="button" class="rh-chip" data-group="{{ g.slug }}">
          {{ g.category }} <span class="rh-n">{{ g.items.size }}</span>
        </button>
      {% endfor %}
    </div>
  </div>

  <p class="rh-empty" hidden>没有匹配的条目，换个关键词试试。</p>

  {% for g in groups %}
    <section class="rh-group" data-group="{{ g.slug }}">
      <h2 class="rh-group-title">
        {{ g.category }}
        <span class="rh-count">{{ g.items.size }}</span>
      </h2>
      {% if g.note %}<p class="rh-group-note">{{ g.note }}</p>{% endif %}

      <ul class="rh-list">
        {% for it in g.items %}
          {% assign host = it.url | split: '//' | last | split: '/' | first %}
          {% capture hay %}{{ it.name }} {{ it.desc }} {{ it.tags | join: ' ' }} {{ host }}{% endcapture %}
          <li
            class="rh-item"
            data-group="{{ g.slug }}"
            data-hay="{{ hay | downcase | escape }}"
          >
            <div class="rh-head">
              <a class="rh-name" href="{{ it.url }}" target="_blank" rel="noopener">{{ it.name }}</a>
              {% if it.badge %}<span class="rh-badge">{{ it.badge }}</span>{% endif %}
            </div>
            <p class="rh-desc">{{ it.desc }}</p>
            <p class="rh-foot">
              <span class="rh-host">{{ host }}</span>
              {% for t in it.tags %}<span class="rh-tag">#{{ t }}</span>{% endfor %}
            </p>
          </li>
        {% endfor %}
      </ul>
    </section>
  {% endfor %}

  <details class="rh-help">
    <summary>怎么加一条</summary>
    <p>
      编辑 <code>_data/resources.yml</code>，在对应分组的 <code>items</code> 里追加
      <code>name</code> / <code>url</code> / <code>desc</code> 三项，可选
      <code>tags</code> 和 <code>badge</code>。要新开一组，就在文件末尾追加一个
      <code>{category, slug, note, items}</code> 块。推上去之后 Pages 会自动重建。
    </p>
  </details>
</div>

<script src="{{ '/assets/js/resources.js' | relative_url }}" defer></script>

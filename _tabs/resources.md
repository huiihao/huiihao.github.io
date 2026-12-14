---
title: Resources
icon: fas fa-compass
order: 6
toc: false
---

{% assign groups = site.data.resources %}
{% assign skills = site.data.skills.skills %}
{% assign skills_categories = site.data.skills.categories %}
{% assign skills_total = site.data.skills.total %}
{% assign total = 0 %}
{% for g in groups %}
  {% assign total = total | plus: g.items.size %}
{% endfor %}

<div
  id="resource-hub"
  data-total="{{ total }}"
  data-skills-url="{{ '/assets/data/skills.json' | relative_url }}"
>
  <header class="rh-hero">
    <div class="rh-hero-main">
      <p class="rh-eyebrow">Resource Hub</p>
      <p class="rh-lead">
        索引、工具、笔记库，以及本机 Claude 里装好的 Skills。链接来自
        <code>_data/resources.yml</code>，Skills 用 <code>tools/sync-skills.rb</code>
        从 <code>~/.claude/skills</code> 同步。
      </p>
    </div>
    <div class="rh-stats">
      <div class="rh-stat">
        <span class="rh-stat-n">{{ total }}</span>
        <span class="rh-stat-l">链接</span>
      </div>
      <div class="rh-stat">
        <span class="rh-stat-n">{{ groups.size }}</span>
        <span class="rh-stat-l">分组</span>
      </div>
      <div class="rh-stat">
        <span class="rh-stat-n">{{ skills_total }}</span>
        <span class="rh-stat-l">Skills</span>
      </div>
    </div>
  </header>

  <div class="rh-toolbar">
    <label class="rh-search">
      <i class="fas fa-magnifying-glass" aria-hidden="true"></i>
      <input
        id="rh-q"
        type="search"
        placeholder="搜索链接、说明、标签或技能…"
        autocomplete="off"
        spellcheck="false"
        aria-label="搜索资源与 Skills"
      >
      <kbd class="rh-key" aria-hidden="true">/</kbd>
    </label>
    <p class="rh-result" id="rh-result" aria-live="polite">
      {{ total }} 条链接 · {{ skills_total }} 个 Skills
    </p>
  </div>

  <div class="rh-chips" data-chips="links" role="group" aria-label="按分组筛选链接">
    <button type="button" class="rh-chip is-active" data-group="all">
      全部 <span class="rh-n">{{ total }}</span>
    </button>
    {% for g in groups %}
      <button type="button" class="rh-chip" data-group="{{ g.slug }}">
        {{ g.category }} <span class="rh-n">{{ g.items.size }}</span>
      </button>
    {% endfor %}
  </div>

  <div id="rh-links">
    {% for g in groups %}
      <section class="rh-group" data-group="{{ g.slug }}">
        <div class="rh-group-head">
          <span class="rh-group-icon" aria-hidden="true">
            <i class="{{ g.icon | default: 'fas fa-link' }}"></i>
          </span>
          <div class="rh-group-text">
            <h2 class="rh-group-title">
              {{ g.category }}
              <span class="rh-count">{{ g.items.size }}</span>
            </h2>
            {% if g.note %}<p class="rh-group-note">{{ g.note }}</p>{% endif %}
          </div>
        </div>

        <div class="rh-grid">
          {% for it in g.items %}
            {% assign host = it.url | split: '//' | last | split: '/' | first %}
            {% capture hay %}{{ it.name }} {{ it.desc }} {{ it.tags | join: ' ' }} {{ host }} {{ it.badge }}{% endcapture %}
            <a
              class="rh-item"
              href="{{ it.url }}"
              target="_blank"
              rel="noopener"
              data-group="{{ g.slug }}"
              data-hay="{{ hay | downcase | escape }}"
            >
              <span class="rh-item-top">
                <span class="rh-name">{{ it.name }}</span>
                {% if it.badge %}<span class="rh-badge">{{ it.badge }}</span>{% endif %}
              </span>
              <span class="rh-desc">{{ it.desc }}</span>
              <span class="rh-foot">
                <span class="rh-host">{{ host }}</span>
                {% for t in it.tags %}<span class="rh-tag">#{{ t }}</span>{% endfor %}
              </span>
              <i class="fas fa-arrow-up-right-from-square rh-go" aria-hidden="true"></i>
            </a>
          {% endfor %}
        </div>
      </section>
    {% endfor %}
    <p class="rh-empty" id="rh-empty-links" hidden>
      没有匹配的链接，换个关键词试试。
    </p>
  </div>

  <section class="rh-skills" id="rh-skills" aria-labelledby="rh-skills-title">
    <div class="rh-group-head">
      <span class="rh-group-icon rh-group-icon--skills" aria-hidden="true">
        <i class="fas fa-wand-magic-sparkles"></i>
      </span>
      <div class="rh-group-text">
        <h2 class="rh-group-title" id="rh-skills-title">
          Claude Skills
          <span class="rh-count" id="rh-skills-count">{{ skills_total }}</span>
        </h2>
        <p class="rh-group-note">
          本机 <code>~/.claude/skills</code> 里装好的技能 · 同步于 {{ site.data.skills.updated }} ·
          点开卡片查看完整 SKILL.md
        </p>
      </div>
    </div>

    <div class="rh-chips" data-chips="skills" role="group" aria-label="按类别筛选 Skills">
      <button type="button" class="rh-chip is-active" data-cat="all">
        全部 <span class="rh-n">{{ skills_total }}</span>
      </button>
      {% for c in skills_categories %}
        <button type="button" class="rh-chip" data-cat="{{ c.key }}">
          {{ c.label }} <span class="rh-n">{{ c.count }}</span>
        </button>
      {% endfor %}
    </div>

    <div class="rh-grid rh-grid--skills" id="rh-skill-grid">
      {% for s in skills %}
        {% assign cat_label = '' %}
        {% for c in skills_categories %}
          {% if c.key == s.category %}{% assign cat_label = c.label %}{% endif %}
        {% endfor %}
        {% capture shay %}{{ s.name }} {{ s.desc }} {{ s.category }} {{ cat_label }}{% endcapture %}
        <button
          type="button"
          class="rh-skill"
          data-skill="{{ s.name }}"
          data-cat="{{ s.category }}"
          data-hay="{{ shay | downcase | escape }}"
          aria-haspopup="dialog"
        >
          <span class="rh-skill-top">
            <span class="rh-skill-cat" data-cat="{{ s.category }}">{{ cat_label }}</span>
            <i class="fas fa-chevron-right rh-skill-go" aria-hidden="true"></i>
          </span>
          <span class="rh-skill-name">{{ s.name }}</span>
          <span class="rh-skill-desc">{{ s.desc }}</span>
        </button>
      {% endfor %}
    </div>
    <p class="rh-empty" id="rh-empty-skills" hidden>
      没有匹配的 Skill，换个关键词试试。
    </p>
  </section>

  <details class="rh-help">
    <summary>怎么加一条 / 更新 Skills</summary>
    <p>
      链接：编辑 <code>_data/resources.yml</code>，在对应分组的 <code>items</code> 里追加
      <code>name</code> / <code>url</code> / <code>desc</code>，可选 <code>tags</code> 和
      <code>badge</code>；新开一组就追加一个 <code>{category, slug, icon, note, items}</code> 块。
    </p>
    <p>
      Skills：在 <code>~/.claude/skills</code> 里装好后运行
      <code>ruby tools/sync-skills.rb</code>，脚本会把文件拷进 <code>assets/skills/</code>，
      并重写 <code>_data/skills.yml</code> 与 <code>assets/data/skills.json</code>。
      推上去之后 Pages 会自动重建。
    </p>
  </details>

<dialog id="rh-skill-modal" class="rh-modal" aria-labelledby="rh-modal-title">
  <div class="rh-modal-head">
    <div class="rh-modal-headings">
      <span class="rh-skill-cat" id="rh-modal-cat" data-cat=""></span>
      <h3 class="rh-modal-title" id="rh-modal-title"></h3>
    </div>
    <button type="button" class="rh-modal-close" aria-label="关闭">
      <i class="fas fa-xmark" aria-hidden="true"></i>
    </button>
  </div>
  <div class="rh-modal-body rh-md" id="rh-modal-body"></div>
  <div class="rh-modal-foot" id="rh-modal-foot"></div>
</dialog>
</div>

<script src="{{ '/assets/js/resources.js' | relative_url }}" defer></script>

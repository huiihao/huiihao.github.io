---
# the default layout is 'page'
icon: fas fa-info-circle
order: 4
---

<style>
/* ── shared variables ── */
.abt-badges {
  display: flex; flex-wrap: wrap; gap: 8px; margin: 14px 0 18px;
}
.abt-badge {
  display: inline-block;
  padding: 5px 14px; border-radius: 5px;
  font-size: 0.82rem; font-weight: 600;
  transition: transform 0.2s ease, box-shadow 0.2s ease;
}
.abt-badge:hover {
  transform: translateY(-1px);
  box-shadow: 0 3px 10px rgba(0,0,0,0.12);
}
.abt-badge a {
  color: #fff !important; text-decoration: none !important;
  border-bottom: none !important;
}

/* ── intro ── */
.abt-intro {
  font-size: 1.02rem; line-height: 1.65;
  margin-bottom: 6px;
}

/* ── research tags ── */
.abt-tags {
  display: flex; flex-wrap: wrap; gap: 8px; margin: 10px 0 18px;
}
.abt-tag {
  display: inline-flex; align-items: center; gap: 5px;
  font-size: 0.8rem; padding: 5px 12px;
  border-radius: 20px; font-weight: 500;
  border: 1px solid var(--card-border, #e0e0e0);
  background: var(--card-bg, #fafafa);
  color: var(--text-color, #333);
  transition: border-color 0.2s, background 0.2s;
}
.abt-tag:hover { border-color: #999; background: var(--sidebar-hover-bg, #f0f0f0); }

/* ── publications ── */
.abt-pubs { list-style: none; padding-left: 0; margin: 12px 0 0; }
.abt-pubs li {
  position: relative; padding: 8px 0 8px 18px;
  border-bottom: 1px solid rgba(128,128,128,0.12);
  font-size: 0.88rem; line-height: 1.55;
}
.abt-pubs li:last-child { border-bottom: none; }
.abt-pubs li::before {
  content: ''; position: absolute; left: 0; top: 15px;
  width: 6px; height: 6px; border-radius: 50%;
  background: var(--text-muted, #bbb);
}
.abt-pubs li.highlight::before {
  background: var(--link-color, #2a7ae2);
  box-shadow: 0 0 5px rgba(42,122,226,0.25);
}
.abt-jrn {
  font-weight: 700; font-size: 0.78rem; letter-spacing: 0.3px;
  display: inline-block; margin: 0 2px;
}
/* DOI + 引用数合成一枚玻璃胶囊：白边 + 极淡的底 + 一道内高光。
   引用数由 _plugins/citations.rb 在构建时插到 DOI 链接后面。 */
.abt-doi {
  display: inline-flex;
  align-items: baseline;
  margin-left: 4px;
  padding: 1px 10px;
  border-radius: 999px;
  border: 1px solid var(--chip-border, rgb(255 255 255 / 88%));
  background: var(--chip-bg, rgb(255 255 255 / 55%));
  box-shadow:
    var(--chip-shadow, 0 1px 3px rgb(0 0 0 / 8%)),
    inset 0 1px 0 var(--chip-border, rgb(255 255 255 / 88%));
  font-size: 0.72rem;
  line-height: 1.6;
  vertical-align: 1px;
}
/* 主题有一条 `.content a:not(.img-link)`（0,2,1）给正文链接加 border-bottom
   下划线并 display:block，放进胶囊会多出一条线、还会把胶囊撑高。
   选择器要写到同样具体度才压得住。 */
.abt-pubs .abt-doi a {
  display: inline;
  border-bottom: 0;
  color: var(--text-muted, #999);
  text-decoration: none;
}
.abt-pubs .abt-doi a:hover { color: var(--link-color, #2a7ae2); text-decoration: underline; }

.abt-cites {
  margin-left: 8px;
  padding-left: 8px;
  border-left: 1px solid var(--chip-divider, rgb(0 0 0 / 12%));
  font-size: 0.68rem;
  font-variant-numeric: tabular-nums;
  white-space: nowrap;
  color: var(--text-muted, #777);
}
/* 数字比标签重一档，视线先落到数上 */
.abt-cites b { margin-left: 2px; font-weight: 700; color: var(--text-color, #333); }
.abt-cites-total {
  margin: -4px 0 10px;
  font-size: 0.76rem;
  color: var(--text-muted, #888);
}
.abt-cites-total b { color: var(--text-color, #333); }

/* ── skills ── */
.abt-skills {
  display: flex; flex-wrap: wrap; gap: 8px; margin: 8px 0 10px;
}
.abt-skill {
  font-size: 0.8rem; padding: 5px 14px;
  border-radius: 20px; font-weight: 500;
  background: var(--card-bg, #f5f5f5);
  border: 1px solid var(--card-border, #e0e0e0);
  color: var(--text-color, #444);
}

/* ── interests ── */
.abt-interests {
  display: flex; flex-wrap: wrap; gap: 8px; margin: 8px 0 0;
}
.abt-interest {
  font-size: 0.82rem; padding: 5px 14px;
  border-radius: 20px; font-weight: 500;
  background: var(--card-bg, #fafafa);
  border: 1px solid var(--card-border, #e0e0e0);
  color: var(--text-color, #444);
  transition: transform 0.2s ease;
}
.abt-interest:hover { transform: scale(1.04); }

/* ── projects (refined from earlier) ── */
.prj-grid {
  display: grid; grid-template-columns: repeat(2, 1fr); gap: 14px; margin: 12px 0;
}
@media (max-width: 640px) { .prj-grid { grid-template-columns: 1fr; } }
.prj-card {
  display: flex; gap: 14px; align-items: flex-start;
  background: var(--card-bg, #fff);
  border: 1px solid var(--card-border, #e0e0e0);
  border-radius: 10px; padding: 18px 16px;
  transition: box-shadow 0.25s ease, transform 0.25s ease;
}
.prj-card:hover {
  box-shadow: 0 4px 20px rgba(0,0,0,0.08);
  transform: translateY(-2px);
}
.prj-icon {
  width: 48px; height: 48px; border-radius: 10px;
  display: flex; align-items: center; justify-content: center;
  font-size: 22px; flex-shrink: 0;
}
.prj-icon.qr  { background: #eef7ff; }
.prj-icon.agt { background-color: transparent; }
.prj-icon.dsh { background-color: transparent; }
.prj-icon.mus { background-color: transparent; }
.prj-icon.tex { background-color: transparent; }
/* 图标用 background-image 而不是 <img>：主题会把正文里的 <img> 包进
   <a class="popup img-link">，那层在 flex 容器里宽度塌成 0，再叠加
   loading="lazy" 就成了「零尺寸 → 不在视口 → 永不加载」的死循环。
   背景图不经过 refactor-content，也没有点击弹窗。 */
.prj-icon.has-img {
  padding: 0;
  background-size: cover;
  background-position: center;
  background-repeat: no-repeat;
}
.prj-name { font-weight: 700; font-size: 0.95rem; margin-bottom: 2px; }
.prj-desc {
  font-size: 0.8rem; color: var(--text-muted, #666);
  line-height: 1.45; margin-bottom: 6px;
}
.prj-tags { display: flex; flex-wrap: wrap; gap: 4px; margin-bottom: 6px; }
.prj-tag {
  font-size: 0.65rem; padding: 2px 8px; border-radius: 3px; font-weight: 500;
  background: var(--tag-bg, #f0f0f0); color: var(--tag-color, #555);
}
.prj-link {
  font-size: 0.75rem; font-weight: 600;
  color: var(--link-color, #2a7ae2); text-decoration: none;
}
.prj-link:hover { text-decoration: underline; }

/* ── open source contributions ── */
.osc-intro {
  font-size: 0.86rem; line-height: 1.6;
  color: var(--text-muted, #666); margin: 2px 0 10px;
}
.osc-summary { display: flex; flex-wrap: wrap; gap: 8px; margin: 0 0 4px; }
.osc-summary .osc-pill { margin-left: 0; }
/* 分组标题兼折叠开关：<details>/<summary>，不依赖 JS */
.osc-group { margin: 12px 0 0; border: 0; }
.osc-group > summary {
  display: flex; align-items: center; gap: 8px;
  padding: 9px 13px;
  border-radius: 9px;
  list-style: none; cursor: pointer;
  user-select: none;
  font-size: 0.78rem; font-weight: 700; letter-spacing: 0.5px;
  text-transform: uppercase; color: var(--text-muted, #888);
  background: color-mix(in srgb, currentColor 7%, transparent);
  transition: background 0.2s ease;
}
.osc-group > summary::-webkit-details-marker { display: none; }
.osc-group > summary::marker { content: none; }
.osc-group > summary:hover { background: color-mix(in srgb, currentColor 12%, transparent); }
.osc-group > summary:focus-visible { outline: 2px solid currentColor; outline-offset: 2px; }
.osc-group > summary::after {
  content: '';
  flex: 0 0 auto; margin-left: auto;
  width: 7px; height: 7px;
  border-right: 1.6px solid currentColor;
  border-bottom: 1.6px solid currentColor;
  transform: rotate(45deg) translate(-2px, -2px);
  transition: transform 0.25s ease;
}
.osc-group[open] > summary::after { transform: rotate(-135deg) translate(-2px, -2px); }
.osc-count {
  font-size: 0.66rem; font-weight: 700; letter-spacing: 0;
  padding: 1px 7px; border-radius: 20px;
  background: color-mix(in srgb, currentColor 12%, transparent);
}
.osc-group[open] > .osc-item:first-of-type { margin-top: 9px; }
.osc-group[open] > .osc-item { animation: osc-reveal 0.22s ease both; }
/* 只动 opacity：.osc-item:hover 自己要用 transform，别互相覆盖 */
@keyframes osc-reveal {
  from { opacity: 0; }
  to   { opacity: 1; }
}
.osc-item {
  padding: 11px 14px 10px;
  margin-bottom: 9px;
  border-radius: 9px;
  background: var(--card-bg, #fff);
  border: 1px solid rgba(128,128,128,0.2);
  border-left: 3px solid var(--osc-accent, #bbb);
  transition: box-shadow 0.25s ease, transform 0.25s ease;
}
.osc-item:hover {
  transform: translateX(2px);
  box-shadow: 0 3px 16px rgba(0,0,0,0.08);
}
.osc-item.merged   { --osc-accent: var(--prompt-tip-icon-color, #03b303); }
.osc-item.contrib  { --osc-accent: var(--prompt-warning-icon-color, #ef9c03); }
.osc-item.review   { --osc-accent: var(--prompt-info-icon-color, #0070cb); }
.osc-item.declined { --osc-accent: var(--prompt-danger-icon-color, #cd0202); }
.osc-item.closed   { --osc-accent: rgba(128,128,128,0.5); }

.osc-head {
  display: flex; flex-wrap: wrap; align-items: center; gap: 7px;
  margin-bottom: 4px;
}
.osc-repo { font-size: 0.85rem; font-weight: 700; }
.osc-stars { font-size: 0.68rem; color: var(--text-muted, #999); }
.osc-kind {
  font-size: 0.62rem; font-weight: 700; letter-spacing: 0.3px;
  padding: 1px 7px; border-radius: 4px;
  background: rgba(128,128,128,0.16); color: var(--text-muted, #666);
}
.osc-num { font-size: 0.7rem; font-weight: 600; color: var(--text-muted, #999); }
.osc-pill {
  margin-left: auto;
  font-size: 0.66rem; font-weight: 700;
  padding: 3px 10px; border-radius: 20px; white-space: nowrap;
}
.osc-pill.merged   { color: var(--prompt-tip-icon-color, #03b303);   background: var(--prompt-tip-bg, rgba(3,179,3,0.12)); }
.osc-pill.contrib  { color: var(--prompt-warning-icon-color, #ef9c03); background: var(--prompt-warning-bg, rgba(239,156,3,0.12)); }
.osc-pill.review   { color: var(--prompt-info-icon-color, #0070cb);  background: var(--prompt-info-bg, rgba(0,112,203,0.12)); }
.osc-pill.declined { color: var(--prompt-danger-icon-color, #cd0202); background: var(--prompt-danger-bg, rgba(205,2,2,0.1)); }
.osc-pill.closed   { color: var(--text-muted, #777); background: rgba(128,128,128,0.16); }

.osc-title {
  display: block; font-size: 0.82rem; font-weight: 500;
  line-height: 1.45; margin-bottom: 3px;
}
.osc-note {
  font-size: 0.75rem; line-height: 1.5;
  color: var(--text-muted, #777); margin-bottom: 5px;
}
.osc-meta {
  display: flex; flex-wrap: wrap; gap: 12px;
  font-size: 0.67rem; color: var(--text-muted, #999);
}
.osc-add { color: var(--prompt-tip-icon-color, #03b303); font-weight: 600; }
.osc-del { color: var(--prompt-danger-icon-color, #cd0202); font-weight: 600; }

@media (max-width: 640px) {
  .osc-item { padding: 10px 12px 9px; }
  .osc-pill { margin-left: 0; }
}

/* ── news ── */
.abt-news-section { margin: 12px 0 0; }
.abt-news-group { margin-bottom: 14px; }
.abt-news-group-title {
  font-size: 0.78rem; font-weight: 700; letter-spacing: 0.5px;
  color: var(--text-muted, #888); margin-bottom: 6px;
  text-transform: uppercase;
}
.abt-news-item {
  position: relative; padding: 5px 0 5px 16px;
  font-size: 0.84rem; line-height: 1.5;
  border-left: 2px solid var(--card-border, #e0e0e0);
}
.abt-news-item + .abt-news-item { margin-top: 1px; }
.abt-news-item a { font-weight: 600; }
.abt-news-item .news-meta {
  font-size: 0.7rem; color: var(--text-muted, #999); margin-left: 4px;
}
.abt-news-item .news-medal { margin-right: 2px; }

/* ── responsive ── */
@media (max-width: 500px) {
  .abt-badges { flex-direction: column; }
  .abt-badge { text-align: center; }
}
</style>

---

## 👋 Welcome

<p class="abt-intro">
I am <strong>Yihao Hu</strong>, a physicist by training. I received my Ph.D. from
<strong>Westlake University</strong> &amp; <strong>Zhejiang University</strong> in 2025, where I worked with
<a href="https://liutheory.westlake.edu.cn/" target="_blank" rel="noopener">Prof. Shi Liu</a>
on multiscale simulations of ferroelectrics — training machine-learning force fields to watch how
thousands of atoms move <em>together</em>, which led to finding a
<a href="/posts/PRL-published/">spiral of electric dipoles</a> hidden in the most ordinary ferroelectric, PbTiO<sub>3</sub>.
</p>
<p class="abt-intro">
I now work in <strong>quantitative investment</strong> in Hangzhou. Different subject, same instinct:
model the whole system, and look for the signal in the noise.
</p>

<div class="abt-badges">
  <span class="abt-badge" style="background: linear-gradient(120deg, #2c3e50, #3498db);">
    <a href="/assets/files/cv_20260615.pdf" target="_blank">📄 CV / 简历</a>
  </span>
  <span class="abt-badge" style="background: linear-gradient(120deg, #00498F, #34A853);">
    <a href="https://scholar.google.com/citations?hl=zh-CN&authuser=1&user=JHcBJxIAAAAJ">📚 Google Scholar</a>
  </span>
</div>

## 🔬 Research Interests

<div class="abt-tags">
  <span class="abt-tag">⚛️ Multi-scale simulations of ferroelectrics</span>
  <span class="abt-tag">🤖 Machine learning force field development</span>
  <span class="abt-tag">📈 Quantitative Investment</span>
</div>

## 📄 Publications

{% assign cites = site.data.citations %}
{% if cites.total %}
<p class="abt-cites-total">
  共 <b>{{ cites.total }}</b> 次引用 · 数据来自
  <a href="{{ cites.source_url }}" target="_blank" rel="noopener">{{ cites.source }}</a>，每次构建刷新
</p>
{% endif %}

<ul class="abt-pubs">
  <li class="highlight">
    <b><u>Yihao Hu</u></b>*, and Shi Liu*,
    "Double Helix of Atomic Displacements in Ferroelectric PbTiO<sub>3</sub>",
    <span class="abt-jrn" style="color:#e70012;">Chin. Phys. Lett.</span> 42, 120707 (2025)
    <span class="abt-doi"><a href="https://doi.org/10.1088/0256-307X/42/12/120707">DOI <i class="fas fa-book-open" style="font-size:0.7rem;opacity:0.7;"></i></a></span>
  </li>
  <li>
    Yonghao Yao, Hui Liu*, <b><u>Yihao Hu</u></b>, Kaustuv Datta, Jiagang Wu, Yuanpeng Zhang, Matthew G. Tucker, Shi Liu, Joerg C. Neuefeind, Shujun Zhang, and Jun Chen*,
    "Fluctuating local polarization: a generic fingerprint for enhanced piezoelectricity in Pb-based and Pb-free perovskite ferroelectrics",
    <span class="abt-jrn" style="color:#008B8B;">Nat. Commun.</span> 16, 7442 (2025)
    <span class="abt-doi"><a href="https://doi.org/10.1038/s41467-025-62701-1">DOI <i class="fas fa-book-open" style="font-size:0.7rem;opacity:0.7;"></i></a></span>
  </li>
  <li class="highlight">
    Ching-Che Lin, <b><u>Yihao Hu</u></b>, Jaegyu Kim, Djamila Lou, Ashwath Bhat, Pravin Kavle, Tae Yeon Kim, Chris Dames, Shi Liu*, and Lane W. Martin*,
    "Domain-wall enhanced pyroelectricity",
    <span class="abt-jrn" style="color:#F18B1C;">Phys. Rev. X</span> 15, 011063 (2025)
    <span class="abt-doi"><a href="https://doi.org/10.1103/PhysRevX.15.011063">DOI <i class="fas fa-book-open" style="font-size:0.7rem;opacity:0.7;"></i></a></span>
  </li>
  <li>
    Hao Luo, Qi Liang, Anan Guo, Yimeng Yu, Haoyang Peng, Xiaoyi Gao, <b><u>Yihao Hu</u></b>, Xianli Su, Ctirad Uher, Yu Zheng, Dongwang Yang, Xiaolin Wang, Qingjie Zhang, Xinfeng Tang, Shi Liu, Gustaaf Van Tendeloo, Shujun Zhang* & Jinsong Wu*,
    "Current induced electromechanical strain in thin antipolar Ag<sub>2</sub>Se semiconductor",
    <span class="abt-jrn" style="color:#008B8B;">Nat. Commun.</span> 16, 1818 (2025)
    <span class="abt-doi"><a href="https://doi.org/10.1038/s41467-025-57057-5">DOI <i class="fas fa-book-open" style="font-size:0.7rem;opacity:0.7;"></i></a></span>
  </li>
  <li class="highlight">
    <b><u>Yihao Hu</u></b>, Jiyuan Yang, Shi Liu*,
    "Giant Piezoelectric Effects of Topological Structures in Stretched Ferroelectric Membranes",
    <span class="abt-jrn" style="color:#F18B1C;">Phys. Rev. Lett.</span> 133, 046802
    (<span style="color:#e70012;font-weight:700;font-style:italic;">Editors' Suggestion</span>)
    <span class="abt-doi"><a href="https://doi.org/10.1103/PhysRevLett.133.046802">DOI <i class="fas fa-book-open" style="font-size:0.7rem;opacity:0.7;"></i></a></span>
  </li>
  <li>
    Tingting Luo, Fanjie Xia, Quansheng Guo, Shi Liu*, <b><u>Yihao Hu</u></b>, Yaqiong Zhong, Junhao Qiu, Lin Liao, Wei Ji, Xianli Su, Jinsong Wu*, and Xinfeng Tang*,
    "Enhancing Thermoelectric Performance in Cubic CuCdInSe<sub>3</sub> Compounds via Pressure-Induced Twin Boundary Engineering",
    <span class="abt-jrn" style="color:#555;">ACS Appl. Energy Mater.</span> 6, 24, 12379–12388
    <span class="abt-doi"><a href="https://doi.org/10.1021/acsaem.3c02233">DOI <i class="fas fa-book-open" style="font-size:0.7rem;opacity:0.7;"></i></a></span>
  </li>
  <li>
    Tingting Luo<sup>†</sup>, <b><u>Yihao Hu</u></b><sup>†</sup>, Shi Liu, Fanjie Xia, Junhao Qiu, Haoyang Peng, Keke Liu, Quansheng Guo, XingZhong Li, Dongwang Yang, Xianli Su*, Jinsong Wu*, Xinfeng Tang*,
    "Entropy-driven structural transition from tetragonal to cubic phase: High thermoelectric performance of CuCdInSe<sub>3</sub> compound",
    <span class="abt-jrn" style="color:#555;">Mater. Today Phys.</span> 37, 101211
    <span class="abt-doi"><a href="https://doi.org/10.1016/j.mtphys.2023.101211">DOI <i class="fas fa-book-open" style="font-size:0.7rem;opacity:0.7;"></i></a></span>
  </li>
  <li>
    Changming Ke, <b><u>Yihao Hu</u></b> and Shi Liu*,
    "Depolarization Induced III-V Triatomic Layers with Tristable Polarization States",
    <span class="abt-jrn" style="color:#555;">Nanoscale Horiz.</span> 8, 616-623
    <span class="abt-doi"><a href="https://doi.org/10.1039/D3NH00026E">DOI <i class="fas fa-book-open" style="font-size:0.7rem;opacity:0.7;"></i></a></span>
  </li>
  <li>
    Jiawei Huang<sup>†</sup>, <b><u>Yihao Hu</u></b><sup>†</sup>, and Shi Liu*,
    "Origin of ferroelectricity in magnesium doped zinc oxide",
    <span class="abt-jrn" style="color:#F18B1C;">Phys. Rev. B</span> 106, 144106
    <span class="abt-doi"><a href="https://doi.org/10.1103/PhysRevB.106.144106">DOI <i class="fas fa-book-open" style="font-size:0.7rem;opacity:0.7;"></i></a></span>
  </li>
  <li>
    Zijun Zhang<sup>†</sup>, Xing Chen<sup>†</sup>, Xiaoming Shi<sup>†</sup>, <b><u>Yihao Hu</u></b>, Jiawei Huang, Shi Liu, Zhaohui Ren, Houbing Huang, Gaorong Han, Gustaaf Van Tendeloo, Ze Zhang, He Tian*,
    "Morphotropic phase boundary in pure perovskite lead titanate at room temperature",
    <span class="abt-jrn" style="color:#555;">Mater. Today Nano</span> 20, 100275
    <span class="abt-doi"><a href="https://doi.org/10.1016/j.mtnano.2022.100275">DOI <i class="fas fa-book-open" style="font-size:0.7rem;opacity:0.7;"></i></a></span>
  </li>
  <li class="highlight">
    <span style="color:#F18B1C;font-weight:700;font-style:italic;">[Book]</span> "电子材料计算", 刘仕 (<b><u>Yihao Hu</u></b>: 全局整合编写), 施建章, 彭仁赐, etc., 清华大学出版社, ISBN: 978-7-3026-7887-8
  </li>
  <li class="highlight">
    <span style="color:#F18B1C;font-weight:700;font-style:italic;">[Book Chapter]</span> "Multiscale simulations of ferroelectric oxides", Jiawei Huang, Zhuang Qian, <b><u>Yihao Hu</u></b>, Qisheng Yu and Shi Liu, Ferroelectrics: Advances in fundamental studies and emerging applications, ISBN: 978-0-7503-3975-9
  </li>
</ul>

---

{% include dipole-spiral-poster.html %}

## 🛠 Skills

<div class="abt-skills">
  <span class="abt-skill">🐍 Python3 (ASE, Pymatgen)</span>
  <span class="abt-skill">⚡ VASP · DFT calculations</span>
  <span class="abt-skill">🧠 Deep Potential · ML force fields</span>
  <span class="abt-skill">📊 LAMMPS · MD simulations</span>
  <span class="abt-skill">🤖 AI-assisted workflows</span>
</div>

## 📰 News

<div class="abt-news-section">

  <div class="abt-news-group">
    <div class="abt-news-group-title">🏆 Dragon Boat · 龙舟</div>
    <div class="abt-news-item">
      <a href="https://www.ttb0571.com/content/2025-07/01/075814.html" target="_blank" rel="noopener">第二届国际名校生态赛舟会 · 与傅园慧同船</a>
      <span class="news-meta">2025.06 · 湖州吴兴西山漾</span><br>
      2025 中国名校水上运动公开赛 · 哈佛、剑桥、清北等 40 余支队伍
    </div>
    <div class="abt-news-item">
      <a href="https://www.westlake.edu.cn/news_events/westlakenews/people/202012/t20201202_7461.shtml" target="_blank" rel="noopener">西湖大学水上运动俱乐部"首战告捷"</a>
      <span class="news-meta">2020.10 · 长三角之心漾舟精英公开赛</span><br>
      <span class="news-medal">🥈</span>高校龙舟 二等奖 · 俱乐部成立半月首次出战
    </div>
    <div class="abt-news-item">
      <a href="https://www.tyys.zju.edu.cn/english/redir.php?catalog_id=191753&object_id=164696" target="_blank" rel="noopener">第八届全国大学生龙舟锦标赛</a>
      <span class="news-meta">2019.09 · 甘肃永靖</span><br>
      <span class="news-medal">🥈</span>混合组 100m 直道赛 第二名
      <span class="news-medal">🥉</span>混合组 500m 直道赛 第三名
      <span class="news-medal">🏅</span>混合组 200m 直道赛 第四名
    </div>
    <div class="abt-news-item">
      <a href="https://hndnews.com/p/261572.html" target="_blank" rel="noopener">2019 中华龙舟大赛 · 海南万宁站</a>
      <span class="news-meta">2019.03 · CCTV5 直播</span><br>
      <span class="news-medal">🥉</span>青少年男子组 100m 直道竞速 第三名
      <span class="news-medal">🏅</span>200m 第五名 · 500m 第六名
    </div>
    <div class="abt-news-item">
      <a href="https://www.tyys.zju.edu.cn/english/redir.php?catalog_id=50&object_id=81636" target="_blank" rel="noopener">东海世界名校龙舟赛</a>
      <span class="news-meta">2018.06 · 江苏连云港</span><br>
      <span class="news-medal">🥉</span>500m 第三名 · 200m 第四名
    </div>
  </div>

  <div class="abt-news-group">
    <div class="abt-news-group-title">🧗 Climbing · 攀岩</div>
    <div class="abt-news-item">
      <a href="https://www.tyys.zju.edu.cn/redir.php?catalog_id=172445&object_id=181276" target="_blank" rel="noopener">第十五届全国大学生攀岩锦标赛</a>
      <span class="news-meta">2017.11 · 合肥</span><br>
      甲A 男子速度赛 · 浙大攀岩队全国首秀
    </div>
  </div>

  <div class="abt-news-group">
    <div class="abt-news-group-title">🎓 Honors · 荣誉</div>
    <div class="abt-news-item">
      <a href="https://physics.zju.edu.cn/2024/0923/c70912a2965889/page.psp" target="_blank" rel="noopener">浙江大学国家奖学金</a>
      <span class="news-meta">2024</span>
    </div>
    <div class="abt-news-item">
      <a href="https://physics.zju.edu.cn/2025/0219/c70912a3017154/page.psp" target="_blank" rel="noopener">浙江大学优秀毕业研究生</a>
      <span class="news-meta">2025</span>
    </div>
    <div class="abt-news-item">
      <a href="https://tdli.sjtu.edu.cn/post/15194" target="_blank" rel="noopener">"论道"五校联合博士生学术论坛 · 优秀海报奖</a>
      <span class="news-meta">2024.12 · 上海交大李政道研究所</span>
    </div>
  </div>

  <div class="abt-news-group">
    <div class="abt-news-group-title">📡 Media · 报道</div>
    <div class="abt-news-item">
      <a href="https://www.westlake.edu.cn/news_events/westlakenews/people/202607/t20260723_68467.html" target="_blank" rel="noopener">从西湖博士毕业，他的下一站是基金公司</a>
      <span class="news-meta">2026.07 · 西湖大学人物专访</span><br>
      五年读博与螺旋铁电的发现 · 科研之外"专注地浪费时间"
    </div>
    <div class="abt-news-item">
      <a href="https://zhuanlan.zhihu.com/p/1994734744626287113" target="_blank" rel="noopener">研究快讯 | 钛酸铅中的双螺旋极化结构</a>
      <span class="news-meta">2026.01 · 中国物理快报（CPL）</span><br>
      论文官方解读 · 双螺旋由电 Dzyaloshinskii–Moriya 相互作用稳定
    </div>
    <div class="abt-news-item">
      <a href="https://paper.sciencenet.cn/htmlpaper/2024/7/2024729103511388111123.shtm" target="_blank" rel="noopener">西湖大学团队发现新型螺旋铁电结构</a>
      <span class="news-meta">2024.07 · 中国科学报 / 科学网</span><br>
      温才妃、刘逸飞报道 · 应变诱导螺旋铁电，压电系数超 320 pC/N
    </div>
    <div class="abt-news-item">
      <a href="https://h5.scimall.org.cn/news/detail?id=6327873" target="_blank" rel="noopener">西湖大学团队发现新型螺旋铁电结构</a>
      <span class="news-meta">2024.07 · 科技工作者之家（中国科协）</span>
    </div>
    <div class="abt-news-item">
      <a href="https://westlake.edu.cn/news_events/westlakenews/academics/202407/t20240726_41769.shtml" target="_blank" rel="noopener">AI助力，西湖大学刘仕团队发现螺旋铁电</a>
      <span class="news-meta">2024.07 · 西湖大学</span>
    </div>
    <div class="abt-news-item">
      <a href="https://en.westlake.edu.cn/news_events/westlakenews/research/202407/t20240729_41789.html" target="_blank" rel="noopener">Research Highlight: Dipole Spiral Discovery</a>
      <span class="news-meta">2024.07 · Westlake Univ. (EN)</span>
    </div>
    <div class="abt-news-item">
      <a href="https://dq.westlake.edu.cn/info/1152/2148.htm" target="_blank" rel="noopener">西湖大学理学院赴南方科技大学党建学术交流</a>
      <span class="news-meta">2024.06 · 理航先锋</span>
    </div>
  </div>

</div>

## 🚀 Projects

<div class="prj-grid" markdown="0">

<div class="prj-card">
  <div class="prj-icon qr"><img src="/assets/img/QRSync_icon.webp" alt="QRSync" style="width:100%;height:100%;object-fit:contain;border-radius:8px;"></div>
  <div>
    <div class="prj-name"><a href="https://github.com/huiihao/QRSync" target="_blank" rel="noopener">QRSync</a></div>
    <div class="prj-desc">基于二维码序列的离线文件传输工具，无需安装、无需网络、无需服务器。</div>
    <div class="prj-tags">
      <span class="prj-tag">Browser-based</span>
      <span class="prj-tag">Zero-install</span>
      <span class="prj-tag">Air-gapped</span>
    </div>
    <a class="prj-link" href="https://github.com/huiihao/QRSync" target="_blank" rel="noopener">📦 GitHub →</a>
  </div>
</div>

<div class="prj-card">
  <div class="prj-icon agt has-img" role="img" aria-label="Agent Street"
       style="background-image:url(/assets/img/projects/agent-street.png)"></div>
  <div>
    <div class="prj-name"><a href="https://github.com/huiihao/agent-street" target="_blank" rel="noopener">Agent Street</a></div>
    <div class="prj-desc">3D 生成式智能体小镇：16 位 MBTI 交易员在真实 K 线回放中交易，策略基因组靠盈亏强化、模仿与突变自我演化；四位观察者从不同学科视角解读涌现行为。附可复现实证研究与论文稿。</div>
    <div class="prj-tags">
      <span class="prj-tag">Generative Agents</span>
      <span class="prj-tag">Three.js</span>
      <span class="prj-tag">Strategy Evolution</span>
      <span class="prj-tag">Empirical Study</span>
    </div>
    <a class="prj-link" href="https://github.com/huiihao/agent-street" target="_blank" rel="noopener">📦 GitHub →</a>
  </div>
</div>

<div class="prj-card">
  <div class="prj-icon tex has-img" role="img" aria-label="ClaudeTex"
       style="background-image:url(/assets/img/projects/claudetex.png)"></div>
  <div>
    <div class="prj-name"><a href="https://github.com/huiihao/ClaudeTex" target="_blank" rel="noopener">ClaudeTex</a></div>
    <div class="prj-desc">给 Claude Code 写的 LaTeX 渲染插件：终端里把公式排成 Unicode 二维块，<code>/tex</code> 再用 KaTeX 在浏览器精确排版。零外部依赖。</div>
    <div class="prj-tags">
      <span class="prj-tag">Claude Code</span>
      <span class="prj-tag">LaTeX</span>
      <span class="prj-tag">TypeScript</span>
    </div>
    <a class="prj-link" href="https://github.com/huiihao/ClaudeTex" target="_blank" rel="noopener">📦 GitHub →</a>
  </div>
</div>

<div class="prj-card">
  <div class="prj-icon dsh has-img" role="img" aria-label="A-Share Dashboard"
       style="background-image:url(/assets/img/projects/a-share-dashboard.png)"></div>
  <div>
    <div class="prj-name"><a href="https://github.com/huiihao/a-share-realtime-dashboard" target="_blank" rel="noopener">A-Share Dashboard</a></div>
    <div class="prj-desc">A股实时看盘面板，多数据源量化基础设施。Bloomberg Terminal 风格。</div>
    <div class="prj-tags">
      <span class="prj-tag">Real-time</span>
      <span class="prj-tag">Quant</span>
      <span class="prj-tag">Dashboard</span>
    </div>
    <a class="prj-link" href="https://github.com/huiihao/a-share-realtime-dashboard" target="_blank" rel="noopener">📦 GitHub →</a>
  </div>
</div>

<div class="prj-card">
  <div class="prj-icon mus has-img" role="img" aria-label="EchoWave Music"
       style="background-image:url(/assets/img/projects/echowave.png)"></div>
  <div>
    <div class="prj-name"><a href="https://github.com/huiihao/EchoWave-Music" target="_blank" rel="noopener">EchoWave Music</a></div>
    <div class="prj-desc">在线音乐搜索与播放平台，5 音源聚合，Light/Dark 双主题，流媒体 + Karaoke 歌词同步。</div>
    <div class="prj-tags">
      <span class="prj-tag">Multi-source</span>
      <span class="prj-tag">Streaming</span>
      <span class="prj-tag">Flask</span>
    </div>
    <a class="prj-link" href="https://github.com/huiihao/EchoWave-Music" target="_blank" rel="noopener">📦 GitHub →</a>
  </div>
</div>

</div>

## 🌐 Open Source

<p class="osc-intro">
自建项目之外，我也向上游开源项目提交 PR / Issue。下面按状态列了 <b>21</b> 项：<b>8</b> 项已合并，<b>1</b> 项代码已进主线但 PR 未标记合并，<b>8</b> 项仍在评审中。
</p>

<div class="osc-summary" markdown="0">
  <span class="osc-pill merged">8 Merged</span>
  <span class="osc-pill contrib">1 Contributor</span>
  <span class="osc-pill review">8 Open</span>
  <span class="osc-pill closed">4 Closed</span>
</div>

<div class="osc-list" markdown="0">

  <details class="osc-group" open>
    <summary>
      <span class="osc-group-name">✅ Merged · 已合并</span>
      <span class="osc-count">8</span>
    </summary>

  <div class="osc-item merged">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/Henglie/Evihcra" target="_blank" rel="noopener">Henglie/Evihcra</a>
      <span class="osc-stars">★ 771</span>
      <span class="osc-kind">PR</span>
      <span class="osc-num">#9</span>
      <span class="osc-pill merged">Merged</span>
    </div>
    <a class="osc-title" href="https://github.com/Henglie/Evihcra/pull/9" target="_blank" rel="noopener">fix: write standard 7z directory metadata</a>
    <div class="osc-note">7z 输出把目录成员写成带尾部 <code>/</code> 的名字，也不写 <code>Attributes</code>。7-Zip 自己容错，但 py7zr 这类依赖属性的读取器会把目录当成空文件，解压时抛 <code>FileExistsError</code>。改为按 7-Zip 惯例写目录名，并补上 <code>EmptyStream</code> / <code>EmptyFile</code> 与目录的 <code>Attributes</code>。</div>
    <div class="osc-meta">
      <span><span class="osc-add">+228</span> <span class="osc-del">−8</span> · 6 files</span>
      <span>2026.12.04 merged</span>
    </div></div>

  <div class="osc-item merged">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/PC2005-cloud/dsh-pet" target="_blank" rel="noopener">PC2005-cloud/dsh-pet</a>
      <span class="osc-stars">★ 7.1k</span>
      <span class="osc-kind">PR</span>
      <span class="osc-num">#449</span>
      <span class="osc-pill merged">Merged</span>
    </div>
    <a class="osc-title" href="https://github.com/PC2005-cloud/dsh-pet/pull/449" target="_blank" rel="noopener">fix(settings): 删除实例后选中同种类剩余宠物</a>
    <div class="osc-note">同一个角色包里有两只实例时，删掉选中的那只后，代码把选中项设成过滤结果的第一只——拍平后内置宠物 <code>main</code> 通常排在最前，于是种类标签还停在角色包、表单却已经指向内置宠物，改名写错了对象。改成按当前种类挑剩余的第一只。</div>
    <div class="osc-meta">
      <span><span class="osc-add">+59</span> <span class="osc-del">−5</span> · 2 files</span>
      <span>2026.12.03 merged</span>
    </div></div>

  <div class="osc-item merged">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/Lee-xeo/Claude-Cage" target="_blank" rel="noopener">Lee-xeo/Claude-Cage</a>
      <span class="osc-stars">★ 10.1k</span>
      <span class="osc-kind">PR</span>
      <span class="osc-num">#1316</span>
      <span class="osc-pill merged">Merged</span>
    </div>
    <a class="osc-title" href="https://github.com/Lee-xeo/Claude-Cage/pull/1316" target="_blank" rel="noopener">fix(host): 修正 WSL2 内核识别并补充嵌套虚拟化指引</a>
    <div class="osc-note">原逻辑只把 release 里带 <code>WSL2</code> 的内核认作 WSL2，<code>4.19.x-microsoft-standard</code> 这类早期/自定义内核会被误判成 WSL1，于是在 <code>/dev/kvm</code> 缺失时错误地提示「请升级到 WSL2」。改为先匹配 <code>wsl2</code> / <code>microsoft-standard</code>，再退回 <code>microsoft</code> 判 WSL1。</div>
    <div class="osc-meta">
      <span><span class="osc-add">+44</span> <span class="osc-del">−6</span> · 2 files</span>
      <span>2026.12.02 merged</span>
    </div></div>

  <div class="osc-item merged">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/wxyhgk/retain-pdf" target="_blank" rel="noopener">wxyhgk/retain-pdf</a>
      <span class="osc-stars">★ 2.6k</span>
      <span class="osc-kind">PR</span>
      <span class="osc-num">#94</span>
      <span class="osc-pill merged">Merged</span>
    </div>
    <a class="osc-title" href="https://github.com/wxyhgk/retain-pdf/pull/94" target="_blank" rel="noopener">docs: 补无 Docker 从源码运行指南，dev.sh 增加 --same-origin</a>
    <div class="osc-note">补齐免 Docker 的源码运行文档，并为 dev.sh 增加同源模式，省去前后端分离调试时的跨域配置。</div>
    <div class="osc-meta">
      <span><span class="osc-add">+720</span> <span class="osc-del">−11</span> · 7 files</span>
      <span>2026.10.15 merged</span>
    </div></div>

  <div class="osc-item merged">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/thedotmack/claude-mem" target="_blank" rel="noopener">thedotmack/claude-mem</a>
      <span class="osc-stars">★ 100.8k</span>
      <span class="osc-kind">PR</span>
      <span class="osc-num">#3356</span>
      <span class="osc-pill merged">Merged</span>
    </div>
    <a class="osc-title" href="https://github.com/thedotmack/claude-mem/pull/3356" target="_blank" rel="noopener">fix: Windows isPortInUse returns false for zombie-held ports causing infinite worker startup failures</a>
    <div class="osc-note">修复 Windows 上端口被僵尸进程占用时探测误判为"未占用"，导致 worker 反复启动失败的问题。</div>
    <div class="osc-meta">
      <span><span class="osc-add">+92</span> <span class="osc-del">−6</span> · 2 files</span>
      <span>2026.07.23 merged</span>
    </div></div>

  <div class="osc-item merged">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/headroomlabs-ai/headroom" target="_blank" rel="noopener">headroomlabs-ai/headroom</a>
      <span class="osc-stars">★ 75.4k</span>
      <span class="osc-kind">PR</span>
      <span class="osc-num">#912</span>
      <span class="osc-pill merged">Merged</span>
    </div>
    <a class="osc-title" href="https://github.com/headroomlabs-ai/headroom/pull/912" target="_blank" rel="noopener">fix: add DeepSeek V4/V3.2/R1 tokenizer mappings and context limits</a>
    <div class="osc-note">补齐 DeepSeek V4 / V3.2 / R1 的 tokenizer 映射与上下文长度上限，使压缩前的 token 估算更准确。</div>
    <div class="osc-meta">
      <span><span class="osc-add">+56</span> <span class="osc-del">−2</span> · 5 files</span>
      <span>2026.07.15 merged</span>
    </div></div>

  <div class="osc-item merged">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/teorth/optimizationproblems" target="_blank" rel="noopener">teorth/optimizationproblems</a>
      <span class="osc-stars">★ 392</span>
      <span class="osc-kind">PR</span>
      <span class="osc-num">#384</span>
      <span class="osc-pill merged">Merged</span>
    </div>
    <a class="osc-title" href="https://github.com/teorth/optimizationproblems/pull/384" target="_blank" rel="noopener">C_1d: consolidate the eight open upper-bound certificates</a>
    <div class="osc-note">把 C_1d 的八份开放上界证书按时间顺序合并成一张统一的贡献表，每行的作者、引用与说明都逐字保留；顺带解决了 <code>[Can2026]</code> 引用键冲突，并明确主值取最佳的非星号记录。</div>
    <div class="osc-meta">
      <span><span class="osc-add">+36</span> <span class="osc-del">−1</span> · 2 files</span>
      <span>2026.11.23 merged</span>
    </div>
  </div>

  <div class="osc-item merged">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/MoseyQAQ/phono3py-gpu" target="_blank" rel="noopener">MoseyQAQ/phono3py-gpu</a>
      <span class="osc-stars">★ 4</span>
      <span class="osc-kind">PR</span>
      <span class="osc-num">#13</span>
      <span class="osc-pill merged">Merged</span>
    </div>
    <a class="osc-title" href="https://github.com/MoseyQAQ/phono3py-gpu/pull/13" target="_blank" rel="noopener">ci: add lint, package and CPU test workflows</a>
    <div class="osc-note">给这个还没有任何自动校验的 GPU 插件补上 GitHub Actions：ruff 检查、sdist/wheel 打包校验（确认四个 .cu kernel 和 entry point 都进包），以及托管 runner 上能跑的 CPU 测试子集。</div>
    <div class="osc-meta">
      <span><span class="osc-add">+84</span> <span class="osc-del">−0</span> · 2 files</span>
      <span>2026.11.23 merged</span>
    </div>
  </div>

  </details>

  <details class="osc-group">
    <summary>
      <span class="osc-group-name">🌱 Contributor · 代码已进主线</span>
      <span class="osc-count">1</span>
    </summary>

  <div class="osc-item contrib">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/Cyletix/CyIME" target="_blank" rel="noopener">Cyletix/CyIME</a>
      <span class="osc-stars">★ 2.5k</span>
      <span class="osc-kind">PR</span>
      <span class="osc-num">#624</span>
      <span class="osc-pill contrib">Contributor</span>
    </div>
    <a class="osc-title" href="https://github.com/Cyletix/CyIME/pull/624" target="_blank" rel="noopener">fix(方案): schema_list 里有注释或空行时停用方案不生效</a>
    <div class="osc-note">停用方案时只删除紧跟 <code>schema_list:</code> 的连续 <code>- </code> 行，一旦中间夹了注释或空行就停下，注释后面的旧条目留在文件里，重新读取后方案仍然启用。改为整块重写并保留注释。PR 本身没打上 Merged 标记，但提交 <code>be120ae</code> 已在 <code>main</code> 上。</div>
    <div class="osc-meta">
      <span>be120ae · Kotlin</span>
      <span>2026.11.25 → 2026.12.02</span>
    </div>
  </div>

  </details>

  <details class="osc-group">
    <summary>
      <span class="osc-group-name">⏳ Open · 评审中</span>
      <span class="osc-count">8</span>
    </summary>

  <div class="osc-item review">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/dreammis/social-auto-upload" target="_blank" rel="noopener">dreammis/social-auto-upload</a>
      <span class="osc-stars">★ 17.4k</span>
      <span class="osc-kind">PR</span>
      <span class="osc-num">#320</span>
      <span class="osc-pill review">Open</span>
    </div>
    <a class="osc-title" href="https://github.com/dreammis/social-auto-upload/pull/320" target="_blank" rel="noopener">fix(douyin): restore explicit declaration and positional compatibility</a>
    <div class="osc-note">抖音这边有两条更早的保证被一次重写回退了：省略 <code>--declaration</code> 时 <code>upload()</code> 会自己填上「内容由AI生成」，可 CLI 帮助写的是「省略即不声明」，而且对非 AI 内容这个值本身就是错的；另外 <code>collection_name</code> 被插到了 <code>publish_strategy</code> 前面，位置参数的含义整体错位，既有回归测试直接挂掉。</div>
    <div class="osc-meta">
      <span><span class="osc-add">+49</span> <span class="osc-del">−17</span> · 2 files</span>
      <span>2026.12.04 opened</span>
    </div>
  </div>

  <div class="osc-item review">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/dreammis/social-auto-upload" target="_blank" rel="noopener">dreammis/social-auto-upload</a>
      <span class="osc-stars">★ 17.4k</span>
      <span class="osc-kind">PR</span>
      <span class="osc-num">#319</span>
      <span class="osc-pill review">Open</span>
    </div>
    <a class="osc-title" href="https://github.com/dreammis/social-auto-upload/pull/319" target="_blank" rel="noopener">fix(instagram): keep notification handler active during media upload</a>
    <div class="osc-note">Instagram 那个可选的通知弹窗可能在导航点击之后才渲染，而原来的 locator handler 只在点击前后注册、随后立刻注销。晚到的弹窗于是一直留在文件选择和 Reels 提示上面，方法结束时同时开着两个对话框。改成整个上传流程期间都保持注册。</div>
    <div class="osc-meta">
      <span><span class="osc-add">+15</span> <span class="osc-del">−14</span> · 1 file</span>
      <span>2026.12.04 opened</span>
    </div>
  </div>

  <div class="osc-item review">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/dreammis/social-auto-upload" target="_blank" rel="noopener">dreammis/social-auto-upload</a>
      <span class="osc-stars">★ 17.4k</span>
      <span class="osc-kind">PR</span>
      <span class="osc-num">#318</span>
      <span class="osc-pill review">Open</span>
    </div>
    <a class="osc-title" href="https://github.com/dreammis/social-auto-upload/pull/318" target="_blank" rel="noopener">fix(xiaohongshu): only declare repost when a source is provided</a>
    <div class="osc-note">小红书上传总是会弹出内容类型声明、选「来源转载」再留一个空来源——因为 <code>repost_source</code> 从头到尾没被赋值，也没有对应的命令行选项。改成没配转载来源就整个跳过声明，并新增 <code>--repost-source</code> 一路透传到 uploader。</div>
    <div class="osc-meta">
      <span><span class="osc-add">+180</span> <span class="osc-del">−7</span> · 7 files</span>
      <span>2026.12.04 opened</span>
    </div>
  </div>

  <div class="osc-item review">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/HKUDS/Vibe-Trading" target="_blank" rel="noopener">HKUDS/Vibe-Trading</a>
      <span class="osc-stars">★ 39.9k</span>
      <span class="osc-kind">PR</span>
      <span class="osc-num">#2495</span>
      <span class="osc-pill review">Open</span>
    </div>
    <a class="osc-title" href="https://github.com/HKUDS/Vibe-Trading/pull/2495" target="_blank" rel="noopener">fix(research-lab): read and write job files as UTF-8</a>
    <div class="osc-note">Research Lab 写 <code>study.json</code>、清单和 trial 的 <code>config.json</code> 用的是 UTF-8，但读写的几处 <code>read_text()</code> / <code>write_text()</code> 漏了 <code>encoding=</code>，实际走系统 locale。中文 Windows 上是 GBK，请求里一带非 ASCII 字符，这个 job 就再也读不回来了。全部显式指定 UTF-8，并补了 GBK 环境下的往返测试。</div>
    <div class="osc-meta">
      <span><span class="osc-add">+130</span> <span class="osc-del">−13</span> · 6 files</span>
      <span>2026.12.03 opened</span>
    </div>
  </div>

  <div class="osc-item review">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/Cannan-1/Open-Inquiry-Kit" target="_blank" rel="noopener">Cannan-1/Open-Inquiry-Kit</a>
      <span class="osc-stars">★ 2</span>
      <span class="osc-kind">PR</span>
      <span class="osc-num">#2</span>
      <span class="osc-pill review">Open</span>
    </div>
    <a class="osc-title" href="https://github.com/Cannan-1/Open-Inquiry-Kit/pull/2" target="_blank" rel="noopener">Restore missing pre-reader snapshot evidence files</a>
    <div class="osc-note">冷读阶段的 <code>SHA256SUMS</code> 清单还在，但打包后的仓库里只剩五份报告，在任何位置校验都对不上（父目录 6 处哈希不符，清单目录缺 10 个文件）。补齐缺失的十份证据文件——其中一份是从对象库里取回的、清单记录的那个历史版本。</div>
    <div class="osc-meta">
      <span><span class="osc-add">+209</span> · 11 files</span>
      <span>2026.12.01 opened</span>
    </div>
  </div>

  <div class="osc-item review">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/Cannan-1/Open-Inquiry-Kit" target="_blank" rel="noopener">Cannan-1/Open-Inquiry-Kit</a>
      <span class="osc-stars">★ 2</span>
      <span class="osc-kind">PR</span>
      <span class="osc-num">#1</span>
      <span class="osc-pill review">Open</span>
    </div>
    <a class="osc-title" href="https://github.com/Cannan-1/Open-Inquiry-Kit/pull/1" target="_blank" rel="noopener">Harden journal CLI edge cases and enforce LF checkouts</a>
    <div class="osc-note">在 Windows（Git for Windows + WSL）上安装这套研究工具时逐条复现出来的问题：默认 <code>autocrlf</code> 会把 139 个文本文件转成 CRLF，使哈希清单与归档证据校验全挂；另外 <code>journal.py</code> 对非对象草稿、非有限 <code>--max-inline-mb</code>、缺失日志目录都会抛裸异常。一并修掉并补了回归测试。</div>
    <div class="osc-meta">
      <span><span class="osc-add">+120</span> <span class="osc-del">−11</span> · 5 files</span>
      <span>2026.12.01 opened</span>
    </div>
  </div>

  <div class="osc-item review">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/JiyuanY/Skyrmion-nucleus" target="_blank" rel="noopener">JiyuanY/Skyrmion-nucleus</a>
      <span class="osc-kind">Issue</span>
      <span class="osc-num">#1</span>
      <span class="osc-pill review">Open</span>
    </div>
    <a class="osc-title" href="https://github.com/JiyuanY/Skyrmion-nucleus/issues/1" target="_blank" rel="noopener">Comments on arXiv:2609.11551 — Skyrmion nucleus resolves the Landauer paradox</a>
    <div class="osc-note">就预印本中 skyrmion nucleus 与 Landauer 佯谬的论证展开的物理讨论。</div>
    <div class="osc-meta">
      <span>2026.09.11 opened</span>
    </div>
  </div>

  <div class="osc-item review">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/Gar-b-age/CookLikeHOC" target="_blank" rel="noopener">Gar-b-age/CookLikeHOC</a>
      <span class="osc-stars">★ 24.8k</span>
      <span class="osc-kind">PR</span>
      <span class="osc-num">#210</span>
      <span class="osc-pill review">Open</span>
    </div>
    <a class="osc-title" href="https://github.com/Gar-b-age/CookLikeHOC/pull/210" target="_blank" rel="noopener">feat: 新增份量等比缩放条，可等比例调整所有食材重量</a>
    <div class="osc-note">为菜谱页加入份量等比缩放条，按用餐人数一键换算全部食材用量。</div>
    <div class="osc-meta">
      <span><span class="osc-add">+261</span> · 6 files</span>
      <span>2026.08.17 opened</span>
    </div>
  </div>

  </details>

  <details class="osc-group">
    <summary>
      <span class="osc-group-name">💬 Closed · 已关闭</span>
      <span class="osc-count">4</span>
    </summary>

  <div class="osc-item closed">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/herdrdev/herdr" target="_blank" rel="noopener">herdrdev/herdr</a>
      <span class="osc-kind">Issue</span>
      <span class="osc-num">#2399</span>
      <span class="osc-pill closed">Closed</span>
    </div>
    <a class="osc-title" href="https://github.com/herdrdev/herdr/issues/2399" target="_blank" rel="noopener">Clipboard copy silently fails when outer terminal ignores OSC 52</a>
    <div class="osc-note">定位外层终端忽略 OSC 52 时剪贴板复制静默失败的原因，经 16 轮讨论后修复关闭。</div>
    <div class="osc-meta">
      <span>2026.08.06 → 2026.08.31</span>
    </div>
  </div>

  <div class="osc-item declined">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/harry0703/MoneyPrinterTurbo" target="_blank" rel="noopener">harry0703/MoneyPrinterTurbo</a>
      <span class="osc-stars">★ 131k</span>
      <span class="osc-kind">PR</span>
      <span class="osc-num">#958</span>
      <span class="osc-pill declined">Not Merged</span>
    </div>
    <a class="osc-title" href="https://github.com/harry0703/MoneyPrinterTurbo/pull/958" target="_blank" rel="noopener">feat: add voice cloning support via GPT-SoVITS / Fish-Speech</a>
    <div class="osc-note">接入自托管语音克隆；维护者致谢但未合并 —— 现有实现所需的兼容、部署与测试成本过高，后续或改为统一的 provider 设计。</div>
    <div class="osc-meta">
      <span><span class="osc-add">+1138</span> <span class="osc-del">−2</span> · 6 files</span>
      <span>2026.07.13 closed</span>
    </div>
  </div>

  <div class="osc-item closed">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/windingwind/zotero-pdf-translate" target="_blank" rel="noopener">windingwind/zotero-pdf-translate</a>
      <span class="osc-stars">★ 12.1k</span>
      <span class="osc-kind">Issue</span>
      <span class="osc-num">#70</span>
      <span class="osc-pill closed">Closed</span>
    </div>
    <a class="osc-title" href="https://github.com/windingwind/zotero-pdf-translate/issues/70" target="_blank" rel="noopener">[Feature] Can font size in sidebar be set? It looks a little small.</a>
    <div class="osc-note">反馈侧栏字号偏小且不可调，被标记为 enhancement 后关闭。</div>
    <div class="osc-meta">
      <span>2022.04.05 closed</span>
    </div>
  </div>

  <div class="osc-item closed">
    <div class="osc-head">
      <a class="osc-repo" href="https://github.com/stascorp/rdpwrap" target="_blank" rel="noopener">stascorp/rdpwrap</a>
      <span class="osc-stars">★ 16.9k</span>
      <span class="osc-kind">Issue</span>
      <span class="osc-num">#1686</span>
      <span class="osc-pill closed">Duplicate</span>
    </div>
    <a class="osc-title" href="https://github.com/stascorp/rdpwrap/issues/1686" target="_blank" rel="noopener">help: 10.0.22000.318 for windows 11</a>
    <div class="osc-note">咨询 Windows 11 新版本号适配；与既存 #1599 重复，确认后关闭。</div>
    <div class="osc-meta">
      <span>2022.01.17 closed</span>
    </div>
  </div>

  </details>

</div>

## 🏔 Interests

<div class="abt-interests">
  <span class="abt-interest">🧗 Rock climbing</span>
  <span class="abt-interest">🎣 Fishing</span>
  <span class="abt-interest">🚣 Rowing</span>
  <span class="abt-interest">🍺 Drinking</span>
  <span class="abt-interest">😴 Sleeping</span>
</div>

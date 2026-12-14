/**
 * /resources/ 页面：搜索 + 分组/类别筛选 + Skills 详情弹窗。
 *
 * 页面结构由 _tabs/resources.md 用 _data/resources.yml 与 _data/skills.yml 生成，
 * 这里只做四件事：
 *   1. 按关键词过滤链接和 Skills（预拼在 data-hay 里，空格分词，全部命中才算）
 *   2. 链接按分组 chip 过滤，Skills 按类别 chip 过滤，两套筛选互不影响
 *   3. 同步各分组标题 / chip 上的计数，隐藏空分组
 *   4. 点 Skills 卡片时按需拉 assets/data/skills.json，在 <dialog> 里显示渲染好的内容
 *
 * 没有 JS 时所有条目照常显示，只是不能筛、也点不开 Skill。
 */

(function () {
  'use strict';

  var root = document.getElementById('resource-hub');
  if (!root) return;

  function toArray(list) {
    return Array.prototype.slice.call(list);
  }

  var input = document.getElementById('rh-q');
  var result = document.getElementById('rh-result');
  var emptyLinks = document.getElementById('rh-empty-links');
  var emptySkills = document.getElementById('rh-empty-skills');
  var skillsTitleCount = document.getElementById('rh-skills-count');

  var linkItems = toArray(root.querySelectorAll('.rh-item'));
  var linkGroups = toArray(root.querySelectorAll('.rh-group'));
  var linkChips = toArray(root.querySelectorAll('[data-chips="links"] .rh-chip'));
  var skillCards = toArray(root.querySelectorAll('.rh-skill'));
  var skillChips = toArray(root.querySelectorAll('[data-chips="skills"] .rh-chip'));
  var skillGrid = document.getElementById('rh-skill-grid');

  var state = { query: '', group: 'all', cat: 'all' };
  var modal = document.getElementById('rh-skill-modal');
  var modalTitle = document.getElementById('rh-modal-title');
  var modalCat = document.getElementById('rh-modal-cat');
  var modalBody = document.getElementById('rh-modal-body');
  var modalFoot = document.getElementById('rh-modal-foot');
  var modalClose = modal ? modal.querySelector('.rh-modal-close') : null;
  var skillsUrl = root.getAttribute('data-skills-url') || '/assets/data/skills.json';
  var skillsMap = null;
  var skillsLoading = null;

  function tokens() {
    return state.query.split(/\s+/).filter(Boolean);
  }

  function matches(el, toks) {
    if (!toks.length) return true;
    var hay = el.getAttribute('data-hay') || '';
    for (var i = 0; i < toks.length; i++) {
      if (hay.indexOf(toks[i]) === -1) return false;
    }
    return true;
  }

  function setChipCount(chips, attr, key, n) {
    chips.forEach(function (chip) {
      if (chip.getAttribute(attr) === key) {
        var el = chip.querySelector('.rh-n');
        if (el) el.textContent = n;
      }
    });
  }

  function apply() {
    var toks = tokens();

    /* ── 链接 ── */
    var shownLinks = 0;
    var groupCounts = {};
    linkItems.forEach(function (it) {
      var group = it.getAttribute('data-group');
      var ok = matches(it, toks) && (state.group === 'all' || group === state.group);
      it.hidden = !ok;
      if (ok) {
        shownLinks++;
        groupCounts[group] = (groupCounts[group] || 0) + 1;
      }
    });

    linkGroups.forEach(function (grp) {
      var group = grp.getAttribute('data-group');
      var n = groupCounts[group] || 0;
      grp.hidden = n === 0;
      var count = grp.querySelector('.rh-count');
      if (count) count.textContent = n;
    });

    setChipCount(linkChips, 'data-group', 'all', shownLinks);
    Object.keys(groupCounts).forEach(function (group) {
      setChipCount(linkChips, 'data-group', group, groupCounts[group]);
    });
    linkChips.forEach(function (chip) {
      var group = chip.getAttribute('data-group');
      if (group !== 'all' && !(group in groupCounts)) {
        setChipCount(linkChips, 'data-group', group, 0);
      }
    });
    if (emptyLinks) emptyLinks.hidden = shownLinks !== 0;

    /* ── Skills ── */
    var shownSkills = 0;
    var catCounts = {};
    skillCards.forEach(function (card) {
      var cat = card.getAttribute('data-cat');
      var ok = matches(card, toks) && (state.cat === 'all' || cat === state.cat);
      card.hidden = !ok;
      if (ok) {
        shownSkills++;
        catCounts[cat] = (catCounts[cat] || 0) + 1;
      }
    });

    setChipCount(skillChips, 'data-cat', 'all', shownSkills);
    Object.keys(catCounts).forEach(function (cat) {
      setChipCount(skillChips, 'data-cat', cat, catCounts[cat]);
    });
    skillChips.forEach(function (chip) {
      var cat = chip.getAttribute('data-cat');
      if (cat !== 'all' && !(cat in catCounts)) {
        setChipCount(skillChips, 'data-cat', cat, 0);
      }
    });
    if (skillGrid) skillGrid.hidden = shownSkills === 0;
    if (emptySkills) emptySkills.hidden = shownSkills !== 0;
    if (skillsTitleCount) skillsTitleCount.textContent = shownSkills;

    if (result) {
      result.textContent = shownLinks + ' 条链接 · ' + shownSkills + ' 个 Skills';
    }
  }

  function bindChips(chips, key, attr) {
    chips.forEach(function (chip) {
      chip.addEventListener('click', function () {
        state[key] = chip.getAttribute(attr) || 'all';
        chips.forEach(function (c) {
          c.classList.toggle('is-active', c === chip);
        });
        apply();
      });
    });
  }

  bindChips(linkChips, 'group', 'data-group');
  bindChips(skillChips, 'cat', 'data-cat');

  if (input) {
    input.addEventListener('input', function () {
      state.query = input.value.trim().toLowerCase();
      apply();
    });

    input.addEventListener('keydown', function (e) {
      if (e.key === 'Escape' && input.value) {
        input.value = '';
        state.query = '';
        apply();
        e.stopPropagation();
      }
    });
  }

  document.addEventListener('keydown', function (e) {
    if (e.key !== '/' || e.metaKey || e.ctrlKey || e.altKey) return;
    var t = e.target;
    var tag = t && t.tagName;
    if (tag === 'INPUT' || tag === 'TEXTAREA' || tag === 'SELECT' || (t && t.isContentEditable)) return;
    if (modal && modal.open) return;
    e.preventDefault();
    if (input) input.focus();
  });

  /* ── Skills 弹窗 ── */

  function loadSkills() {
    if (skillsMap) return Promise.resolve(skillsMap);
    if (!skillsLoading) {
      skillsLoading = fetch(skillsUrl)
        .then(function (res) {
          if (!res.ok) throw new Error('HTTP ' + res.status);
          return res.json();
        })
        .then(function (data) {
          skillsMap = data.skills || {};
          return skillsMap;
        })
        .catch(function (err) {
          skillsLoading = null;
          throw err;
        });
    }
    return skillsLoading;
  }

  function closeModal() {
    if (!modal) return;
    if (typeof modal.close === 'function' && modal.open) {
      modal.close();
    } else {
      modal.removeAttribute('open');
    }
  }

  function openSkill(card) {
    if (!modal || !card) return;
    var name = card.getAttribute('data-skill');
    var cat = card.getAttribute('data-cat') || '';
    var catEl = card.querySelector('.rh-skill-cat');
    var catLabel = catEl ? catEl.textContent.trim() : '';

    if (modalTitle) modalTitle.textContent = name;
    if (modalCat) {
      modalCat.textContent = catLabel;
      modalCat.setAttribute('data-cat', cat);
    }
    if (modalBody) modalBody.textContent = '加载中…';
    if (modalFoot) modalFoot.textContent = '';

    if (typeof modal.showModal === 'function') {
      if (!modal.open) modal.showModal();
    } else {
      modal.setAttribute('open', '');
    }

    loadSkills()
      .then(function (map) {
        var rec = map[name];
        if (!rec) throw new Error('Skill not found: ' + name);
        if (modalBody) modalBody.innerHTML = rec.html || '';
        if (modalFoot) {
          modalFoot.textContent = '';
          var label = document.createElement('span');
          label.className = 'rh-modal-foot-label';
          label.textContent = '原始文件';
          modalFoot.appendChild(label);
          (rec.files || []).forEach(function (f) {
            var a = document.createElement('a');
            a.className = 'rh-file';
            a.href = f.url;
            a.target = '_blank';
            a.rel = 'noopener';
            a.textContent = f.path;
            modalFoot.appendChild(a);
          });
        }
        if (modalBody) modalBody.scrollTop = 0;
      })
      .catch(function () {
        if (modalBody) modalBody.textContent = '读取 Skill 内容失败，请刷新页面后重试。';
      });
  }

  if (modal) {
    if (modalClose) modalClose.addEventListener('click', closeModal);
    modal.addEventListener('click', function (e) {
      if (e.target === modal) closeModal();
    });
  }

  skillCards.forEach(function (card) {
    card.addEventListener('click', function (e) {
      if (e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return;
      openSkill(card);
    });
  });

  apply();
})();

/**
 * /resources/ 页面：搜索框 + 分组筛选。
 *
 * 页面结构由 _tabs/resources.md 用 _data/resources.yml 生成，这里只做三件事：
 *   1. 按关键词过滤条目（名称 / 说明 / 标签 / 域名，预拼在 data-hay 里）
 *   2. 按分组过滤（顶部 chip）
 *   3. 同步各分组标题和 chip 上的计数，空分组直接藏起来
 *
 * 没有 JS 时所有条目照常显示，只是不能筛。
 */

(function () {
  'use strict';

  var root = document.getElementById('resource-hub');
  if (!root) return;

  var input = document.getElementById('rh-q');
  var items = Array.prototype.slice.call(root.querySelectorAll('.rh-item'));
  var groups = Array.prototype.slice.call(root.querySelectorAll('.rh-group'));
  var chips = Array.prototype.slice.call(root.querySelectorAll('.rh-chip'));
  var empty = root.querySelector('.rh-empty');

  var activeGroup = 'all';
  var query = '';

  function visible(item) {
    if (activeGroup !== 'all' && item.getAttribute('data-group') !== activeGroup) return false;
    if (!query) return true;
    var hay = item.getAttribute('data-hay') || '';
    return query.split(/\s+/).every(function (t) {
      return hay.indexOf(t) > -1;
    });
  }

  function apply() {
    var shownTotal = 0;

    items.forEach(function (item) {
      var ok = visible(item);
      item.hidden = !ok;
      if (ok) shownTotal++;
    });

    groups.forEach(function (group) {
      var list = group.querySelectorAll('.rh-item');
      var n = 0;
      Array.prototype.forEach.call(list, function (it) {
        if (!it.hidden) n++;
      });

      var count = group.querySelector('.rh-count');
      if (count) count.textContent = n;
      group.hidden = n === 0;

      var chip = chips.filter(function (c) {
        return c.getAttribute('data-group') === group.getAttribute('data-group');
      })[0];
      if (chip) {
        var chipN = chip.querySelector('.rh-n');
        if (chipN) chipN.textContent = n;
      }
    });

    var allChip = chips.filter(function (c) {
      return c.getAttribute('data-group') === 'all';
    })[0];
    if (allChip) {
      var allN = allChip.querySelector('.rh-n');
      if (allN) allN.textContent = shownTotal;
    }

    if (empty) empty.hidden = shownTotal !== 0;
  }

  if (input) {
    input.addEventListener('input', function () {
      query = input.value.trim().toLowerCase();
      apply();
    });

    // Esc 清空搜索
    input.addEventListener('keydown', function (e) {
      if (e.key === 'Escape') {
        input.value = '';
        query = '';
        apply();
      }
    });
  }

  chips.forEach(function (chip) {
    chip.addEventListener('click', function () {
      activeGroup = chip.getAttribute('data-group') || 'all';
      chips.forEach(function (c) {
        c.classList.toggle('is-active', c === chip);
      });
      apply();
    });
  });

  apply();
})();

/* equipmentList.js — 장비 예약 목록: 분류 칩 · 빌릴 수 있는 것만 → 카드 목록 (UI.initList) */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const all = MOCK.equipment;
    const chips = document.querySelector('[data-cat-chips]');
    const cats = ['전체'].concat([...new Set(all.map(e => e.category))]);
    chips.innerHTML = cats.map((c, i) => '<button class="chip" type="button" aria-pressed="' + (i === 0) + '" data-cat="' + (i ? c : '') + '">' + c +
      '<small class="txt_num">' + (i ? all.filter(e => e.category === c).length : all.length) + '</small></button>').join('');
    const ok = document.getElementById('f-ok');
    let cat = '';
    const list = UI.initList({
      list: document.querySelector('[data-list]'), per: 8, count: document.querySelector('[data-count]'), pager: document.querySelector('[data-pager]'),
      focus: document.querySelector('[data-count]'),
      render: e => '<li>' + UI.equipmentRes(e) + '</li>', empty: '조건에 맞는 장비가 없습니다.'
    });
    const apply = () => list.set(all.filter(e => (!cat || e.category === cat) && (!ok.checked || e.stock > 0)));
    chips.addEventListener('click', e => {
      const b = e.target.closest('[data-cat]');
      if (!b) return;
      chips.querySelectorAll('[data-cat]').forEach(x => x.setAttribute('aria-pressed', String(x === b)));
      cat = b.dataset.cat; apply();
    });
    ok.addEventListener('change', apply);
    apply();
  });
})();

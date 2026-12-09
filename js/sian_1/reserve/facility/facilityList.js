/* facilityList.js — 시설 예약 목록: 분류 칩 · 인원 · 예약 가능만 · 정렬 → 카드 목록 + 쪽 번호 (UI.initList) */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const all = MOCK.facilities;
    const chips = document.querySelector('[data-cat-chips]');
    const cats = ['전체'].concat([...new Set(all.map(f => f.category))]);
    chips.innerHTML = cats.map((c, i) => '<button class="chip" type="button" aria-pressed="' + (i === 0) + '" data-cat="' + (i ? c : '') + '">' + c +
      '<small class="txt_num">' + (i ? all.filter(f => f.category === c).length : all.length) + '</small></button>').join('');
    const people = document.getElementById('f-people'), ok = document.getElementById('f-ok'), sort = document.getElementById('f-sort');
    let cat = Kit.esc(App.getParam('cat') || '');
    const fee = f => f.price || 0;
    const list = UI.initList({
      list: document.querySelector('[data-list]'), per: 6, count: document.querySelector('[data-count]'), pager: document.querySelector('[data-pager]'),
      focus: document.querySelector('[data-count]'),
      render: f => '<li>' + UI.facilityRes(f) + '</li>', empty: '조건에 맞는 시설이 없습니다. 조건을 줄여 보세요.'
    });
    function apply() {
      let items = all.filter(f => (!cat || f.category === cat) && f.capacity >= Number(people.value) && (!ok.checked || f.status !== 'closed'));
      if (sort.value === 'cap') items = items.slice().sort((a, b) => b.capacity - a.capacity);
      if (sort.value === 'fee') items = items.slice().sort((a, b) => fee(a) - fee(b));
      list.set(items);
    }
    chips.addEventListener('click', e => {
      const b = e.target.closest('[data-cat]');
      if (!b) return;
      chips.querySelectorAll('[data-cat]').forEach(x => x.setAttribute('aria-pressed', String(x === b)));
      cat = b.dataset.cat; apply();
    });
    if (cat) { const b = chips.querySelector('[data-cat="' + cat + '"]'); if (b) b.click(); }
    [people, ok, sort].forEach(el => el.addEventListener('change', apply));
    apply();
  });
})();

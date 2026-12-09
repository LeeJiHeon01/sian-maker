/* bookList.js — 자료집: 분류 칩 · 쪽 번호, 내려받기는 ui.js 자동 실행([data-dl]) */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const all = MOCK.books;
    const chips = document.querySelector('[data-cat-chips]');
    const cats = ['전체'].concat([...new Set(all.map(b => b.cat))]);
    chips.innerHTML = cats.map((c, i) => '<button class="chip" type="button" aria-pressed="' + (i === 0) + '" data-cat="' + (i ? c : '') + '">' + c + '</button>').join('');
    const list = UI.initList({
      list: document.querySelector('[data-list]'), per: 6, count: document.querySelector('[data-count]'), pager: document.querySelector('[data-pager]'), focus: document.querySelector('[data-count]'),
      render: UI.bookCard, empty: '등록된 자료가 없습니다.'
    });
    chips.addEventListener('click', e => {
      const b = e.target.closest('[data-cat]');
      if (!b) return;
      chips.querySelectorAll('[data-cat]').forEach(x => x.setAttribute('aria-pressed', String(x === b)));
      list.set(all.filter(x => !b.dataset.cat || x.cat === b.dataset.cat));
    });
    list.set(all);
  });
})();

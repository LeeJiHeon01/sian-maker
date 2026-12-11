/* noticeList.js — 공지사항 목록: 고정 공지 위 + 번호 · 검색 · 쪽 번호 (UI.initList) */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const all = MOCK.notices;
    const list = UI.initList({
      list: document.querySelector('[data-list]'), per: 10, cols: 6,
      count: document.querySelector('[data-count]'), pager: document.querySelector('[data-pager]'), focus: document.querySelector('[data-count]'),
      render: UI.noticeRow, empty: '검색 결과가 없습니다. 다른 말로 찾아보세요.'
    });
    const order = items => items.filter(n => n.pin).concat(items.filter(n => !n.pin));
    UI.bindSearch(document.querySelector('[data-srch]'), (f, q) => {
      const hit = all.filter(n => !q || n.title.includes(q) || (f === 'all' && n.tag.includes(q))).map(n => Object.assign({}, n, { q }));
      list.set(order(hit));
    });
    list.set(order(all));
  });
})();

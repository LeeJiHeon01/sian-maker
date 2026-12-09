/* pressList.js — 언론보도 목록: 사진 + 언론사 · 제목, 검색 · 쪽 번호 */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const all = MOCK.news;
    const list = UI.initList({
      list: document.querySelector('[data-list]'), per: 6,
      count: document.querySelector('[data-count]'), pager: document.querySelector('[data-pager]'), focus: document.querySelector('[data-count]'),
      render: UI.pressItem, empty: '검색 결과가 없습니다.'
    });
    UI.bindSearch(document.querySelector('[data-srch]'), (f, q) => {
      list.set(all.filter(n => !q || (f === 'press' ? n.press : n.title).includes(q)).map(n => Object.assign({}, n, { q: f === 'title' ? q : '' })));
    });
    list.set(all);
  });
})();

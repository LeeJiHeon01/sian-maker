/* qnaList.js — Q&A 목록: 비밀글은 작성자만 (시안: 알림), 검색 · 쪽 번호 */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const all = MOCK.qna;
    const body = document.querySelector('[data-list]');
    const list = UI.initList({
      list: body, per: 10, cols: 6,
      count: document.querySelector('[data-count]'), pager: document.querySelector('[data-pager]'), focus: document.querySelector('[data-count]'),
      render: UI.qnaRow, empty: '검색 결과가 없습니다.'
    });
    UI.bindSearch(document.querySelector('[data-srch]'), (f, q) => {
      list.set(all.filter(x => !q || (f === 'author' ? x.author : x.title).includes(q)).map(x => Object.assign({}, x, { q: f === 'title' ? q : '' })));
    });
    body.addEventListener('click', e => {
      const a = e.target.closest('a[data-secret]');
      if (!a) return;
      e.preventDefault();
      App.toast('비밀글은 작성자 본인만 볼 수 있어요. 로그인해 주세요');
    });
    list.set(all);
  });
})();

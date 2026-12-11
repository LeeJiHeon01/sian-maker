/* qnaList.js — Q&A 목록: 답변 상태 · 비밀글(작성자만, 시안: 알림) · 검색 · 쪽 번호 */
document.addEventListener('DOMContentLoaded', () => {
  const $ = s => document.querySelector(s);
  let q = '';
  const lst = UI.initList({ list: $('[data-list]'), per: 10, count: $('[data-count]'), pager: $('[data-pager]'), focus: $('[data-count]'),
    render: (x, i, no) => UI.qnaItem(x, i, no, q), empty: '조건에 맞는 질문이 없어요.' });
  UI.bindSearch($('[data-srch]'), (f, qq) => { q = qq; lst.set(MOCK.qna.filter(x => !q || (f === 'writer' ? x.writer : x.title).includes(q))); });
  $('[data-list]').addEventListener('click', e => {
    if (e.target.closest('[data-lock]')) { e.preventDefault(); App.toast('비밀글은 작성자와 담당자만 볼 수 있어요'); }
  });
  lst.set(MOCK.qna);
});

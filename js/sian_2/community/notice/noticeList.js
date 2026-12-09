/* noticeList.js — 공지사항: 고정 공지 위 · 분류 칩 · 검색(찾은 말 강조) · 쪽 번호 (UI.initList) */
document.addEventListener('DOMContentLoaded', () => {
  const $ = s => document.querySelector(s);
  const all = MOCK.notices.slice().sort((a, b) => (b.pin - a.pin) || b.date.localeCompare(a.date));
  let tag = 'all', q = '', f = 'title';
  const lst = UI.initList({ list: $('[data-list]'), per: 10, count: $('[data-count]'), pager: $('[data-pager]'), focus: $('[data-count]'),
    render: (n, i, no) => UI.noticeItem(n, i, no, q), empty: '조건에 맞는 공지가 없어요.' });
  const run = () => lst.set(all.filter(n => (tag === 'all' || n.tag === tag) && (!q || (f === 'body' ? MOCK.noticeBody.join(' ') : n.title).includes(q))));
  ['모집', '선정', '변경', '안내', '행사'].forEach(t => { document.querySelector('[data-cnt="' + t + '"]').textContent = all.filter(n => n.tag === t).length; });
  document.querySelector('[data-cnt="all"]').textContent = all.length;
  UI.bindChips($('[data-chips="tag"]'), v => { tag = v; run(); });
  UI.bindSearch($('[data-srch]'), (ff, qq) => { f = ff; q = qq; run(); });
  run();
});

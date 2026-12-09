/* searchList.js — 통합검색(?q=): 과정 · 공지 · 자주 묻는 질문 · 후기를 MOCK에서 찾아 묶음으로 */
document.addEventListener('DOMContentLoaded', () => {
  const { esc, formatDate } = Kit;
  const $ = s => document.querySelector(s);
  const input = $('#big-q');
  $('[data-hot]').innerHTML = MOCK.searchHot.map(w => '<a href="' + UI.url('searchList', { q: w }) + '">' + esc(w) + '</a>').join('');
  const GROUPS = [
    ['교육과정', 'courseList', q => MOCK.courses.filter(c => (c.title + c.target).includes(q)).map(c => [UI.url('courseDetail', { id: c.id }), c.title, c.target + ' · ' + c.period + ' · ' + ({ open: '모집 중', soon: '접수 예정', end: '모집 종료' })[UI.courseState(c)]])],
    ['공지사항', 'noticeList', q => MOCK.notices.filter(n => n.title.includes(q)).map(n => [UI.url('noticeDetail', { id: n.id }), n.title, n.tag + ' · ' + formatDate(n.date)])],
    ['자주 묻는 질문', 'faqList', q => MOCK.faqs.filter(f => (f.q + f.a).includes(q)).map(f => [UI.url('faqList'), f.q, f.a])],
    ['수료생 후기', 'reviewList', q => MOCK.reviews.filter(r => (r.quote + r.meta).includes(q)).map(r => [UI.url('reviewDetail', { id: r.id }), r.name + ' 님 · ' + r.meta, r.quote])]
  ];
  function run(q) {
    const head = $('[data-res-head]'), box = $('[data-res]');
    if (!q) { head.textContent = ''; box.innerHTML = ''; return; }
    const res = GROUPS.map(g => [g[0], g[1], g[2](q)]);
    const total = res.reduce((s, g) => s + g[2].length, 0);
    head.innerHTML = '"' + esc(q) + '" 검색 결과 <b class="txt_num">' + total + '</b>건';
    box.innerHTML = total ? res.filter(g => g[2].length).map(g => '<section class="sres_grp" aria-label="' + g[0] + '"><div class="sres_top"><h3>' + g[0] + ' <span class="txt_num">' + g[2].length + '</span></h3>' +
      '<a class="link_more" href="' + UI.url(g[1]) + '">' + g[0] + ' 전체 보기</a></div><ul class="sres_list">' +
      g[2].slice(0, 5).map(r => '<li><a href="' + r[0] + '"><b>' + UI.mark(esc(r[1]), q) + '</b><span>' + UI.mark(esc(r[2]), q) + '</span></a></li>').join('') + '</ul></section>').join('')
      : '<div class="empty_st"><p>"' + esc(q) + '"에 맞는 결과가 없어요. 낱말을 줄이거나 다른 말로 찾아보세요.</p></div>';
    head.focus();
  }
  $('[data-big-srch]').addEventListener('submit', e => {
    e.preventDefault();
    const q = input.value.trim();
    history.replaceState(null, '', UI.url('searchList', q ? { q } : null));
    run(q);
  });
  const q0 = App.getParam('q');
  if (q0) { input.value = q0; run(q0); }
});

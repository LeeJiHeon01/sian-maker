/* searchList.js — 통합검색(?q=): 시설 · 장비 · 공지 · FAQ · 자료집을 MOCK에서 찾아 묶음으로 보여 줌 */
(function () {
  'use strict';
  const { esc, formatDate } = Kit;
  document.addEventListener('DOMContentLoaded', () => {
    const form = document.querySelector('[data-big-srch]'), input = document.getElementById('big-q');
    const tit = document.querySelector('[data-sr-tit]'), out = document.querySelector('[data-sr]');
    document.querySelector('[data-hot]').innerHTML = MOCK.searchHot.map(w => '<button type="button" data-w="' + esc(w) + '">' + esc(w) + '</button>').join('');
    const hl = (s, q) => esc(s).split(esc(q)).join('<mark>' + esc(q) + '</mark>');
    const GROUPS = [
      ['시설', 'facilityList', q => MOCK.facilities.filter(f => (f.name + f.category + f.location + (f.desc || '')).includes(q)).map(f => [UI.url('facilityDetail', { id: f.id }), f.name, f.category + ' · ' + f.location + ' · 최대 ' + f.capacity + '명'])],
      ['장비', 'equipmentList', q => MOCK.equipment.filter(e => (e.name + e.category + e.model).includes(q)).map(e => [UI.url('equipmentDetail', { id: e.id }), e.name, e.category + ' · ' + e.model])],
      ['공지사항', 'noticeList', q => MOCK.notices.filter(n => n.title.includes(q)).map(n => [UI.url('noticeDetail', { id: n.id }), n.title, n.tag + ' · ' + formatDate(n.date)])],
      ['FAQ', 'faqList', q => MOCK.faq.filter(f => (f.q + f.a).includes(q)).map(f => [UI.url('faqList'), f.q, f.a])],
      ['자료집', 'bookList', q => MOCK.books.filter(b => (b.title + b.cat).includes(q)).map(b => [UI.url('bookList'), b.title, b.cat + ' · ' + b.year + '년'])]
    ];
    function run(q) {
      input.value = q;
      if (!q) { tit.textContent = '검색어를 입력하세요'; out.innerHTML = ''; return; }
      const res = GROUPS.map(g => [g[0], g[1], g[2](q)]);
      const total = res.reduce((t, g) => t + g[2].length, 0);
      tit.innerHTML = '<span>"' + esc(q) + '" 검색 결과 <b class="txt_main">' + total + '</b>건</span>';
      document.title = q + ' 검색 결과 | 한결시민지원원';
      out.innerHTML = total ? res.filter(g => g[2].length).map(g =>
        '<section class="sres_grp" aria-label="' + g[0] + ' 검색 결과"><div class="sres_head"><h3 class="fs_title">' + g[0] + ' <b class="txt_main">' + g[2].length + '</b></h3>' +
        '<a class="link_more" href="' + UI.url(g[1]) + '">' + g[0] + ' 전체 보기</a></div><ul class="sres_list">' +
        g[2].slice(0, 4).map(r => '<li><a href="' + r[0] + '"><b>' + hl(r[1], q) + '</b><span>' + hl(r[2].length > 90 ? r[2].slice(0, 90) + '…' : r[2], q) + '</span></a></li>').join('') + '</ul></section>').join('')
        : '<div class="empty_st"><p>"' + esc(q) + '"(으)로 찾은 결과가 없습니다.</p><p>띄어쓰기를 바꾸거나 더 짧은 말로 찾아보세요. 그래도 없으면 <a href="' + UI.url('qnaForm') + '">Q&amp;A에 질문</a>해 주세요.</p></div>';
      history.replaceState(null, '', '?q=' + encodeURIComponent(q));
    }
    form.addEventListener('submit', e => { e.preventDefault(); run(input.value.trim()); });
    document.querySelector('[data-hot]').addEventListener('click', e => { const b = e.target.closest('[data-w]'); if (b) run(b.dataset.w); });
    run((App.getParam('q') || '').trim());
  });
})();

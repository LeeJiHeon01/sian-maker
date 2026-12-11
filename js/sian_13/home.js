/* js/sian_13/home.js — 시안 13 메인 조립: 마감 달력 · 바로가기 · 공고 표 · 교육 슬라이드 · 예약 현황 · 소식 탭 · 행사 */
(function () {
  'use strict';

  /* 비주얼 아래 한 줄: 오늘 기준 가장 빠른 마감 */
  function heroNote(el) {
    const first = UI.sortPrograms(MOCK.programs).find(p => ['hot', 'open'].includes(UI.state(p).cls));
    if (!el || !first) return;
    const t = MOCK.today.split('-');
    el.innerHTML = '<span class="txt_num">' + Number(t[1]) + '월 ' + Number(t[2]) + '일</span> 기준 가장 빠른 마감 — ' +
      '<a href="#biz">' + Kit.esc(first.title) + '</a> <b class="dd dd_' + UI.state(first).cls + ' txt_num">' + UI.state(first).text + '</b>';
  }

  document.addEventListener('DOMContentLoaded', () => {
    heroNote(document.querySelector('[data-hero-note]'));
    UI.initDeadCal(document.querySelector('[data-cal]'));
    document.querySelector('[data-quick]').innerHTML = MOCK.quick.map(UI.quickItem).join('');
    UI.initBizTable(document.querySelector('[data-biz-chips]'), document.querySelector('[data-biz]'), 6);

    UI.initEduCats(document.querySelector('[data-edu-cats]'), document.getElementById('edu-rail'));
    Kit.initSliders(UI.LISTS);

    UI.initRsv(document.querySelector('[data-rsv-days]'), document.querySelector('[data-rsv]'));

    Kit.initTabs(document.querySelector('[data-news-tabs]'));
    const li = msg => '<li>' + msg + '</li>';
    const skel = '<li class="ntc_item"><div class="skel skel_line"></div></li>'.repeat(5);
    UI.load(document.querySelector('[data-notices]'), () => MOCK.notices, UI.noticeItem, skel, '등록된 공지가 없습니다.', li);
    UI.load(document.querySelector('[data-files]'), () => MOCK.files, UI.fileItem, skel, '등록된 자료가 없습니다.', li);
    UI.load(document.querySelector('[data-events]'), () => MOCK.events, UI.eventItem, '<li class="evt_item"><div class="skel skel_line"></div></li>'.repeat(4), '예정된 행사가 없습니다.', li);
  });
})();

/* js/sian_16/home.js — 시안 16 메인 조립: 지도 센터 카드 · 주간 일정 · 공연 현황 표(센터 거르기) · 층 도면 · 강좌 탭 · 공지 · 매거진 슬라이드 · 후기 띠 */
(function () {
  'use strict';

  document.addEventListener('DOMContentLoaded', () => {
    UI.initMap(document.querySelector('[data-ctr-card]'));
    UI.initWeek(document.querySelector('[data-wk]'), document.querySelector('[data-wk-pick]'));

    const tbody = document.querySelector('[data-shows]');
    const skel = '<tr><td colspan="6"><div class="skel skel_row"></div></td></tr>'.repeat(4);
    const drawShows = () => UI.load(tbody, MOCK.shows.filter(UI.inCenter).sort((a, b) => a.date.localeCompare(b.date)), UI.showRow, skel, '고른 센터에 예정된 공연이 없습니다.');
    document.addEventListener('center:change', drawShows);
    drawShows();

    UI.initFloor(document.querySelector('[data-floor]'));
    UI.initCourse(document.querySelector('[data-course]'));

    UI.load(document.querySelector('[data-ntc]'), MOCK.notices, UI.noticeRow, '<li class="ntc_row"><div class="skel skel_line"></div></li>'.repeat(5), '등록된 공지가 없습니다.');
    Kit.initSliders(UI.LISTS);
    UI.initFlow(document.querySelector('[data-flow]'), MOCK.reviews);
  });
})();

/* js/sian_15/home.js — 시안 15 메인 조립: 표지 무대 · 공연 숫자 줄(센터 거르기) · 행사 달력 · 전시 · 강좌 미리보기 · 매거진 · 후기 · 대관 · 공지 */
(function () {
  'use strict';

  document.addEventListener('DOMContentLoaded', () => {
    const byDate = (a, b) => a.date.localeCompare(b.date);
    const shows = MOCK.shows.slice().sort(byDate);

    // 표지: 예매 가능한 공연 중 마감이 가까운 순 3편
    const live = shows.filter(s => UI.showState(s).cls !== 'end')
      .sort((a, b) => a.close.localeCompare(b.close)).slice(0, 3);
    UI.initCover(document.querySelector('[data-cover]'), live);

    // 공연 숫자 줄 + 센터 거르기
    const showList = document.querySelector('[data-shows]');
    const skelShow = '<li class="shw_row"><div class="skel skel_row"></div></li>'.repeat(4);
    const drawShows = key => UI.load(showList, key === 'all' ? shows : shows.filter(s => s.center === key), UI.showRow, skelShow, '이 센터에 예정된 공연이 없습니다.');
    UI.initChips(document.querySelector('[data-show-chips]'),
      [{ key: 'all', label: '전체', count: shows.length }].concat(MOCK.centers.map(c => ({ key: c.key, label: c.short, count: shows.filter(s => s.center === c.key).length }))),
      drawShows);
    drawShows('all');

    UI.initCal(document.querySelector('[data-cal]'));

    UI.load(document.querySelector('[data-exhi]'), MOCK.exhibitions, UI.exhiAll, '<div class="skel skel_exh"></div>', '진행 중인 전시가 없습니다.');

    // 강좌 줄 목록 + 미리보기, 분야 거르기
    const crsList = document.querySelector('[data-crs]'), pv = document.querySelector('[data-crs-pv]');
    const drawCourses = key => {
      const items = key === 'all' ? MOCK.courses : MOCK.courses.filter(c => c.field === key);
      const render = Object.assign(c => UI.courseRow(c), {
        after: (el, list) => { pv.innerHTML = UI.coursePv(list[0]); el.firstElementChild.classList.add('is_cur'); UI.initCourse(el, pv); }
      });
      pv.innerHTML = /empty|error/.test(Kit.forcedState) ? '' : '<div class="skel skel_pv"></div>';
      UI.load(crsList, items, render, '<li class="crs_row"><div class="skel skel_row"></div></li>'.repeat(4), '이 분야에 모집 중인 강좌가 없습니다.');
    };
    UI.initChips(document.querySelector('[data-crs-chips]'),
      [{ key: 'all', label: '전체', count: MOCK.courses.length }].concat(MOCK.fields.map(f => ({ key: f.key, label: f.name, count: MOCK.courses.filter(c => c.field === f.key).length }))),
      drawCourses);
    drawCourses('all');

    UI.load(document.querySelector('[data-mag]'), MOCK.magazine, UI.magAll, '<div class="skel skel_exh"></div>', '등록된 기사가 없습니다.');
    Kit.initSliders(UI.LISTS);

    UI.load(document.querySelector('[data-rent]'), MOCK.centers, UI.rentRow, '<li class="rent_row"><div class="skel skel_rent"></div></li>'.repeat(3), '대관 정보를 불러오지 못했습니다.');
    UI.load(document.querySelector('[data-ntc]'), MOCK.notices, UI.noticeRow, '<li class="ntc_row"><div class="skel skel_line"></div></li>'.repeat(5), '등록된 공지가 없습니다.');
  });
})();

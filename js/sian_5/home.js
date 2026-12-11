/* ==========================================================
   home.js — 메인 페이지
   1. 메인 비주얼 슬라이드 (페이드 · 자동 넘김 · 정지 버튼)
   2. 탭 (시설/장비, 공지사항/자료실) — 키보드 ←/→ 지원
   3. 시설 · 장비 · 언론보도 슬라이드 (Swiper, 컨테이너 안에서만 이동)
   4. 공지사항 · 자료실 카드 목록
   5. 교육 · 행사 달력
   상태 확인용 쿼리: ?state=loading | empty | error
   ========================================================== */
(function () {
  'use strict';

  /* 공통 도구: js/common/kit.js (Kit) · 재사용 조각: js/sian_5/ui.js (UI) */
  const { forcedState, stateMessage, updateMeta, initSliders, initTabs } = Kit;

  /* ======================================================
     4. Board (공지사항 · 자료실)
     ====================================================== */
  function loadBoard(list) {
    const key = list.dataset.board;
    list.classList.remove('is_shown');
    list.setAttribute('aria-busy', 'true');
    list.innerHTML = '<li class="skel skel_post" aria-hidden="true"></li>'.repeat(4);
    if (forcedState === 'loading') return;
    App.fakeFetch(MOCK[key], 350 + Math.random() * 300).then(items => {
      list.setAttribute('aria-busy', 'false');
      if (forcedState === 'error' || forcedState === 'empty' || !items.length) {
        list.innerHTML = '<li class="post_st">' + stateMessage(forcedState === 'error', key === 'notices' ? '등록된 공지사항이 없습니다.' : '등록된 자료가 없습니다.') + '</li>';
        return;
      }
      list.innerHTML = items.slice(0, 4).map(UI.postCard).join('');
      requestAnimationFrame(() => list.classList.add('is_shown'));
    });
  }

  function initBoards() {
    document.querySelectorAll('[data-board]').forEach(list => {
      list.addEventListener('click', e => { if (e.target.closest('[data-retry]')) loadBoard(list); });
      loadBoard(list);
    });
  }

  document.addEventListener('DOMContentLoaded', () => {
    UI.initHeroSlider(document.querySelector('.hero'));
    initSliders(UI.LISTS);
    initBoards();
    UI.initCalendar(document.querySelector('.cal'));

    // 예약 탭: 시설/장비 전환 시 이전·다음 컨트롤 대상도 바꾼다
    const reserveTabs = document.querySelector('.rsv [role="tablist"]');
    if (reserveTabs) initTabs(reserveTabs, tab => {
      const target = tab.id === 'tab-equipment' ? 'equipment-rail' : 'facility-rail';
      const ctrl = document.querySelector('.rsv .sl_ctrl');
      ctrl.dataset.target = target;
      const slider = document.getElementById(target);
      if (slider._swiper) { slider._swiper.update(); }
      updateMeta(slider, slider._swiper || null);
      if (!slider._swiper && slider.classList.contains('is_stat')) ctrl.classList.add('is_stat');
    });

    // 게시판 탭: 더보기 링크 문구도 바꾼다
    const boardTabs = document.querySelector('.brd [role="tablist"]');
    if (boardTabs) initTabs(boardTabs, tab => {
      const more = document.querySelector('.brd [data-more]');
      if (more) more.firstChild.textContent = (tab.id === 'tab-resources' ? '자료실 더보기 ' : '더보기 ');
    });
  });
})();

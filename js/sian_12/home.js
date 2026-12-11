/* js/sian_12/home.js — 시안 12 메인 조립: 사진 슬라이드 · 자주 찾는 서비스 · 공간 슬라이드 · 요일 탭 · 지원사업 · 소식 · 공지 */
(function () {
  'use strict';

  /* 목록 하나를 불러오는 흐름 (스켈레톤 → 지연 → 카드 순서대로 나타남 / 빈 · 오류) */
  function load(el, items, render, skel, empty) {
    const run = () => {
      el.innerHTML = skel;
      el.classList.remove('is_ready', 'is_shown');
      if (Kit.forcedState === 'loading') return;
      App.fakeFetch(items, 400 + Math.random() * 300).then(list => {
        el.setAttribute('aria-busy', 'false');
        if (Kit.forcedState === 'error' || Kit.forcedState === 'empty' || !list.length) {
          const msg = Kit.stateMessage(Kit.forcedState === 'error', empty);
          el.innerHTML = /^(UL|OL)$/.test(el.tagName) ? '<li>' + msg + '</li>' : msg;   // 목록 안에는 li로 감싼다
          return;
        }
        el.innerHTML = list.map(render).join('');
        el.classList.add('is_ready');
        requestAnimationFrame(() => requestAnimationFrame(() => el.classList.add('is_shown')));
      });
    };
    el.addEventListener('click', e => { if (e.target.closest('[data-retry]')) run(); });
    run();
  }

  document.addEventListener('DOMContentLoaded', () => {
    UI.initHero(document.querySelector('[data-hero]'));
    document.querySelector('[data-quick]').innerHTML = MOCK.quick.map(UI.quickItem).join('');
    Kit.initSliders(UI.LISTS);
    UI.initDays(document.querySelector('[data-days]'), document.querySelector('[data-week]'));

    const progs = MOCK.programs.slice().sort((a, b) => UI.state(a.end).left - UI.state(b.end).left);
    load(document.querySelector('[data-prg-lead]'), progs.slice(0, 1), UI.programLead, '<div class="skel skel_lead"></div>', '모집 중인 지원사업이 없습니다.');
    load(document.querySelector('[data-prg]'), progs.slice(1), UI.programRow, '<li class="prow"><div class="skel skel_line"></div></li>'.repeat(4), '다른 모집 사업이 없습니다.');
    load(document.querySelector('[data-stories]'), MOCK.stories, UI.storyCard, '<li class="sto"><div class="skel skel_img"></div><div class="skel skel_line"></div></li>'.repeat(3), '등록된 소식이 없습니다.');
    load(document.querySelector('[data-notices]'), MOCK.notices, UI.noticeItem, '<li class="ntc_item"><div class="skel skel_line"></div></li>'.repeat(5), '등록된 공지가 없습니다.');
  });
})();

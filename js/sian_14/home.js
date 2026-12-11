/* js/sian_14/home.js — 시안 14 메인 조립: 지금 접수 중 · 단계별 지원 · 공고 타임라인 · 교육 슬라이드 · 공간 · 소식 탭 · FAQ */
(function () {
  'use strict';

  document.addEventListener('DOMContentLoaded', () => {
    const progs = UI.sortPrograms(MOCK.programs);
    const live = progs.filter(p => ['hot', 'open'].includes(UI.state(p).cls));
    UI.load(document.querySelector('[data-now]'), live.slice(0, 3), UI.nowCard, '<li><div class="skel skel_now"></div></li>'.repeat(3), '지금 접수 중인 공고가 없습니다.');
    UI.load(document.querySelector('[data-tl]'), progs.filter(p => UI.state(p).cls !== 'end').slice(0, 4), UI.tlItem, '<li class="tl_item"><div class="skel skel_tl"></div></li>'.repeat(4), '진행 중인 공고가 없습니다.');

    UI.initStage(document.querySelector('[data-stage]'));
    Kit.initSliders(UI.LISTS);
    UI.initSpace(document.querySelector('[data-space]'));

    Kit.initTabs(document.querySelector('[data-news-tabs]'));
    const skel = '<li class="nws"><div class="skel skel_nws"></div></li>'.repeat(4);
    UI.load(document.querySelector('[data-notices]'), MOCK.notices, UI.newsCard, skel, '등록된 공지가 없습니다.');
    UI.load(document.querySelector('[data-files]'), MOCK.files, UI.fileCard, skel, '등록된 자료가 없습니다.');

    const faq = document.querySelector('[data-faq]');
    faq.innerHTML = MOCK.faq.map(UI.faqItem).join('');
    UI.initFaq(faq);
  });
})();

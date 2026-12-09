/* ==========================================================
   js/common/ui-catalog.js — "컴포넌트 모음" 화면(jsp/sian_N/ui.jsp) 전용
   마크업의 data- 속성만 보고 각 시안 ui.js(UI)의 함수를 불러 그린다. → 다른 페이지에서 쓰는 법과 똑같다.

   <ul data-ui="programCard" data-mock="programs" data-limit="3"></ul>   UI.programCard(MOCK.programs[i], i)
       data-ui-arg='false'  두 번째 인자를 순서 대신 이 값으로 (예: eventCard(모임, 신청여부))
       data-ui-single       첫 항목 하나만, 감싼 요소 안에 그대로 (예: floorPanel)
       data-ui-after="initAccordion"  그린 뒤 UI.initAccordion(요소)
   <div data-ui-init="initHeroSlider">   UI.initHeroSlider(요소)
   <div class="slider" data-list="키">   Kit.initSliders(UI.LISTS)
   <div class="slider" data-ui-slider="courseCard" data-mock="courses" data-view='{"0":1,"601":2,"1025":3}'>  UI.fillSlider (시안 2)
   ========================================================== */
(function () {
  'use strict';
  const afterPaint = root => {
    root.querySelectorAll('[data-fill]').forEach(b => b.style.setProperty('--fill', b.dataset.fill + '%'));
    root.querySelectorAll('[data-w]').forEach(b => b.style.setProperty('--w', b.dataset.w + '%'));
  };
  document.addEventListener('DOMContentLoaded', () => {
    if (!window.UI) return;
    document.querySelectorAll('[data-ui]').forEach(el => {
      const fn = UI[el.dataset.ui];
      if (typeof fn !== 'function') { el.textContent = 'UI.' + el.dataset.ui + ' 없음'; return; }
      const items = (MOCK[el.dataset.mock] || []).slice(0, Number(el.dataset.limit) || undefined);
      const arg = el.dataset.uiArg !== undefined ? JSON.parse(el.dataset.uiArg) : undefined;
      if (el.hasAttribute('data-ui-single')) el.innerHTML = fn(items[0], 0);
      else el.innerHTML = items.map((it, i) => (arg === undefined ? fn(it, i) : fn(it, arg))).join('');
      if (el.dataset.uiAfter && UI[el.dataset.uiAfter]) UI[el.dataset.uiAfter](el);
      requestAnimationFrame(() => { el.classList.add('is_shown'); afterPaint(el); });
      App.reveal(el);
    });
    document.querySelectorAll('[data-ui-init]').forEach(el => { if (UI[el.dataset.uiInit]) UI[el.dataset.uiInit](el); });
    if (UI.LISTS) Kit.initSliders(UI.LISTS);
    const fills = document.querySelectorAll('[data-ui-slider]');
    if (fills.length && UI.fillSlider) {
      fills.forEach(el => UI.fillSlider(el, { items: MOCK[el.dataset.mock] || [], render: UI[el.dataset.uiSlider], view: JSON.parse(el.dataset.view), empty: '항목이 없습니다.' }));
      if (UI.bindSliderControls) UI.bindSliderControls();
    }
  });
})();

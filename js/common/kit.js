/* ==========================================================
   js/common/kit.js — 모든 시안 공통 화면 도구 (window.Kit)
   core.js 다음, 시안 ui.js 앞에 불러온다.

   Kit.esc(문자) · Kit.pad(숫자) · Kit.formatDate('2026-11-22') · Kit.imgPath('main/a.jpg')
   Kit.stateMessage(오류여부, 빈목록문구)       빈 목록 / 오류 + 다시 불러오기
   Kit.initSliders(LISTS)                      카드 슬라이드 (Swiper)
       LISTS[키] = { render: 카드함수, empty: '없을 때 문구', view: { 최소너비: 보이는 수 }, data?: 배열 }
       마크업: <div class="slider" id="s-news" data-list="news"></div>
               <div class="sl_ctrl" data-target="s-news"> [data-prev] [data-current] [data-total] [data-next]
       data 를 안 주면 mock-data.js 의 MOCK[키] 를 쓴다.
   Kit.loadSlider(슬라이더, LISTS)              다시 그리기
   Kit.countUp(요소, 숫자, ms) · Kit.whenVisible(요소, fn)
   Kit.initTabs(role=tablist 요소, onChange)   WAI-ARIA 탭 (← → Home End)
   Kit.slidePanel(패널, 열기여부)               아코디언 높이 열고 닫기 (grid 트릭 대신)
   상태 확인용 쿼리: ?state=loading | empty | error
   ========================================================== */
(function () {
  'use strict';
  const ctx = document.body.dataset.ctx || '';
  const imgPath = file => ctx + '/img/' + file;
  const forcedState = App.getParam('state');
  const reduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  const pad = n => String(n).padStart(2, '0');
  const esc = s => String(s).replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' })[c]);
  const formatDate = iso => iso.replace(/-/g, '.');
  const won = n => Math.round(n).toLocaleString('ko-KR');
  const ICON = {
    arrow: '<svg viewBox="0 0 18 18" aria-hidden="true"><path d="M3.5 9h11M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>',
    arrow16: '<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>'
  };

  function stateMessage(isError, emptyText) {
    return '<div class="empty_st"><p>' + (isError ? '목록을 불러오지 못했습니다. 잠시 후 다시 시도해 주세요.' : emptyText) + '</p>' +
      (isError ? '<button class="btn btn_sm btn_line" type="button" data-retry>다시 불러오기</button>' : '') + '</div>';
  }

  /* ---------- 슬라이드 (Swiper) ----------
     LISTS[key] = { render, empty, view: { 최소너비: 한번에 보이는 카드 수 } }
     컨트롤: .sl_ctrl[data-target="슬라이더 id"] */
  const ctrlFor = slider => document.querySelector('.sl_ctrl[data-target="' + slider.id + '"]');

  /* ---------- 페이지 표시 (시안마다 모양 다르게) ----------
     시안 기본: tokens.css  --sl-pager: dots;   (슬라이더 하나만 다르게: data-pager="seg")
       dots: 동그라미 · pill: 지금 칸만 길어지는 점 · seg: 칸 나눈 막대 · bar: 채워지는 긴 막대
     dots/pill/seg 는 누르면 그 위치로 이동하는 버튼 */
  // 시안 기본값은 tokens.css 의 --sl-pager (dots · pill · seg · bar), 슬라이더 하나만 바꿀 땐 data-pager
  const pagerType = slider => slider.dataset.pager || getComputedStyle(document.documentElement).getPropertyValue('--sl-pager').trim() || 'bar';
  function pagerHTML(slider) {
    const type = pagerType(slider);
    if (type === 'bar') return '<div class="sl_prog" aria-hidden="true"><span></span></div>';
    return '<div class="sl_pager sl_pg_' + type + '" role="group" aria-label="슬라이드 위치"></div>';
  }
  function updatePager(slider, swiper, total, current) {
    const box = slider.querySelector('.sl_pager');
    if (!box) return;
    if (box.children.length !== total) {
      let html = '';
      for (let i = 0; i < total; i++) html += '<button type="button" data-go="' + i + '" aria-label="' + (i + 1) + '번째 위치로"></button>';
      box.innerHTML = html;
      if (!box._bound) {
        box._bound = true;
        box.addEventListener('click', e => {
          const b = e.target.closest('[data-go]');
          if (b && slider._swiper) slider._swiper.slideTo(Number(b.dataset.go));
        });
      }
    }
    [...box.children].forEach((b, i) => {
      if (i === current - 1) b.setAttribute('aria-current', 'true'); else b.removeAttribute('aria-current');
    });
  }

  function updateMeta(slider, swiper) {
    const total = swiper ? swiper.snapGrid.length : 0;
    const current = swiper ? Math.min(swiper.snapIndex + 1, total) : 0;
    const isStatic = total <= 1;
    slider.classList.toggle('is_stat', isStatic);
    const bar = slider.querySelector('.sl_prog span');
    if (bar) bar.style.width = (total ? (current / total) * 100 : 100) + '%';
    updatePager(slider, swiper, swiper ? total : 0, current);
    const ctrl = ctrlFor(slider);
    if (!ctrl) return;
    ctrl.classList.toggle('is_stat', isStatic);
    const cur = ctrl.querySelector('[data-current]'), tot = ctrl.querySelector('[data-total]');
    if (cur) cur.textContent = pad(current || 1);
    if (tot) tot.textContent = pad(total || 1);
    ctrl.querySelector('[data-prev]').disabled = !swiper || swiper.isBeginning;
    ctrl.querySelector('[data-next]').disabled = !swiper || swiper.isEnd;
  }

  function buildSwiper(slider, cfg) {
    const bp = {};
    Object.keys(cfg.view).forEach(w => { bp[w] = { slidesPerView: cfg.view[w], spaceBetween: Number(w) >= 769 ? 24 : 16 }; });
    slider._swiper = new Swiper(slider.querySelector('.swiper'), {
      speed: reduced ? 0 : 700,
      grabCursor: true,
      watchOverflow: true,
      threshold: 6,
      resistanceRatio: 0.55,
      mousewheel: { forceToAxis: true },
      keyboard: { enabled: true, onlyInViewport: true },
      observer: true, observeParents: true,
      breakpoints: bp,
      a11y: { prevSlideMessage: '이전 항목', nextSlideMessage: '다음 항목', firstSlideMessage: '첫 번째 항목입니다', lastSlideMessage: '마지막 항목입니다', slideLabelMessage: '{{index}} / {{slidesLength}}' },
      on: {
        init: s => updateMeta(slider, s),
        slideChange: s => updateMeta(slider, s),
        snapGridLengthChange: s => updateMeta(slider, s),
        resize: s => updateMeta(slider, s),
        update: s => updateMeta(slider, s)
      }
    });
  }

  function skeletonSlides(n) {
    let html = '';
    for (let i = 0; i < n; i++) {
      html += '<div class="swiper-slide" aria-hidden="true"><div class="skel_card">' +
        '<div class="skel skel_img"></div><div class="skel skel_line"></div>' +
        '<div class="skel skel_line is_short"></div></div></div>';
    }
    return html;
  }

  function loadSlider(slider, LISTS) {
    const cfg = LISTS[slider.dataset.list];
    const source = cfg.data || (window.MOCK && MOCK[slider.dataset.list]) || [];
    if (slider._swiper) { slider._swiper.destroy(true, true); slider._swiper = null; }
    slider.classList.remove('is_ready', 'is_shown', 'is_set', 'is_stat');
    slider.setAttribute('aria-busy', 'true');
    slider.innerHTML = '<div class="swiper"><div class="swiper-wrapper">' + skeletonSlides(4) + '</div></div>' + pagerHTML(slider);
    updateMeta(slider, null);
    if (forcedState === 'loading') return;

    App.fakeFetch(source, 400 + Math.random() * 400).then(items => {
      slider.setAttribute('aria-busy', 'false');
      if (forcedState === 'error' || forcedState === 'empty' || !items.length) {
        slider.innerHTML = stateMessage(forcedState === 'error', cfg.empty);
        slider.classList.add('is_stat');
        const ctrl = ctrlFor(slider); if (ctrl) ctrl.classList.add('is_stat');
        return;
      }
      slider.querySelector('.swiper-wrapper').innerHTML = items.map(cfg.render).join('');
      slider.classList.add('is_ready');
      buildSwiper(slider, cfg);
      requestAnimationFrame(() => requestAnimationFrame(() => {
        slider.classList.add('is_shown');
        setTimeout(() => slider.classList.add('is_set'), 1000);
      }));
    });
  }

  let ctrlBound = false;
  function initSliders(LISTS, root) {
    (root || document).querySelectorAll('.slider[data-list]').forEach(slider => {
      if (!LISTS[slider.dataset.list]) return;
      slider.addEventListener('click', e => { if (e.target.closest('[data-retry]')) loadSlider(slider, LISTS); });
      loadSlider(slider, LISTS);
    });
    if (ctrlBound) return;
    ctrlBound = true;
    document.addEventListener('click', e => {
      const btn = e.target.closest('.sl_ctrl [data-prev], .sl_ctrl [data-next]');
      if (!btn) return;
      const slider = document.getElementById(btn.closest('.sl_ctrl').dataset.target);
      const swiper = slider && slider._swiper;
      if (!swiper) return;
      if (btn.hasAttribute('data-prev')) swiper.slidePrev(); else swiper.slideNext();
    });
  }

  /* ---------- 숫자 올라가는 효과 ---------- */
  function countUp(el, to, duration) {
    if (reduced) { el.textContent = to.toLocaleString('ko-KR'); return; }
    const start = performance.now();
    const tick = now => {
      const t = Math.min(1, (now - start) / duration);
      const eased = 1 - Math.pow(1 - t, 3);
      el.textContent = Math.round(to * eased).toLocaleString('ko-KR');
      if (t < 1) requestAnimationFrame(tick);
    };
    requestAnimationFrame(tick);
  }
  function whenVisible(el, fn) {
    if (!('IntersectionObserver' in window)) { fn(); return; }
    const io = new IntersectionObserver(entries => {
      if (entries.some(e => e.isIntersecting)) { io.disconnect(); fn(); }
    }, { threshold: 0.3 });
    io.observe(el);
  }

  /* ---------- 탭 (WAI-ARIA) ---------- */
  function initTabs(tablist, onChange) {
    const tabs = [...tablist.querySelectorAll('[role="tab"]')];
    const select = (tab, focus) => {
      tabs.forEach(t => {
        const on = t === tab;
        t.setAttribute('aria-selected', String(on));
        t.tabIndex = on ? 0 : -1;
        const panel = document.getElementById(t.getAttribute('aria-controls'));
        if (!panel) return;
        panel.hidden = !on;
        if (on) { panel.classList.remove('tab_in'); void panel.offsetWidth; panel.classList.add('tab_in'); }
      });
      if (focus) tab.focus();
      if (onChange) onChange(tab);
    };
    tabs.forEach((tab, i) => {
      tab.addEventListener('click', () => select(tab, false));
      tab.addEventListener('keydown', e => {
        const dir = { ArrowRight: 1, ArrowLeft: -1 }[e.key];
        if (e.key === 'Home') { e.preventDefault(); select(tabs[0], true); }
        else if (e.key === 'End') { e.preventDefault(); select(tabs[tabs.length - 1], true); }
        else if (dir) { e.preventDefault(); select(tabs[(i + dir + tabs.length) % tabs.length], true); }
      });
    });
  }


  /* ---------- 접히는 내용 (아코디언 등): 높이를 부드럽게 열고 닫음 ----------
     CSS: .패널 { height: 0; overflow: hidden; transition: height … }
     닫힌 패널은 inert → 키보드 · 스크린리더가 안의 링크로 들어가지 않음 */
  function slidePanel(panel, open) {
    panel.inert = !open;
    if (reduced) { panel.style.height = open ? 'auto' : '0px'; return; }
    panel.style.height = panel.getBoundingClientRect().height + 'px';
    void panel.offsetHeight;
    panel.style.height = (open ? panel.scrollHeight : 0) + 'px';
    const done = e => {
      if (e.target !== panel || e.propertyName !== 'height') return;
      panel.removeEventListener('transitionend', done);
      if (open && panel.style.height !== '0px') panel.style.height = 'auto';
    };
    panel.addEventListener('transitionend', done);
  }

  window.Kit = {
    ctx, imgPath, forcedState, reduced, pad, esc, formatDate, won, ICON,
    stateMessage, updateMeta, buildSwiper, pagerHTML, skeletonSlides, loadSlider, initSliders,
    countUp, whenVisible, initTabs, slidePanel
  };
})();

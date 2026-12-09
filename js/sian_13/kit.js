/* 시안 13 전용 화면 도구 (window.Kit) — js/common/kit.js 를 복사해 속성 방식으로 줄인 판
   Kit.esc · pad · icon · imgPath · forcedState(?state=loading|empty|error) · stateMessage
   Kit.initTabs(tablist, onChange)  WAI-ARIA 탭 (← → Home End)
   Kit.initSlider(el, opts)         Swiper 카드 슬라이드: 번호 01 / 03 · 이전 · 다음 · 정지 · 시간 차오르는 칸 */
(function () {
  'use strict';
  const ctx = document.body.dataset.ctx || '';
  const imgPath = file => ctx + '/img/' + file;
  const forcedState = App.getParam('state');
  const reduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  const pad = n => String(n).padStart(2, '0');
  const esc = s => String(s).replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' })[c]);
  const icon = name => '<i class="bx ' + name + '" aria-hidden="true"></i>';

  function stateMessage(isError, text) {
    return '<div class="no_list">' + icon(isError ? 'bx-error-circle' : 'bx-search-alt') +
      '<p>' + (isError ? '목록을 불러오지 못했습니다. 잠시 후 다시 시도해 주세요.' : text) + '</p>' +
      (isError ? '<button class="btn sm btn-line-dark" type="button" data-retry>다시 불러오기</button>' : '') + '</div>';
  }

  function initTabs(tablist, onChange) {
    const tabs = [...tablist.querySelectorAll('[role="tab"]')];
    const select = (tab, focus) => {
      tabs.forEach(t => {
        const on = t === tab;
        t.setAttribute('aria-selected', String(on));
        t.tabIndex = on ? 0 : -1;
        const panel = document.getElementById(t.getAttribute('aria-controls'));
        if (panel) panel.hidden = !on;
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
    return { select: t => select(t, false) };
  }

  /* Card slider. Markup: .slide_box > .swiper > .swiper-wrapper, controls in [data-slide-ctrl="id"]
     opts = { view: { minWidth: perView }, group: true (move by perView), delay: ms autoplay } */
  function initSlider(box, opts) {
    const ctrl = document.querySelector('[data-slide-ctrl="' + box.id + '"]');
    const q = s => ctrl && ctrl.querySelector(s);
    const stopBtn = q('[data-stop]');
    const delay = opts.delay || 0;
    let paused = reduced || !delay;
    const bp = {};
    Object.keys(opts.view).forEach(w => {
      const n = opts.view[w];
      bp[w] = { slidesPerView: n, slidesPerGroup: opts.group ? n : 1, spaceBetween: Number(w) >= 769 ? 24 : 16 };
    });
    const meta = s => {
      const total = s.snapGrid.length, cur = Math.min(s.snapIndex + 1, total);
      box.dataset.stat = String(total <= 1);
      if (!ctrl) return;
      q('[data-current]').textContent = pad(cur);
      q('[data-total]').textContent = pad(total);
      const pager = document.querySelector('[data-slide-pager="' + box.id + '"]');
      if (pager) {
        if (pager.children.length !== total) {
          pager.innerHTML = Array.from({ length: total }, (_, i) =>
            '<button type="button" data-go="' + i + '" aria-label="' + (i + 1) + '번째 묶음으로"><span></span></button>').join('');
        }
        [...pager.children].forEach((b, i) => {
          if (i === cur - 1) b.setAttribute('aria-current', 'true'); else b.removeAttribute('aria-current');
          if (i === cur - 1) { b.dataset.run = 'false'; void b.offsetWidth; b.dataset.run = String(!paused); }
        });
      }
    };
    const swiper = new Swiper(box.querySelector('.swiper'), {
      speed: reduced ? 0 : 700,
      grabCursor: true,
      watchOverflow: true,
      loop: false,
      rewind: !!delay,
      keyboard: { enabled: true, onlyInViewport: true },
      breakpoints: bp,
      a11y: { prevSlideMessage: '이전 묶음', nextSlideMessage: '다음 묶음', slideLabelMessage: '{{index}} / {{slidesLength}}' },
      on: { init: meta, slideChange: meta, resize: meta, snapGridLengthChange: meta }
    });
    let timer = null, hover = false;
    const schedule = () => {
      clearTimeout(timer);
      if (paused || hover || !delay) return;
      timer = setTimeout(() => { swiper.slideNext(); schedule(); }, delay);
    };
    const setPaused = v => {
      paused = v;
      box.dataset.paused = String(v);
      if (stopBtn) {
        stopBtn.setAttribute('aria-pressed', String(v));
        stopBtn.setAttribute('aria-label', v ? '자동 넘김 시작' : '자동 넘김 정지');
        stopBtn.innerHTML = icon(v ? 'bx-play' : 'bx-pause');
      }
      meta(swiper);
      schedule();
    };
    swiper.on('slideChange', schedule);
    box.addEventListener('mouseenter', () => { hover = true; box.dataset.hover = 'true'; clearTimeout(timer); });
    box.addEventListener('mouseleave', () => { hover = false; box.dataset.hover = 'false'; meta(swiper); schedule(); });
    box.addEventListener('focusin', () => { hover = true; box.dataset.hover = 'true'; clearTimeout(timer); });
    box.addEventListener('focusout', e => { if (!box.contains(e.relatedTarget)) { hover = false; box.dataset.hover = 'false'; schedule(); } });
    if (ctrl) {
      ctrl.addEventListener('click', e => {
        if (e.target.closest('[data-prev]')) swiper.slidePrev();
        else if (e.target.closest('[data-next]')) swiper.slideNext();
        else if (e.target.closest('[data-stop]')) setPaused(!paused);
      });
    }
    const pagerEl = document.querySelector('[data-slide-pager="' + box.id + '"]');
    if (pagerEl) {
      pagerEl.addEventListener('click', e => {
        const go = e.target.closest('[data-go]');
        if (go) swiper.slideTo(Number(go.dataset.go) * (swiper.params.slidesPerGroup || 1));
      });
    }
    if (delay) box.style.setProperty('--slide_delay', delay + 'ms');
    setPaused(paused);
    return swiper;
  }

  /* Accordion panel: animate height, inert when closed */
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

  window.Kit = { ctx, imgPath, forcedState, reduced, pad, esc, icon, stateMessage, initTabs, initSlider, slidePanel };
})();

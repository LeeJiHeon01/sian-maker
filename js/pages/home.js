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

  const ctx = document.body.dataset.ctx || '';
  const imgPath = file => ctx + '/img/' + file;
  const forcedState = App.getParam('state');
  const reduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  const pad = n => String(n).padStart(2, '0');
  const esc = s => String(s).replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' })[c]);
  const formatDate = iso => iso.replace(/-/g, '.');
  const ARROW = '<svg viewBox="0 0 18 18" aria-hidden="true"><path d="M3.5 9h11M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>';

  /* ======================================================
     1. Hero
     ====================================================== */
  function initHero() {
    const hero = document.querySelector('.hero');
    if (!hero || !window.Swiper) return;
    const DELAY = 5600;
    const bar = hero.querySelector('.hero__bar span');
    const toggle = hero.querySelector('[data-hero="toggle"]');
    let paused = reduced;

    const restartBar = () => {
      bar.classList.remove('is-running');
      void bar.offsetWidth;                       // 애니메이션 처음부터 다시
      if (!paused) bar.classList.add('is-running');
    };

    const swiper = new Swiper(hero.querySelector('.hero__swiper'), {
      effect: 'fade',
      fadeEffect: { crossFade: true },
      speed: reduced ? 0 : 1000,
      loop: true,
      allowTouchMove: true,
      autoplay: reduced ? false : { delay: DELAY, disableOnInteraction: false, pauseOnMouseEnter: false },
      keyboard: { enabled: true, onlyInViewport: true },
      a11y: { enabled: true, prevSlideMessage: '이전 안내', nextSlideMessage: '다음 안내', slideLabelMessage: '{{index}} / {{slidesLength}}' },
      on: {
        init(s) { update(s); },
        slideChange(s) { update(s); }
      }
    });

    function update(s) {
      hero.querySelector('[data-current]').textContent = pad(s.realIndex + 1);
      restartBar();
    }
    hero.style.setProperty('--hero-delay', DELAY + 'ms');
    hero.querySelector('[data-total]').textContent = pad(hero.querySelectorAll('.hero__slide').length);

    const setPaused = value => {
      paused = value;
      hero.classList.toggle('is-paused', paused);
      toggle.setAttribute('aria-label', paused ? '자동 넘김 시작' : '자동 넘김 정지');
      if (!swiper.autoplay) return;
      if (paused) swiper.autoplay.stop(); else { swiper.autoplay.start(); restartBar(); }
    };
    hero.querySelector('[data-hero="prev"]').addEventListener('click', () => swiper.slidePrev());
    hero.querySelector('[data-hero="next"]').addEventListener('click', () => swiper.slideNext());
    toggle.addEventListener('click', () => setPaused(!paused));
    // 키보드 포커스가 들어오면 멈춤 (KWCAG)
    hero.addEventListener('focusin', () => { if (!paused && swiper.autoplay) { swiper.autoplay.pause(); hero.classList.add('is-paused'); } });
    hero.addEventListener('focusout', e => { if (!hero.contains(e.relatedTarget) && !paused && swiper.autoplay) { swiper.autoplay.resume(); hero.classList.remove('is-paused'); } });
    setPaused(paused);

    // ID 중복 방지: loop 복제 슬라이드 안 링크는 포커스 제외
    hero.querySelectorAll('.swiper-slide-duplicate a').forEach(a => a.setAttribute('tabindex', '-1'));
  }

  /* ======================================================
     2. Tabs (WAI-ARIA tabs pattern)
     ====================================================== */
  function initTabs(tablist, onChange) {
    const tabs = [...tablist.querySelectorAll('[role="tab"]')];
    const select = (tab, focus) => {
      tabs.forEach(t => {
        const on = t === tab;
        t.setAttribute('aria-selected', String(on));
        t.tabIndex = on ? 0 : -1;
        const panel = document.getElementById(t.getAttribute('aria-controls'));
        panel.hidden = !on;
        if (on) {
          panel.classList.remove('tab-panel-enter'); void panel.offsetWidth; panel.classList.add('tab-panel-enter');
        }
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

  /* ======================================================
     3. Sliders (Swiper)
     ====================================================== */
  const STATUS_LABEL = { available: '예약 가능', few: '마감 임박', closed: '예약 마감' };

  function facilityCard(f) {
    return '<li class="swiper-slide"><a class="res-card" href="#" data-soon>' +
      '<div class="res-card__media"><img src="' + imgPath(f.img) + '" alt="" loading="lazy" width="800" height="600">' +
        '<span class="status status--' + f.status + '">' + STATUS_LABEL[f.status] + '</span></div>' +
      '<div class="res-card__body">' +
        '<p class="res-card__meta">' + esc(f.category) + ' · ' + esc(f.location) + '</p>' +
        '<h3 class="res-card__name">' + esc(f.name) + '</h3>' +
        '<dl class="res-card__spec"><dt>수용</dt><dd>최대 ' + f.capacity + '명</dd><dt>요금</dt><dd>' + esc(f.fee) + '</dd></dl>' +
        '<p class="res-card__foot"><span>' + esc(f.statusText) + '</span>' +
          (f.status === 'closed' ? '' : '<span class="res-card__go">예약하기 ' + ARROW + '</span>') + '</p>' +
      '</div></a></li>';
  }

  function equipmentCard(e) {
    const out = e.stock === 0;
    return '<li class="swiper-slide"><a class="res-card res-card--equipment' + (out ? ' is-out' : '') + '" href="#" data-soon>' +
      '<div class="res-card__media"><img src="' + imgPath(e.img) + '" alt="" loading="lazy" width="640" height="640">' +
        '<span class="status ' + (out ? 'status--closed">모두 대여 중' : (e.stock <= 1 ? 'status--few">' + e.stock + '대 남음' : 'status--available">대여 가능')) + '</span></div>' +
      '<div class="res-card__body">' +
        '<p class="res-card__meta">' + esc(e.category) + '</p>' +
        '<h3 class="res-card__name">' + esc(e.name) + '</h3>' +
        '<p class="res-card__model">' + esc(e.model) + '</p>' +
        '<p class="res-card__foot"><span>' + esc(e.unit) + '</span>' +
          '<span class="stock">' + (out ? '잔여 0대' : '잔여 <strong>' + e.stock + '</strong> / ' + e.total + '대') + '</span></p>' +
      '</div></a></li>';
  }

  function newsCard(n) {
    return '<li class="swiper-slide"><a class="news-card" href="#" data-soon>' +
      '<div class="news-card__media"><img src="' + imgPath(n.img) + '" alt="" loading="lazy" width="640" height="400"></div>' +
      '<p class="news-card__meta"><b>' + esc(n.press) + '</b> · <time datetime="' + n.date + '">' + formatDate(n.date) + '</time></p>' +
      '<h3 class="news-card__title">' + esc(n.title) + '</h3>' +
      '</a></li>';
  }

  // 화면 너비별 한 번에 보이는 카드 수 — home.css의 --per-view와 맞춘다
  const LISTS = {
    facilities: { render: facilityCard,  empty: '지금 예약할 수 있는 시설이 없습니다.', view: { 0: 1, 601: 2, 769: 3, 1025: 4 } },
    equipment:  { render: equipmentCard, empty: '대여 가능한 장비가 없습니다.',        view: { 0: 2, 769: 3, 1025: 4 } },
    news:       { render: newsCard,      empty: '등록된 언론보도가 없습니다.',        view: { 0: 1, 601: 2, 769: 3, 1025: 4 } }
  };

  const ctrlFor = slider => document.querySelector('.slider-ctrl[data-target="' + slider.id + '"]');

  function updateMeta(slider, swiper) {
    const total = swiper ? swiper.snapGrid.length : 0;
    const current = swiper ? Math.min(swiper.snapIndex + 1, total) : 0;
    const isStatic = total <= 1;
    slider.classList.toggle('is-static', isStatic);
    const bar = slider.querySelector('.slider-progress span');
    if (bar) bar.style.width = (total ? (current / total) * 100 : 100) + '%';
    const ctrl = ctrlFor(slider);
    if (!ctrl) return;
    ctrl.classList.toggle('is-static', isStatic);
    ctrl.querySelector('[data-current]').textContent = pad(current || 1);
    ctrl.querySelector('[data-total]').textContent = pad(total || 1);
    ctrl.querySelector('[data-prev]').disabled = !swiper || swiper.isBeginning;
    ctrl.querySelector('[data-next]').disabled = !swiper || swiper.isEnd;
  }

  function buildSwiper(slider, cfg) {
    const bp = {};
    Object.keys(cfg.view).forEach(w => { bp[w] = { slidesPerView: cfg.view[w], spaceBetween: Number(w) >= 769 ? 24 : 16 }; });
    const swiper = new Swiper(slider.querySelector('.swiper'), {
      speed: reduced ? 0 : 700,
      grabCursor: true,
      watchOverflow: true,
      threshold: 6,                        // 살짝 클릭할 때 끌림으로 오인하지 않게
      resistanceRatio: 0.55,               // 끝에서 당기면 부드럽게 버팀
      mousewheel: { forceToAxis: true },   // 트랙패드 가로 스와이프만 슬라이드, 세로 스크롤은 페이지
      keyboard: { enabled: true, onlyInViewport: true },
      observer: true, observeParents: true, // 탭으로 숨겨졌다 나타나도 크기 다시 계산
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
    slider._swiper = swiper;
  }

  function skeletonSlides(n) {
    let html = '';
    for (let i = 0; i < n; i++) {
      html += '<li class="swiper-slide" aria-hidden="true"><div class="skeleton-card">' +
        '<div class="skeleton skeleton-card__media"></div><div class="skeleton skeleton-card__line"></div>' +
        '<div class="skeleton skeleton-card__line is-short"></div></div></li>';
    }
    return html;
  }

  function stateMessage(isError, emptyText) {
    return '<div class="empty-state"><p>' + (isError ? '목록을 불러오지 못했습니다. 잠시 후 다시 시도해 주세요.' : emptyText) + '</p>' +
      (isError ? '<button class="btn btn--sm btn--line" type="button" data-retry>다시 불러오기</button>' : '') + '</div>';
  }

  function loadSlider(slider) {
    const cfg = LISTS[slider.dataset.list];
    if (slider._swiper) { slider._swiper.destroy(true, true); slider._swiper = null; }
    slider.classList.remove('is-ready', 'is-shown', 'is-settled', 'is-static');
    slider.setAttribute('aria-busy', 'true');
    slider.innerHTML = '<div class="swiper"><ul class="swiper-wrapper">' + skeletonSlides(4) + '</ul></div>' +
      '<div class="slider-progress" aria-hidden="true"><span></span></div>';
    updateMeta(slider, null);
    if (forcedState === 'loading') return;

    App.fakeFetch(MOCK[slider.dataset.list], 400 + Math.random() * 400).then(items => {
      slider.setAttribute('aria-busy', 'false');
      if (forcedState === 'error' || forcedState === 'empty' || !items.length) {
        slider.innerHTML = stateMessage(forcedState === 'error', cfg.empty);
        slider.classList.add('is-static');
        const ctrl = ctrlFor(slider); if (ctrl) ctrl.classList.add('is-static');
        return;
      }
      slider.querySelector('.swiper-wrapper').innerHTML = items.map(cfg.render).join('');
      slider.classList.add('is-ready');
      buildSwiper(slider, cfg);
      requestAnimationFrame(() => requestAnimationFrame(() => {
        slider.classList.add('is-shown');
        setTimeout(() => slider.classList.add('is-settled'), 1000);
      }));
    });
  }

  function initSliders() {
    document.querySelectorAll('.slider[data-list]').forEach(slider => {
      slider.addEventListener('click', e => { if (e.target.closest('[data-retry]')) loadSlider(slider); });
      loadSlider(slider);
    });
    // 이전/다음: 컨트롤의 data-target이 가리키는 슬라이더를 움직인다 (탭 전환 시 대상만 바꿈)
    document.addEventListener('click', e => {
      const btn = e.target.closest('.slider-ctrl [data-prev], .slider-ctrl [data-next]');
      if (!btn) return;
      const slider = document.getElementById(btn.closest('.slider-ctrl').dataset.target);
      const swiper = slider && slider._swiper;
      if (!swiper) return;
      if (btn.hasAttribute('data-prev')) swiper.slidePrev(); else swiper.slideNext();
    });
  }

  /* ======================================================
     4. Board (공지사항 · 자료실)
     ====================================================== */
  function postCard(p) {
    return '<li><a class="post" href="#" data-soon>' +
      '<p class="post__top"><span class="tag">' + esc(p.tag) + '</span>' + (p.isNew ? '<span class="tag tag--new">NEW</span>' : '') + '</p>' +
      '<h3 class="post__title">' + esc(p.title) + '</h3>' +
      '<p class="post__date"><time datetime="' + p.date + '">' + formatDate(p.date) + '</time>' + ARROW + '</p>' +
      '</a></li>';
  }

  function loadBoard(list) {
    const key = list.dataset.board;
    list.classList.remove('is-shown');
    list.setAttribute('aria-busy', 'true');
    list.innerHTML = '<li class="skeleton post-skeleton" aria-hidden="true"></li>'.repeat(4);
    if (forcedState === 'loading') return;
    App.fakeFetch(MOCK[key], 350 + Math.random() * 300).then(items => {
      list.setAttribute('aria-busy', 'false');
      if (forcedState === 'error' || forcedState === 'empty' || !items.length) {
        list.innerHTML = '<li class="post-grid__state">' + stateMessage(forcedState === 'error', key === 'notices' ? '등록된 공지사항이 없습니다.' : '등록된 자료가 없습니다.') + '</li>';
        return;
      }
      list.innerHTML = items.slice(0, 4).map(postCard).join('');
      requestAnimationFrame(() => list.classList.add('is-shown'));
    });
  }

  function initBoards() {
    document.querySelectorAll('[data-board]').forEach(list => {
      list.addEventListener('click', e => { if (e.target.closest('[data-retry]')) loadBoard(list); });
      loadBoard(list);
    });
  }

  /* ======================================================
     5. Calendar
     ====================================================== */
  function initCalendar() {
    const cal = document.querySelector('.calendar');
    if (!cal) return;
    const body = cal.querySelector('[data-cal-body]');
    const monthLabel = cal.querySelector('[data-cal-month]');
    const caption = cal.querySelector('[data-cal-caption]');
    const list = cal.querySelector('[data-cal-list]');
    const TYPE_LABEL = { edu: '교육', event: '행사', notice: '접수 · 안내' };
    const WEEK = ['일', '월', '화', '수', '목', '금', '토'];

    const today = new Date(); today.setHours(0, 0, 0, 0);
    const iso = d => d.getFullYear() + '-' + pad(d.getMonth() + 1) + '-' + pad(d.getDate());
    const parse = s => { const [y, m, d] = s.split('-').map(Number); return new Date(y, m - 1, d); };
    let view = new Date(today.getFullYear(), today.getMonth(), 1);
    const events = (MOCK.events || []).map(e => Object.assign({}, e, { s: parse(e.start), e: parse(e.end) }))
      .sort((a, b) => a.s - b.s);

    function render() {
      const y = view.getFullYear(), m = view.getMonth();
      monthLabel.textContent = y + '년 ' + (m + 1) + '월';
      caption.textContent = y + '년 ' + (m + 1) + '월 교육 · 행사 일정';
      const start = new Date(y, m, 1 - new Date(y, m, 1).getDay());
      let html = '';
      for (let w = 0; w < 6; w++) {
        const weekStart = new Date(start); weekStart.setDate(start.getDate() + w * 7);
        if (w >= 4 && weekStart.getMonth() !== m) break;
        html += '<tr>';
        for (let d = 0; d < 7; d++) {
          const day = new Date(weekStart); day.setDate(weekStart.getDate() + d);
          const cls = [d === 0 ? 'is-sun' : '', d === 6 ? 'is-sat' : '', day.getMonth() !== m ? 'is-other' : '', +day === +today ? 'is-today' : ''].filter(Boolean).join(' ');
          const dayEvents = events.filter(e => day >= e.s && day <= e.e).slice(0, 2);
          const evHtml = dayEvents.map(e => {
            const isStart = +day === +e.s, isEnd = +day === +e.e;
            const showText = isStart || d === 0;
            return '<span class="cal-ev cal-ev--' + e.type + (isStart ? ' is-start' : '') + (isEnd ? ' is-end' : '') + '" title="' + esc(e.title) + '">' +
              (showText ? esc(e.title) : '&nbsp;') + '</span>';
          }).join('');
          const label = (day.getMonth() + 1) + '월 ' + day.getDate() + '일 ' + WEEK[d] + '요일' +
            (+day === +today ? ', 오늘' : '') + (dayEvents.length ? ', 일정 ' + dayEvents.map(e => e.title).join(', ') : '');
          html += '<td class="' + cls + '"><span class="sr-only">' + label + '</span>' +
            '<span class="cal-day" aria-hidden="true">' + day.getDate() + '</span>' +
            (evHtml ? '<span class="cal-events" aria-hidden="true">' + evHtml + '</span>' : '') + '</td>';
        }
        html += '</tr>';
      }
      body.innerHTML = html;

      const monthStart = new Date(y, m, 1), monthEnd = new Date(y, m + 1, 0);
      const inMonth = events.filter(e => e.e >= monthStart && e.s <= monthEnd).slice(0, 4);
      const fmt = d => (d.getMonth() + 1) + '.' + pad(d.getDate()) + '(' + WEEK[d.getDay()] + ')';
      list.innerHTML = inMonth.length ? inMonth.map(e =>
        '<li><span class="when when--' + e.type + '">' + fmt(e.s) + (+e.s !== +e.e ? ' – ' + fmt(e.e) : '') + '</span>' +
        '<span class="what"><span class="sr-only">' + TYPE_LABEL[e.type] + ': </span>' + esc(e.title) + '</span></li>'
      ).join('') : '<li class="empty">이달에 등록된 일정이 없습니다.</li>';
    }

    function go(diff) {
      const dir = diff > 0 ? 1 : -1;
      if (reduced) { view = new Date(view.getFullYear(), view.getMonth() + diff, 1); render(); return; }
      cal.style.setProperty('--cal-shift', (-dir * 16) + 'px');
      cal.classList.add('is-changing');
      setTimeout(() => {
        view = new Date(view.getFullYear(), view.getMonth() + diff, 1);
        render();
        cal.style.setProperty('--cal-shift', (dir * 16) + 'px');
        requestAnimationFrame(() => requestAnimationFrame(() => cal.classList.remove('is-changing')));
      }, 200);
    }

    cal.querySelector('[data-cal="prev"]').addEventListener('click', () => go(-1));
    cal.querySelector('[data-cal="next"]').addEventListener('click', () => go(1));
    cal.querySelector('[data-cal="today"]').addEventListener('click', () => {
      const diff = (today.getFullYear() - view.getFullYear()) * 12 + today.getMonth() - view.getMonth();
      if (diff) go(diff);
    });
    render();
  }

  /* ======================================================
     Init
     ====================================================== */
  document.addEventListener('DOMContentLoaded', () => {
    initHero();
    initSliders();
    initBoards();
    initCalendar();

    // 예약 탭: 시설/장비 전환 시 이전·다음 컨트롤 대상도 바꾼다
    const reserveTabs = document.querySelector('.reserve [role="tablist"]');
    if (reserveTabs) initTabs(reserveTabs, tab => {
      const target = tab.id === 'tab-equipment' ? 'equipment-rail' : 'facility-rail';
      const ctrl = document.querySelector('.reserve .slider-ctrl');
      ctrl.dataset.target = target;
      const slider = document.getElementById(target);
      if (slider._swiper) { slider._swiper.update(); }
      updateMeta(slider, slider._swiper || null);
      if (!slider._swiper && slider.classList.contains('is-static')) ctrl.classList.add('is-static');
    });

    // 게시판 탭: 더보기 링크 문구도 바꾼다
    const boardTabs = document.querySelector('.board [role="tablist"]');
    if (boardTabs) initTabs(boardTabs, tab => {
      const more = document.querySelector('.board [data-more]');
      if (more) more.firstChild.textContent = (tab.id === 'tab-resources' ? '자료실 더보기 ' : '더보기 ');
    });
  });
})();

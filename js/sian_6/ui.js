/* ==========================================================
   js/sian_6/ui.js — 시안 6(한결 AI 교육센터) 재사용 화면 조각 (window.UI)
   메인 말고 다른 페이지(과정 목록, 과정 상세, 공지, 일정 등)에서도 그대로 불러 쓴다.
   스타일은 css/sian_6/components.css 의 같은 이름 블록.

   UI.initHeroSlider(.hero 요소)   메인 비주얼: 페이드 · 자동 넘김 · 진행 막대 · 정지 버튼 (KWCAG)
   UI.courseCard(과정)             사진 + 수준 + D-day + 좌석 막대 + 찜 · 신청 버튼 카드 .crs
   UI.applyButton(과정) · UI.seatInfo(과정) · UI.dday('2026-12-01')
   UI.fillSlider(슬라이더, { items, render, view, empty, state })   카드 슬라이드 그리기
   UI.showSkeleton(슬라이더, 스켈레톤HTML, 개수) · UI.COURSE_SKELETON
   UI.bindSliderControls()         .sl_ctrl 이전/다음 (페이지에서 한 번)
   UI.noticeRow(글)                공지 한 줄 .ntc
   UI.faqItem(질문) + UI.initAccordion(감싼요소)
   UI.reviewCard(후기)             인용 카드 .rv
   UI.initCalendar(.cal 요소) 월 달력 + 이달 일정 목록
   UI.KEY_SAVED · UI.KEY_APPLIED   찜 · 신청 내역 저장 키 (App.store)
   ── 서브 화면 ──
   UI.url('화면 이름', {쿼리})      /jsp/sian_6/메뉴/하위메뉴/화면.jsp?… (ROUTES 표)
   UI.courseState(과정)            'soon' 접수 예정 · 'open' 모집 중 · 'end' 모집 종료
   UI.courseArticle(과정)          목록 그리드용 과정 카드 (슬라이드는 courseCard)
   UI.initList({ list, items, per, render, count, pager })  목록 + 쪽 번호 + 건수 + 불러오기 상태
   UI.bindSearch(form, fn) · UI.bindChips(칩 묶음, fn)
   UI.noticeItem · qnaItem         게시판 줄 .brow
   UI.reviewItem · myCourseCard    후기 카드 .rvc · 내 강의실 카드 .mcc
   UI.fileBtn([이름, 크기])         첨부 한 줄 (내려받기 아이콘 + 파일명 + 크기)
   UI.checkForm(form) · liveCheck · setError   폼 검사 (required · data-check)
   UI.initAgree(root)              약관 전체 동의
   UI.confirm('문장', '버튼', 위험?) 확인 창 (include/confirm.jsp) → Promise. 위험=true면 빨간 확인 버튼
   UI.goStep(root, n)              단계 화면 전환 (.stp 표시 함께)
   ========================================================== */
(function () {
  'use strict';
  const { imgPath, reduced, pad, esc, formatDate, stateMessage, updateMeta, buildSwiper } = Kit;
  const ctrlFor = slider => document.querySelector('.sl_ctrl[data-target="' + slider.id + '"]');

  const HEART = '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 20s-7.5-4.6-7.5-10.2A4.3 4.3 0 0112 7.3a4.3 4.3 0 017.5 2.5C19.5 15.4 12 20 12 20z" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round"/></svg>';

  const KEY_SAVED = 'sian6.savedCourses';
  const KEY_APPLIED = 'sian6.applications';
  const LEVEL_LABEL = { intro: '입문', apply: '활용', pro: '실무' };
  const courseById = id => MOCK.courses.find(c => c.id === Number(id));

  // 서브 화면 주소: UI.url('courseDetail', { id: 3 }) → /jsp/sian_6/course/course/courseDetail.jsp?id=3
  // 화면 파일 이름 → 메뉴/하위메뉴 폴더. 화면을 옮기거나 더하면 이 표만 고친다.
  const ROUTES = {
    about: 'about/intro',
    location: 'about/location',
    courseList: 'course/course',
    courseDetail: 'course/course',
    visitForm: 'course/visit',
    applyForm: 'apply/apply',
    applyList: 'apply/check',
    guide: 'apply/guide',
    scheduleList: 'learn/schedule',
    certList: 'learn/cert',
    laptopForm: 'learn/laptop',
    noticeList: 'community/notice',
    noticeDetail: 'community/notice',
    reviewList: 'community/review',
    reviewDetail: 'community/review',
    faqList: 'community/faq',
    qnaList: 'community/qna',
    qnaDetail: 'community/qna',
    qnaForm: 'community/qna',
    myCourseList: 'mypage/course',
    myInfoForm: 'mypage/info',
    login: 'member/login',
    joinForm: 'member/join',
    find: 'member/find',
    searchList: 'help/search',
    sitemap: 'help/sitemap',
    policy: 'help/policy'
  };
  const url = (name, q) => Kit.ctx + '/jsp/sian_6/' + ROUTES[name] + '/' + name + '.jsp' + (q ? '?' + new URLSearchParams(q).toString() : '');
  const applications = () => App.store.get(KEY_APPLIED, []);
  const appliedTo = id => applications().some(a => a.courseId === Number(id));

  /* 메인 비주얼 슬라이드 */
  function initHeroSlider(hero) {
    if (!hero || !window.Swiper) return;
    const DELAY = 6000;
    const bar = hero.querySelector('.hero_bar span');
    const toggle = hero.querySelector('[data-hero="toggle"]');
    let paused = reduced;

    const restartBar = () => {
      bar.classList.remove('is_run');
      void bar.offsetWidth;
      if (!paused) bar.classList.add('is_run');
    };

    const swiper = new Swiper(hero.querySelector('.hero_sw'), {
      effect: 'fade',
      fadeEffect: { crossFade: true },
      speed: reduced ? 0 : 900,
      loop: true,
      autoHeight: false,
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
    hero.querySelector('[data-total]').textContent = pad(hero.querySelectorAll('.hero_sl').length);

    const setPaused = value => {
      paused = value;
      hero.classList.toggle('is_pause', paused);
      toggle.setAttribute('aria-label', paused ? '자동 넘김 시작' : '자동 넘김 정지');
      if (!swiper.autoplay) return;
      if (paused) swiper.autoplay.stop(); else { swiper.autoplay.start(); restartBar(); }
    };
    hero.querySelector('[data-hero="prev"]').addEventListener('click', () => swiper.slidePrev());
    hero.querySelector('[data-hero="next"]').addEventListener('click', () => swiper.slideNext());
    toggle.addEventListener('click', () => setPaused(!paused));
    // Pause while keyboard focus is inside (KWCAG)
    hero.addEventListener('focusin', () => { if (!paused && swiper.autoplay) { swiper.autoplay.pause(); hero.classList.add('is_pause'); } });
    hero.addEventListener('focusout', e => { if (!hero.contains(e.relatedTarget) && !paused && swiper.autoplay) { swiper.autoplay.resume(); hero.classList.remove('is_pause'); } });
    setPaused(paused);
  }

  /* 카드 슬라이드 그리기 (스켈레톤 → 카드 순서대로 등장) */
  function fillSlider(slider, opts) {
    if (slider._swiper) { slider._swiper.destroy(true, true); slider._swiper = null; }
    slider.classList.remove('is_ready', 'is_shown', 'is_set', 'is_stat');
    const items = opts.items;
    if (!items.length || opts.state) {
      slider.innerHTML = stateMessage(opts.state === 'error', opts.empty);
      slider.classList.add('is_stat');
      const ctrl = ctrlFor(slider); if (ctrl) ctrl.classList.add('is_stat');
      return;
    }
    slider.innerHTML = '<div class="swiper"><div class="swiper-wrapper">' + items.map(opts.render).join('') + '</div></div>' +
      Kit.pagerHTML(slider);
    slider.querySelectorAll('[data-fill]').forEach(el => el.style.setProperty('--fill', el.dataset.fill + '%'));
    slider.classList.add('is_ready');
    buildSwiper(slider, { view: opts.view });
    requestAnimationFrame(() => requestAnimationFrame(() => {
      slider.classList.add('is_shown');
      setTimeout(() => slider.classList.add('is_set'), 1000);
    }));
  }

  function showSkeleton(slider, skeleton, perView) {
    if (slider._swiper) { slider._swiper.destroy(true, true); slider._swiper = null; }
    slider.classList.remove('is_ready', 'is_shown', 'is_set', 'is_stat');
    slider.setAttribute('aria-busy', 'true');
    slider.innerHTML = '<div class="swiper"><div class="swiper-wrapper">' + skeleton.repeat(perView) + '</div></div>' +
      Kit.pagerHTML(slider);
    updateMeta(slider, null);
  }

  function bindSliderControls() {
    document.addEventListener('click', e => {
      const btn = e.target.closest('.sl_ctrl [data-prev], .sl_ctrl [data-next]');
      if (!btn) return;
      const slider = document.getElementById(btn.closest('.sl_ctrl').dataset.target);
      const swiper = slider && slider._swiper;
      if (!swiper) return;
      if (btn.hasAttribute('data-prev')) swiper.slidePrev(); else swiper.slideNext();
    });
  }

  /* 과정 카드 */
  const today = new Date(); today.setHours(0, 0, 0, 0);
  function dday(iso) {
    const [y, m, d] = iso.split('-').map(Number);
    const diff = Math.round((new Date(y, m - 1, d) - today) / 86400000);
    return diff === 0 ? '오늘 마감' : diff > 0 ? 'D-' + diff : '접수 종료';
  }

  function seatInfo(c) {
    const st = courseState(c);
    if (st === 'soon') return { cls: 'seat_soon', text: formatDate(c.open) + ' 접수 시작 · 정원 ' + c.capacity + '명' };
    if (st === 'end') return { cls: 'seat_end', text: '모집 종료' };
    const left = c.capacity - c.applied;
    if (left <= 0) return { cls: 'seat_full', text: '정원 마감 · 대기 접수 중' };
    if (left <= 3) return { cls: 'seat_few', text: '마감 임박 · ' + left + '자리 남음' };
    return { cls: '', text: '모집 중 · ' + left + '자리 남음' };
  }

  // 과정 접수 상태: soon(접수 예정) · open(모집 중) · end(모집 종료)
  function courseState(c) {
    const d = s => { const [y, m, dd] = s.split('-').map(Number); return new Date(y, m - 1, dd); };
    if (c.open && d(c.open) > today) return 'soon';
    if (d(c.deadline) < today) return 'end';
    return 'open';
  }

  function applyButton(c) {
    const st = courseState(c);
    if (st === 'soon') return '<span class="apb apb_off">' + formatDate(c.open).slice(5) + ' 접수 시작</span>';
    if (st === 'end') return '<span class="apb apb_off">모집 종료</span>';
    if (appliedTo(c.id)) return '<button class="apb apb_done" type="button" aria-disabled="true">신청 완료</button>';
    const full = c.applied >= c.capacity;
    return '<button class="apb' + (full ? ' apb_wait' : '') + '" type="button" data-apply-course="' + c.id + '">' +
      (full ? '대기 신청' : '신청하기') + '<span class="blind">: ' + esc(c.title) + '</span></button>';
  }

  function courseCard(c) { return '<div class="swiper-slide">' + courseArticle(c) + '</div>'; }
  function courseArticle(c) {
    const saved = App.store.get(KEY_SAVED, []).includes(c.id);
    const seats = seatInfo(c);
    const fill = Math.min(100, Math.round(c.applied / c.capacity * 100));
    const st = courseState(c);
    const sticker = st === 'soon' ? '접수 예정' : st === 'end' ? '모집 종료' : dday(c.deadline);
    return '<article class="crs' + (st === 'end' ? ' is_end' : '') + '" data-course="' + c.id + '">' +
      '<div class="crs_img"><img src="' + imgPath(c.img) + '" alt="" loading="lazy" width="800" height="500">' +
        '<span class="crs_lv">' + LEVEL_LABEL[c.level] + '</span>' +
        '<span class="crs_dday' + (st !== 'open' ? ' is_off' : '') + '">' + sticker + '<span class="blind"> 접수 마감 ' + formatDate(c.deadline) + '</span></span></div>' +
      '<div class="crs_body">' +
        '<p class="crs_tgt">' + esc(c.target) + ' · ' + c.sessions + '회</p>' +
        '<h3 class="crs_tit"><a class="crs_link" href="' + url('courseDetail', { id: c.id }) + '">' + esc(c.title) + '</a></h3>' +
        '<dl class="crs_spec"><dt>기간</dt><dd>' + c.period + ' (' + c.days + ')</dd><dt>시간</dt><dd>' + c.time + '</dd><dt>장소</dt><dd>' + esc(c.place) + '</dd></dl>' +
        '<div class="seat ' + seats.cls + '"><p class="seat_text"><span>' + seats.text + '</span><span><b>' + c.applied + '</b> / ' + c.capacity + '명</span></p>' +
          '<div class="seat_bar" aria-hidden="true"><span data-fill="' + fill + '"></span></div></div>' +
        '<div class="crs_foot"><span class="crs_fee">수강료 무료</span>' +
          '<div class="crs_act">' +
            '<button class="save_btn" type="button" aria-pressed="' + saved + '" data-save="' + c.id + '" aria-label="' + esc(c.title) + ' 찜하기">' + HEART + '</button>' +
            applyButton(c) +
          '</div></div>' +
      '</div></article>';
  }

  const COURSE_SKELETON = '<div class="swiper-slide" aria-hidden="true"><div class="skel_card">' +
    '<div class="skel skel_img"></div><div class="skel skel_line"></div>' +
    '<div class="skel skel_line is_short"></div></div></div>';

  /* 공지 한 줄 */
  function noticeRow(n) {
    return '<li><a class="ntc" href="' + url('noticeDetail', { id: n.id }) + '">' +
      '<span class="tag">' + esc(n.tag) + '</span>' +
      '<span class="ntc_tit">' + esc(n.title) + (n.isNew ? '<span class="tag tag_new">NEW</span>' : '') + '</span>' +
      '<time class="ntc_date" datetime="' + n.date + '">' + formatDate(n.date) + '</time>' +
      '</a></li>';
  }

  /* FAQ 아코디언 */
  function faqItem(item) {
    return '<div class="acc_item">' +
      '<h3><button class="acc_btn" type="button" aria-expanded="false" aria-controls="faq-' + item.id + '" id="faq-btn-' + item.id + '">' +
        '<span class="acc_q" aria-hidden="true">Q</span><span>' + esc(item.q) + '</span>' +
        '<svg viewBox="0 0 20 20" aria-hidden="true"><path d="M5 7.5l5 5 5-5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>' +
      '</button></h3>' +
      '<div class="acc_panel" id="faq-' + item.id + '" role="region" aria-labelledby="faq-btn-' + item.id + '"><div><p>' + esc(item.a) + '</p></div></div>' +
      '</div>';
  }
  function initAccordion(box) {
    box.querySelectorAll('.acc_panel').forEach(p => { p.inert = true; });
    box.addEventListener('click', e => {
      const btn = e.target.closest('.acc_btn');
      if (!btn) return;
      const item = btn.closest('.acc_item');
      const open = !item.classList.contains('is_open');
      item.classList.toggle('is_open', open);
      btn.setAttribute('aria-expanded', String(open));
      Kit.slidePanel(item.querySelector('.acc_panel'), open);
    });
  }

  /* 후기 카드 */
  function reviewCard(r) {
    return '<div class="swiper-slide"><figure class="rv">' +
      '<blockquote class="rv_quote"><p>' + esc(r.quote) + '</p></blockquote>' +
      '<figcaption class="rv_who"><span class="rv_ava" aria-hidden="true">' + esc(r.name.charAt(0)) + '</span>' +
        '<span><span class="rv_name">' + esc(r.name) + ' 님</span><br><span class="rv_meta">' + esc(r.meta) + '</span></span></figcaption>' +
      '</figure></div>';
  }

  /* 월 달력 */
  function initCalendar(cal) {
    if (!cal) return;
    const body = cal.querySelector('[data-cal-body]');
    const monthLabel = cal.querySelector('[data-cal-month]');
    const caption = cal.querySelector('[data-cal-caption]');
    const list = cal.querySelector('[data-cal-list]');
    const TYPE_LABEL = { edu: '교육', event: '행사', notice: '접수 · 안내' };
    const WEEK = ['일', '월', '화', '수', '목', '금', '토'];

    const parse = s => { const [y, m, d] = s.split('-').map(Number); return new Date(y, m - 1, d); };
    let view = new Date(today.getFullYear(), today.getMonth(), 1);
    const events = (MOCK.events || []).map(e => Object.assign({}, e, { s: parse(e.start), e: parse(e.end) }))
      .sort((a, b) => a.s - b.s);

    function render() {
      const y = view.getFullYear(), m = view.getMonth();
      monthLabel.textContent = y + '년 ' + (m + 1) + '월';
      caption.textContent = y + '년 ' + (m + 1) + '월 교육 일정';
      const start = new Date(y, m, 1 - new Date(y, m, 1).getDay());
      let html = '';
      for (let w = 0; w < 6; w++) {
        const weekStart = new Date(start); weekStart.setDate(start.getDate() + w * 7);
        if (w >= 4 && weekStart.getMonth() !== m) break;
        html += '<tr>';
        for (let d = 0; d < 7; d++) {
          const day = new Date(weekStart); day.setDate(weekStart.getDate() + d);
          const cls = [d === 0 ? 'is_sun' : '', d === 6 ? 'is_sat' : '', day.getMonth() !== m ? 'is_other' : '', +day === +today ? 'is_today' : ''].filter(Boolean).join(' ');
          const dayEvents = events.filter(e => day >= e.s && day <= e.e).slice(0, 2);
          const evHtml = dayEvents.map(e => {
            const isStart = +day === +e.s, isEnd = +day === +e.e;
            return '<span class="ce ce_' + e.type + (isStart ? ' is_start' : '') + (isEnd ? ' is_end' : '') + '" title="' + esc(e.title) + '">' +
              (isStart || d === 0 ? esc(e.title) : '&nbsp;') + '</span>';
          }).join('');
          const label = (day.getMonth() + 1) + '월 ' + day.getDate() + '일 ' + WEEK[d] + '요일' +
            (+day === +today ? ', 오늘' : '') + (dayEvents.length ? ', 일정 ' + dayEvents.map(e => e.title).join(', ') : '');
          html += '<td class="' + cls + '"><span class="blind">' + label + '</span>' +
            '<span class="cal_day" aria-hidden="true">' + day.getDate() + '</span>' +
            (evHtml ? '<span class="cal_evs" aria-hidden="true">' + evHtml + '</span>' : '') + '</td>';
        }
        html += '</tr>';
      }
      body.innerHTML = html;

      const monthStart = new Date(y, m, 1), monthEnd = new Date(y, m + 1, 0);
      const inMonth = events.filter(e => e.e >= monthStart && e.s <= monthEnd).slice(0, 4);
      const fmt = d => (d.getMonth() + 1) + '.' + pad(d.getDate()) + '(' + WEEK[d.getDay()] + ')';
      list.innerHTML = inMonth.length ? inMonth.map(e =>
        '<li><span class="wh wh_' + e.type + '">' + fmt(e.s) + (+e.s !== +e.e ? ' – ' + fmt(e.e) : '') + '</span>' +
        '<span class="what"><span class="blind">' + TYPE_LABEL[e.type] + ': </span>' + esc(e.title) + '</span></li>'
      ).join('') : '<li class="empty">이달에 등록된 일정이 없습니다.</li>';
    }

    function go(diff) {
      const dir = diff > 0 ? 1 : -1;
      if (reduced) { view = new Date(view.getFullYear(), view.getMonth() + diff, 1); render(); return; }
      cal.style.setProperty('--cal-shift', (-dir * 16) + 'px');
      cal.classList.add('is_chg');
      setTimeout(() => {
        view = new Date(view.getFullYear(), view.getMonth() + diff, 1);
        render();
        cal.style.setProperty('--cal-shift', (dir * 16) + 'px');
        requestAnimationFrame(() => requestAnimationFrame(() => cal.classList.remove('is_chg')));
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


  /* ==========================================================
     서브 화면 조각 (jsp/sian_6/<메뉴>/<하위메뉴>/*)
     ========================================================== */
  const IC = {
    clip: '<svg viewBox="0 0 20 20" aria-hidden="true"><path d="M14.5 9.5l-5.2 5.2a3.2 3.2 0 01-4.5-4.5l6-6a2.1 2.1 0 013 3l-6 6a1 1 0 01-1.5-1.5l5.2-5.2" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round"/></svg>',
    lock: '<svg viewBox="0 0 20 20" aria-hidden="true"><rect x="4.5" y="9" width="11" height="8" rx="2" fill="none" stroke="currentColor" stroke-width="1.6"/><path d="M7 9V6.5a3 3 0 016 0V9" fill="none" stroke="currentColor" stroke-width="1.6"/></svg>',
    pin: '<svg viewBox="0 0 20 20" aria-hidden="true"><path d="M7 3h6l-1 5 3 3H5l3-3zM10 11v6" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linejoin="round" stroke-linecap="round"/></svg>',
    dl: '<svg viewBox="0 0 20 20" aria-hidden="true"><path d="M10 3v9.5M6 9l4 4 4-4M4 16.5h12" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"/></svg>',
    star: '<svg viewBox="0 0 20 20" aria-hidden="true"><path d="M10 2.5l2.3 4.7 5.2.8-3.8 3.6.9 5.1L10 14.3l-4.6 2.4.9-5.1L2.5 8l5.2-.8z"/></svg>',
    prev: '<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M10 3.5L5.5 8l4.5 4.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>',
    next: '<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M6 3.5L10.5 8 6 12.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>',
    arrow: Kit.ICON.arrow16
  };
  const WEEK = ['일', '월', '화', '수', '목', '금', '토'];
  const parseDate = s => { const [y, m, d] = s.split('-').map(Number); return new Date(y, m - 1, d); };
  const dayLabel = s => formatDate(s) + '(' + WEEK[parseDate(s).getDay()] + ')';
  const mark = (html, q) => q ? html.split(esc(q)).join('<mark>' + esc(q) + '</mark>') : html;
  const stars = n => '<span class="stars" role="img" aria-label="만족도 5점 만점에 ' + n + '점">' + [1, 2, 3, 4, 5].map(i => '<i class="' + (i <= n ? 'is_on' : '') + '">' + IC.star + '</i>').join('') + '</span>';
  const teacherOf = cid => MOCK.instructors.find(t => t.id === MOCK.courseTeacher[cid]);

  /* ---------- 쪽 번호 (둥근 숫자 + 이전/다음) ---------- */
  function pagerHTML(cur, total) {
    if (total <= 1) return '';
    const from = Math.max(1, Math.min(cur - 2, total - 4)), to = Math.min(total, from + 4);
    let h = '<button class="pg_ar" type="button" data-pg="' + (cur - 1) + '"' + (cur === 1 ? ' disabled' : '') + '>' + IC.prev + '<span>이전</span></button><span class="pg_nums">';
    for (let i = from; i <= to; i++) h += '<button type="button" data-pg="' + i + '"' + (i === cur ? ' aria-current="page"' : '') + ' aria-label="' + i + '쪽">' + i + '</button>';
    return h + '</span><button class="pg_ar" type="button" data-pg="' + (cur + 1) + '"' + (cur === total ? ' disabled' : '') + '><span>다음</span>' + IC.next + '</button>';
  }

  /* ---------- 목록 + 쪽 번호 + 건수 ----------
     UI.initList({ list, items, per, render(item, i, 순번), empty, count, pager, cols, skel, focus, onDraw })
     → { set(새 목록), go(쪽) }   ?state=loading|empty|error 로 상태 확인 */
  function initList(cfg) {
    const { list, per = 10, render, empty = '등록된 글이 없습니다.', count, pager, cols = 6 } = cfg;
    if (!list) return null;
    const isRow = list.tagName === 'TBODY';
    const wrapMsg = html => isRow ? '<tr><td colspan="' + cols + '">' + html + '</td></tr>' : '<li class="st_li">' + html + '</li>';
    let items = cfg.items || [], page = 1, ready = false;
    const pages = () => Math.max(1, Math.ceil(items.length / per));
    function draw(focus) {
      const total = pages();
      page = Math.min(Math.max(1, page), total);
      const start = (page - 1) * per;
      list.innerHTML = items.length
        ? items.slice(start, start + per).map((it, i) => render(it, start + i, items.length - start - i)).join('')
        : wrapMsg('<div class="empty_st"><p>' + empty + '</p></div>');
      if (count) count.innerHTML = '<b>' + items.length + '</b>건';
      if (pager) pager.innerHTML = pagerHTML(page, total);
      if (cfg.onDraw) cfg.onDraw(list);
      if (focus && cfg.focus) { cfg.focus.setAttribute('tabindex', '-1'); cfg.focus.focus(); }
    }
    if (pager) pager.addEventListener('click', e => {
      const b = e.target.closest('[data-pg]');
      if (!b || b.disabled) return;
      page = Number(b.dataset.pg); draw(true);
    });
    list.addEventListener('click', e => { if (e.target.closest('[data-retry]')) start(); });
    function start() {
      list.setAttribute('aria-busy', 'true');
      list.innerHTML = cfg.skel || (isRow ? ('<tr aria-hidden="true"><td colspan="' + cols + '"><div class="skel skel_line"></div></td></tr>').repeat(5)
        : '<li class="st_li" aria-hidden="true"><div class="skel skel_ntc"></div></li>'.repeat(4));
      if (Kit.forcedState === 'loading') return;
      App.fakeFetch(items, 300).then(() => {
        list.setAttribute('aria-busy', 'false');
        ready = true;
        if (Kit.forcedState === 'error' || Kit.forcedState === 'empty') {
          list.innerHTML = wrapMsg(stateMessage(Kit.forcedState === 'error', empty));
          if (count) count.innerHTML = '<b>0</b>건';
          if (pager) pager.innerHTML = '';
          return;
        }
        draw(false);
      });
    }
    start();
    return {
      set(next) { items = next; page = 1; if (ready && Kit.forcedState !== 'error' && Kit.forcedState !== 'empty') draw(false); },
      go(n) { page = n; draw(true); }
    };
  }

  /* 검색 폼: <form data-srch> select[name=f] input[name=q] → fn(필드, 검색어) */
  function bindSearch(form, fn) {
    if (!form) return;
    form.addEventListener('submit', e => {
      e.preventDefault();
      const f = form.querySelector('[name="f"]'), q = form.querySelector('[name="q"]');
      fn(f ? f.value : 'title', q.value.trim());
    });
  }

  /* 분류 칩: <div class="chips" data-chips> <button class="chip" data-v="값" aria-pressed> → fn(값) */
  function bindChips(box, fn) {
    if (!box) return;
    box.addEventListener('click', e => {
      const b = e.target.closest('.chip');
      if (!b) return;
      box.querySelectorAll('.chip').forEach(c => c.setAttribute('aria-pressed', String(c === b)));
      fn(b.dataset.v);
    });
  }

  /* ---------- 게시판 줄 (카드가 아니라 줄 목록) ---------- */
  function noticeItem(n, i, no, q) {
    return '<li class="brow' + (n.pin ? ' is_pin' : '') + '"><a href="' + url('noticeDetail', { id: n.id }) + '">' +
      '<span class="brow_no txt_num">' + (n.pin ? IC.pin + '<span class="blind">고정 공지</span>' : no) + '</span>' +
      '<span class="tag">' + esc(n.tag) + '</span>' +
      '<span class="brow_tit">' + mark(esc(n.title), q) + (n.files.length ? '<span class="brow_ic">' + IC.clip + '<span class="blind">첨부 ' + n.files.length + '개</span></span>' : '') + (n.isNew ? '<span class="tag tag_new">NEW</span>' : '') + '</span>' +
      '<span class="brow_meta"><time datetime="' + n.date + '">' + formatDate(n.date) + '</time><span>조회 ' + n.views.toLocaleString() + '</span></span>' +
      '</a></li>';
  }
  const QNA_ST = { wait: ['bdg_wait', '답변 대기'], done: ['bdg_ok', '답변 완료'] };
  function qnaItem(q, i, no, kw) {
    const st = QNA_ST[q.status];
    const title = mark(esc(q.title), kw);
    return '<li class="brow"><a href="' + url('qnaDetail', { id: q.id }) + '"' + (q.lock ? ' data-lock' : '') + '>' +
      '<span class="brow_no txt_num">' + no + '</span>' +
      '<span class="bdg ' + st[0] + '">' + st[1] + '</span>' +
      '<span class="brow_tit">' + (q.lock ? '<span class="brow_ic">' + IC.lock + '</span>비밀글입니다<span class="blind"> (작성자만 볼 수 있음)</span>' : '<span class="brow_cat">[' + esc(q.cat) + ']</span> ' + title) + '</span>' +
      '<span class="brow_meta"><span>' + esc(q.writer) + '</span><time datetime="' + q.date + '">' + formatDate(q.date) + '</time></span>' +
      '</a></li>';
  }

  /* ---------- 후기 카드 (목록) ---------- */
  function reviewItem(r) {
    const c = courseById(r.course);
    return '<li><article class="rvc">' + stars(r.star) +
      '<p class="rvc_quote">' + esc(r.quote) + '</p>' +
      '<p class="rvc_who"><span class="rv_ava" aria-hidden="true">' + esc(r.name.charAt(0)) + '</span><span><b>' + esc(r.name) + ' 님</b><br><span class="rv_meta">' + esc(r.meta) + '</span></span></p>' +
      '<p class="rvc_foot"><span class="tag tag_line">' + esc(c ? c.title.split(' — ')[0] : '') + '</span>' +
      '<a class="rvc_more" href="' + url('reviewDetail', { id: r.id }) + '">전체 읽기<span class="blind">: ' + esc(r.name) + ' 님 후기</span>' + IC.arrow + '</a></p>' +
      '</article></li>';
  }

  /* ---------- 내 강의실 카드 ---------- */
  const MY_ST = { study: ['bdg_ok', '수강 중'], pick: ['bdg_info', '선정 · 개강 대기'], wait: ['bdg_wait', '대기'], done: ['bdg_done', '수료'], fail: ['bdg_off', '미수료'], cancel: ['bdg_off', '신청 취소'] };
  function myCourseCard(m) {
    const c = courseById(m.cid), st = MY_ST[m.status];
    const pct = Math.round(m.attend / m.total * 100);
    const files = MOCK.myFiles[m.cid];
    let act = '';
    if (m.status === 'study') act = (files ? '<button class="btn btn_sm btn_line" type="button" aria-expanded="false" aria-controls="mf-' + m.no + '" data-files>강의 자료 ' + files.length + '</button>' : '');
    if (m.status === 'pick' || m.status === 'wait') act = '<button class="btn btn_sm btn_dngl" type="button" data-cancel="' + m.no + '">신청 취소</button>';
    if (m.status === 'done') act = (files ? '<button class="btn btn_sm btn_line" type="button" aria-expanded="false" aria-controls="mf-' + m.no + '" data-files>강의 자료 ' + files.length + '</button>' : '') + '<a class="btn btn_sm btn_pri" href="' + url('certList') + '#cert-' + m.no + '">수료증 보기</a>';
    return '<li><article class="mcc is_' + m.status + '">' +
      '<div class="mcc_img"><img src="' + imgPath(c.img) + '" alt="" loading="lazy" width="240" height="160"></div>' +
      '<div class="mcc_body">' +
        '<p class="mcc_top"><span class="bdg ' + st[0] + '">' + st[1] + (m.waitNo ? ' ' + m.waitNo + '번' : '') + '</span><span class="mcc_no txt_num">신청번호 ' + m.no + '</span></p>' +
        '<h3 class="mcc_tit"><a href="' + url('courseDetail', { id: c.id }) + '">' + esc(c.title) + '</a></h3>' +
        '<p class="mcc_info">' + c.period + ' (' + c.days + ') · ' + c.time + ' · ' + esc(c.place) + '</p>' +
        (m.status === 'cancel' ? '' :
          '<div class="mcc_prog"><p><span>출석</span><b class="txt_num">' + m.attend + ' / ' + m.total + '회</b>' + (m.next ? '<span class="mcc_next">다음 수업 ' + dayLabel(m.next) + '</span>' : '') + '</p>' +
          '<div class="mcc_bar" role="progressbar" aria-label="출석률" aria-valuenow="' + pct + '" aria-valuemin="0" aria-valuemax="100"><span style="width:' + pct + '%"></span></div></div>') +
        (act ? '<div class="mcc_act">' + act + '</div>' : '') +
        (files ? '<div class="files mcc_files" id="mf-' + m.no + '" hidden>' + files.map(fileBtn).join('') + '</div>' : '') +
      '</div></article></li>';
  }

  /* 첨부 한 줄: 내려받기 아이콘 + 파일명 + 크기 */
  const fileBtn = f => '<button class="file" type="button" data-dl="' + esc(f[0]) + '"><span class="file_ic">' + IC.dl + '</span><span class="file_name">' + esc(f[0]) + '</span><span class="file_size"><span class="blind">크기 </span>' + f[1] + '</span><span class="blind"> 내려받기</span></button>';

  /* ---------- 폼 검사 ----------
     필수: [required] · 형식: data-check="email|phone|pw|id|same:#id" · 오류 칸: 같은 .frm_row 안 .frm_err
     UI.checkForm(form) → 첫 오류 칸에 포커스, 통과하면 true */
  const RULE = {
    email: v => /^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(v) || '이메일 형식이 아닙니다. (예: name@example.com)',
    phone: v => /^01[016789]-?\d{3,4}-?\d{4}$/.test(v) || '휴대전화 번호를 확인해 주세요. (예: 010-1234-5678)',
    pw: v => (v.length >= 9 && /[a-zA-Z]/.test(v) && /\d/.test(v) && /[^a-zA-Z0-9]/.test(v)) || '영문 · 숫자 · 특수문자를 섞어 9자 이상 입력해 주세요.',
    id: v => /^[a-z][a-z0-9_]{4,15}$/.test(v) || '영문 소문자로 시작하는 5–16자 (영문 소문자 · 숫자 · _)로 입력해 주세요.'
  };
  const josa = w => { const c = w.charCodeAt(w.length - 1); return c >= 0xac00 && c <= 0xd7a3 && (c - 0xac00) % 28 ? '을' : '를'; };
  function fieldError(el) {
    if (el.type === 'radio') {
      const any = [...document.getElementsByName(el.name)].some(r => r.checked);
      return el.required && !any ? (el.dataset.name || '항목') + josa(el.dataset.name || '항목') + ' 골라 주세요.' : '';
    }
    const v = el.type === 'checkbox' ? el.checked : el.value.trim();
    const name = el.dataset.name || (el.labels && el.labels[0] ? el.labels[0].textContent.replace('*', '').replace('필수', '').trim() : '이 항목');
    if (el.required && !v) return el.type === 'checkbox' ? name + '에 동의해 주세요.' : name + josa(name) + (el.tagName === 'SELECT' ? ' 골라 주세요.' : ' 입력해 주세요.');
    if (!v || !el.dataset.check) return '';
    const [rule, arg] = el.dataset.check.split(':');
    if (rule === 'same') return v === document.querySelector(arg).value.trim() ? '' : '비밀번호가 서로 다릅니다.';
    const r = RULE[rule] ? RULE[rule](v) : true;
    return r === true ? '' : r;
  }
  function setError(el, msg) {
    const row = el.closest('.frm_row, .agree_row, .agree_all');
    const box = row && row.querySelector('.frm_err');
    if (row) row.classList.toggle('is_err', !!msg);
    const targets = el.type === 'radio' ? [...document.getElementsByName(el.name)] : [el];
    targets.forEach(t => t.setAttribute('aria-invalid', msg ? 'true' : 'false'));
    if (box) {
      if (!box.id) box.id = 'err-' + (el.id || el.name || Math.random().toString(36).slice(2));
      box.textContent = msg;
      targets.forEach(t => {
        const ids = (t.getAttribute('aria-describedby') || '').split(' ').filter(x => x && x !== box.id);
        if (msg) ids.push(box.id);
        if (ids.length) t.setAttribute('aria-describedby', ids.join(' ')); else t.removeAttribute('aria-describedby');
      });
    }
  }
  function checkForm(form) {
    let first = null;
    const seen = new Set();
    form.querySelectorAll('[required], [data-check]').forEach(el => {
      if (el.closest('[hidden]') || el.disabled) return;
      if (el.type === 'radio') { if (seen.has(el.name)) return; seen.add(el.name); }
      const msg = fieldError(el);
      setError(el, msg);
      if (msg && !first) first = el;
    });
    if (first) { first.focus(); App.toast('입력하지 않았거나 잘못된 항목이 있어요'); }
    return !first;
  }
  function liveCheck(form) {
    const re = e => {
      const el = e.target;
      if (el.matches && el.matches('[required], [data-check]') && el.getAttribute('aria-invalid') !== null) setError(el, fieldError(el));
    };
    form.addEventListener('focusout', re);
    form.addEventListener('change', re);
  }

  /* 약관 동의: [data-agree-all] 전체 ↔ [data-agree] 개별, 내용 보기 [data-agree-view] */
  function initAgree(root) {
    if (!root) return;
    const all = root.querySelector('[data-agree-all]'), items = [...root.querySelectorAll('[data-agree]')];
    const sync = () => { all.checked = items.every(i => i.checked); };
    all.addEventListener('change', () => { const v = all.checked; items.forEach(i => { i.checked = v; i.dispatchEvent(new Event('change', { bubbles: true })); }); });
    items.forEach(i => i.addEventListener('change', sync));
    root.addEventListener('click', e => {
      const b = e.target.closest('[data-agree-view]');
      if (!b) return;
      const open = b.getAttribute('aria-expanded') !== 'true';
      b.setAttribute('aria-expanded', String(open));
      b.textContent = open ? '내용 닫기' : '내용 보기';
      Kit.slidePanel(document.getElementById(b.getAttribute('aria-controls')), open);
    });
  }

  /* 확인 창: UI.confirm('문장', '확인 버튼 글자', 위험?) → Promise<boolean>. 창: include/confirm.jsp */
  function confirmBox(msg, okText, danger) {
    const box = document.getElementById('cfm');
    if (!box) return Promise.resolve(window.confirm(msg));
    box.querySelector('[data-cfm-msg]').textContent = msg;
    const ok = box.querySelector('[data-cfm-ok]');
    ok.textContent = okText || '확인';
    ok.classList.toggle('btn_dng', !!danger);
    ok.classList.toggle('btn_pri', !danger);
    App.openModal('cfm');
    return new Promise(res => {
      const done = v => { box.removeEventListener('click', on); App.closeModal(box); res(v); };
      const on = e => {
        if (e.target.closest('[data-cfm-ok]')) done(true);
        else if (e.target.closest('[data-cfm-no]') || e.target === box) done(false);
      };
      box.addEventListener('click', on);
    });
  }

  /* 단계 표시 .stp: UI.goStep(감싼 요소, 번호) — [data-step="n"] 패널을 보이고 단계 목록 표시를 바꾼다 */
  function goStep(root, n) {
    root.querySelectorAll('[data-step]').forEach(p => { p.hidden = Number(p.dataset.step) !== n; });
    root.querySelectorAll('.stp li').forEach((li, i) => {
      li.classList.toggle('is_done', i + 1 < n);
      if (i + 1 === n) li.setAttribute('aria-current', 'step'); else li.removeAttribute('aria-current');
    });
    const h = root.querySelector('[data-step="' + n + '"] [tabindex="-1"]');
    if (h) h.focus();
  }

  /* ---------- 자동 실행: 모든 서브 화면 ---------- */
  document.addEventListener('DOMContentLoaded', () => {
    if (!document.querySelector('.sub')) return;
    // 현재 메뉴 1단계 표시
    const cur = document.querySelector('.gnb a[aria-current="page"]');
    if (cur) { const item = cur.closest('.gnb_item'); if (item) item.classList.add('is_cur'); }
    // 넘치는 표: 키보드로 옆으로 밀기
    const wraps = () => document.querySelectorAll('.tbl_wrap').forEach(w => {
      if (w.scrollWidth > w.clientWidth + 1) {
        w.tabIndex = 0; w.setAttribute('role', 'region');
        const cap = w.querySelector('caption');
        w.setAttribute('aria-label', (cap ? cap.textContent.split(':')[0] : '표') + ' (옆으로 밀어 보기)');
      } else if (w.getAttribute('role') === 'region') { w.removeAttribute('tabindex'); w.removeAttribute('role'); w.removeAttribute('aria-label'); }
    });
    wraps(); addEventListener('resize', wraps);
    document.addEventListener('click', e => {
      const b = e.target.closest('[data-sub]');
      if (b && b.dataset.sub === 'print') window.print();
      if (b && b.dataset.sub === 'copy') {
        const done = () => App.toast('이 화면 주소를 복사했어요');
        if (navigator.clipboard) navigator.clipboard.writeText(location.href).then(done, () => App.toast('주소 복사가 되지 않았어요. 주소창에서 직접 복사해 주세요'));
        else done();
      }
      const eye = e.target.closest('.pw_eye');
      if (eye) {
        const input = eye.parentElement.querySelector('input'), show = input.type === 'password';
        input.type = show ? 'text' : 'password';
        eye.setAttribute('aria-pressed', String(show));
      }
      const dl = e.target.closest('[data-dl]');
      if (dl) App.toast('"' + dl.dataset.dl + '" 내려받기는 실제 사이트에서 동작해요');
      const fb = e.target.closest('[data-files]');
      if (fb) {
        const box = document.getElementById(fb.getAttribute('aria-controls')), open = box.hidden;
        box.hidden = !open; fb.setAttribute('aria-expanded', String(open));
      }
    });
  });

  window.UI = {
    KEY_SAVED, KEY_APPLIED, LEVEL_LABEL, HEART, courseById, applications, appliedTo,
    initHeroSlider, fillSlider, showSkeleton, bindSliderControls,
    today, dday, seatInfo, applyButton, courseCard, COURSE_SKELETON,
    noticeRow, faqItem, initAccordion, reviewCard, initCalendar,
    url, courseState, courseArticle, teacherOf, IC, WEEK, parseDate, dayLabel, mark, stars,
    pagerHTML, initList, bindSearch, bindChips, noticeItem, qnaItem, QNA_ST, reviewItem, MY_ST, myCourseCard, fileBtn,
    checkForm, liveCheck, setError, initAgree, confirm: confirmBox, goStep
  };
})();

/* ==========================================================
   js/sian_5/ui.js — 시안 5(한결시민지원원) 재사용 화면 조각 (window.UI)
   메인 말고 다른 페이지(시설 목록, 장비 목록, 공지, 일정 등)에서도 그대로 불러 쓴다.
   스타일은 css/sian_5/components.css 의 같은 이름 블록.

   UI.initHeroSlider(.hero 요소)   메인 비주얼: 페이드 · 자동 넘김 · 진행 막대 · 정지 버튼 (KWCAG)
   UI.facilityCard(시설)           사진 + 상태 + 수용/요금 카드 .res
   UI.equipmentCard(장비)          사진 + 잔여 수량 카드 .res_eq
   UI.newsCard(기사)               사진 + 언론사 · 날짜 카드 .news
   UI.postCard(글)                 게시판 카드 .post
   UI.LISTS                        카드 슬라이드 설정 → Kit.initSliders(UI.LISTS)
   UI.initCalendar(.cal 요소) 월 달력 + 이달 일정 목록
   ── 서브 페이지 ──
   UI.url('화면 파일 이름', {쿼리}) /jsp/sian_5/메뉴/하위메뉴/화면.jsp?… (ROUTES 표)
   UI.facilityRes / equipmentRes   카드 .res (목록 그리드용, 슬라이드는 facilityCard / equipmentCard)
   UI.initList({ list, items, per, render, count, pager })  목록 + 쪽 번호 + 건수 + 불러오기 상태
   UI.bindSearch(form, fn)          게시판 검색 (select[name=f] · input[name=q])
   UI.noticeRow · qnaRow            게시판 표 한 줄 <tr>
   UI.pressItem · videoCard · albumCard · bookCard   목록 카드
   UI.faqItem + UI.initAcc(목록)    FAQ 아코디언
   UI.initLightbox()                사진 묶음 · 영상 큰 보기 (include/lightbox.jsp)
   UI.myFacRow · myEqRow            마이페이지 예약 내역 한 줄
   UI.initSlotPicker(root, 시설, fn) 날짜 띠 + 시간 칸
   UI.checkForm(form) · liveCheck   폼 검사 (required · data-check)
   UI.initAgree(root)               약관 전체 동의
   UI.confirm('문장', '버튼', 위험?) 확인 창 (include/confirm.jsp) → Promise. 위험=true면 빨간 확인 버튼
   ========================================================== */
(function () {
  'use strict';
  const { imgPath, reduced, pad, esc, formatDate, ICON } = Kit;
  const ARROW = ICON.arrow;

  /* 메인 비주얼 슬라이드 */
  function initHeroSlider(hero) {
    if (!hero || !window.Swiper) return;
    const DELAY = 5600;
    const bar = hero.querySelector('.hero_bar span');
    const toggle = hero.querySelector('[data-hero="toggle"]');
    let paused = reduced;

    const restartBar = () => {
      bar.classList.remove('is_run');
      void bar.offsetWidth;                       // 애니메이션 처음부터 다시
      if (!paused) bar.classList.add('is_run');
    };

    const swiper = new Swiper(hero.querySelector('.hero_sw'), {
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
    // 키보드 포커스가 들어오면 멈춤 (KWCAG)
    hero.addEventListener('focusin', () => { if (!paused && swiper.autoplay) { swiper.autoplay.pause(); hero.classList.add('is_pause'); } });
    hero.addEventListener('focusout', e => { if (!hero.contains(e.relatedTarget) && !paused && swiper.autoplay) { swiper.autoplay.resume(); hero.classList.remove('is_pause'); } });
    setPaused(paused);

    // ID 중복 방지: loop 복제 슬라이드 안 링크는 포커스 제외
    hero.querySelectorAll('.swiper-slide-duplicate a').forEach(a => a.setAttribute('tabindex', '-1'));
  }

  /* 카드 */
  const ST_CLASS = { available: 'ok', few: 'few', closed: 'end' };   // 상태값 → 클래스 st_ok · st_few · st_end
  const STATUS_LABEL = { available: '예약 가능', few: '마감 임박', closed: '예약 마감' };

  // 서브 화면 주소: UI.url('noticeDetail', { id: 3 }) → /jsp/sian_5/community/notice/noticeDetail.jsp?id=3
  // 화면 파일 이름 → 메뉴/하위메뉴 폴더. 화면을 옮기거나 더하면 이 표만 고친다.
  const ROUTES = {
    facilityList: 'reserve/facility',
    facilityDetail: 'reserve/facility',
    facilityForm: 'reserve/facility',
    equipmentList: 'reserve/equipment',
    equipmentDetail: 'reserve/equipment',
    guide: 'reserve/guide',
    noticeList: 'community/notice',
    noticeDetail: 'community/notice',
    pressList: 'community/press',
    qnaList: 'community/qna',
    qnaDetail: 'community/qna',
    qnaForm: 'community/qna',
    faqList: 'community/faq',
    videoList: 'archive/video',
    galleryList: 'archive/gallery',
    bookList: 'archive/book',
    myFacilityList: 'mypage/facility',
    myEquipmentList: 'mypage/equipment',
    myInfoForm: 'mypage/info',
    about: 'about/intro',
    location: 'about/location',
    login: 'member/login',
    joinForm: 'member/join',
    find: 'member/find',
    searchList: 'help/search',
    sitemap: 'help/sitemap',
    policy: 'help/policy'
  };
  const url = (name, q) => Kit.ctx + '/jsp/sian_5/' + ROUTES[name] + '/' + name + '.jsp' + (q ? '?' + new URLSearchParams(q).toString() : '');

  function facilityRes(f) {
    return '<a class="res" href="' + url('facilityDetail', { id: f.id }) + '">' +
      '<div class="res_img"><img src="' + imgPath(f.img) + '" alt="" loading="lazy" width="800" height="600">' +
        '<span class="st st_' + ST_CLASS[f.status] + '">' + STATUS_LABEL[f.status] + '</span></div>' +
      '<div class="res_body">' +
        '<p class="res_meta">' + esc(f.category) + ' · ' + esc(f.location) + '</p>' +
        '<h3 class="res_name">' + esc(f.name) + '</h3>' +
        '<dl class="res_spec"><dt>수용</dt><dd>최대 ' + f.capacity + '명</dd><dt>요금</dt><dd>' + esc(f.fee) + '</dd></dl>' +
        '<p class="res_foot"><span>' + esc(f.statusText) + '</span>' +
          (f.status === 'closed' ? '' : '<span class="res_go">예약하기 ' + ARROW + '</span>') + '</p>' +
      '</div></a>';
  }
  const facilityCard = f => '<div class="swiper-slide">' + facilityRes(f) + '</div>';

  function equipmentRes(e) {
    const out = e.stock === 0;
    return '<a class="res res_eq' + (out ? ' is_out' : '') + '" href="' + url('equipmentDetail', { id: e.id }) + '">' +
      '<div class="res_img"><img src="' + imgPath(e.img) + '" alt="" loading="lazy" width="640" height="640">' +
        '<span class="st ' + (out ? 'st_end">모두 대여 중' : (e.stock <= 1 ? 'st_few">' + e.stock + '대 남음' : 'st_ok">대여 가능')) + '</span></div>' +
      '<div class="res_body">' +
        '<p class="res_meta">' + esc(e.category) + '</p>' +
        '<h3 class="res_name">' + esc(e.name) + '</h3>' +
        '<p class="res_model">' + esc(e.model) + '</p>' +
        '<p class="res_foot"><span>' + esc(e.unit) + '</span>' +
          '<span class="stock">' + (out ? '잔여 0대' : '잔여 <strong>' + e.stock + '</strong> / ' + e.total + '대') + '</span></p>' +
      '</div></a>';
  }
  const equipmentCard = e => '<div class="swiper-slide">' + equipmentRes(e) + '</div>';

  function newsCard(n) {
    return '<div class="swiper-slide"><a class="news" href="' + url('pressList') + '">' +
      '<div class="news_img"><img src="' + imgPath(n.img) + '" alt="" loading="lazy" width="640" height="400"></div>' +
      '<p class="news_meta"><b>' + esc(n.press) + '</b> · <time datetime="' + n.date + '">' + formatDate(n.date) + '</time></p>' +
      '<h3 class="news_tit">' + esc(n.title) + '</h3>' +
      '</a></div>';
  }

  function postCard(p) {
    return '<li><a class="post" href="' + url(p.files ? 'noticeDetail' : 'noticeList', p.files ? { id: p.id } : null) + '">' +
      '<p class="post_top"><span class="tag">' + esc(p.tag) + '</span>' + (p.isNew ? '<span class="tag tag_new">NEW</span>' : '') + '</p>' +
      '<h3 class="post_tit">' + esc(p.title) + '</h3>' +
      '<p class="post_date"><time datetime="' + p.date + '">' + formatDate(p.date) + '</time>' + ARROW + '</p>' +
      '</a></li>';
  }

  // 화면 너비별 한 번에 보이는 카드 수 — home.css의 --per-view와 맞춘다
  const LISTS = {
    facilities: { render: facilityCard,  empty: '지금 예약할 수 있는 시설이 없습니다.', view: { 0: 1, 601: 2, 769: 3, 1025: 4 } },
    equipment:  { render: equipmentCard, empty: '대여 가능한 장비가 없습니다.',        view: { 0: 2, 769: 3, 1025: 4 } },
    news:       { render: newsCard,      empty: '등록된 언론보도가 없습니다.',        view: { 0: 1, 601: 2, 769: 3, 1025: 4 } }
  };

  /* 월 달력 */
  function initCalendar(cal) {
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
          const cls = [d === 0 ? 'is_sun' : '', d === 6 ? 'is_sat' : '', day.getMonth() !== m ? 'is_other' : '', +day === +today ? 'is_today' : ''].filter(Boolean).join(' ');
          const dayEvents = events.filter(e => day >= e.s && day <= e.e).slice(0, 2);
          const evHtml = dayEvents.map(e => {
            const isStart = +day === +e.s, isEnd = +day === +e.e;
            const showText = isStart || d === 0;
            return '<span class="ce ce_' + e.type + (isStart ? ' is_start' : '') + (isEnd ? ' is_end' : '') + '" title="' + esc(e.title) + '">' +
              (showText ? esc(e.title) : '&nbsp;') + '</span>';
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

  /* ##########################################################
     서브 페이지 조각 (jsp/sian_5/메뉴 폴더/*)
     ########################################################## */
  const IC = {
    file: '<svg viewBox="0 0 20 20" aria-hidden="true"><path d="M11.5 2.5H6a1.5 1.5 0 00-1.5 1.5v12A1.5 1.5 0 006 17.5h8a1.5 1.5 0 001.5-1.5V6.5z" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linejoin="round"/><path d="M11.5 2.5v4h4" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linejoin="round"/></svg>',
    clip: '<svg viewBox="0 0 20 20" aria-hidden="true"><path d="M14.5 9.5l-5.2 5.2a3.2 3.2 0 01-4.5-4.5l6-6a2.1 2.1 0 013 3l-6 6a1 1 0 01-1.5-1.5l5.2-5.2" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round"/></svg>',
    lock: '<svg viewBox="0 0 20 20" aria-hidden="true" width="15" height="15"><rect x="4.5" y="9" width="11" height="8" rx="1.5" fill="none" stroke="currentColor" stroke-width="1.6"/><path d="M7 9V6.5a3 3 0 016 0V9" fill="none" stroke="currentColor" stroke-width="1.6"/></svg>',
    photo: '<svg viewBox="0 0 20 20" aria-hidden="true"><rect x="2.5" y="4.5" width="15" height="11" rx="2" fill="none" stroke="currentColor" stroke-width="1.6"/><circle cx="7.5" cy="9" r="1.5" fill="currentColor"/><path d="M4 14l4-3.5 3 2.5 2.5-2 3 3" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linejoin="round"/></svg>',
    dl: '<svg viewBox="0 0 20 20" aria-hidden="true"><path d="M10 3v9.5M6 9l4 4 4-4M4 16.5h12" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"/></svg>',
    prev: '<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M10 3.5L5.5 8l4.5 4.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>',
    next: '<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M6 3.5L10.5 8 6 12.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>',
    first: '<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M8.5 3.5L4 8l4.5 4.5M12.5 3.5L8 8l4.5 4.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>',
    last: '<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3.5 3.5L8 8l-4.5 4.5M7.5 3.5L12 8l-4.5 4.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>',
    chev: '<svg viewBox="0 0 20 20" aria-hidden="true"><path d="M5 7.5l5 5 5-5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>'
  };
  const WEEK = ['일', '월', '화', '수', '목', '금', '토'];
  const parseDate = s => { const [y, m, d] = s.split('-').map(Number); return new Date(y, m - 1, d); };
  const isoDate = d => d.getFullYear() + '-' + pad(d.getMonth() + 1) + '-' + pad(d.getDate());
  const dayLabel = s => { const d = parseDate(s); return formatDate(s) + '(' + WEEK[d.getDay()] + ')'; };
  const won = n => n.toLocaleString('ko-KR') + '원';
  // 검색어 강조 (이미 esc 한 문자열에)
  const mark = (html, q) => q ? html.split(esc(q)).join('<mark>' + esc(q) + '</mark>') : html;

  /* ---------- 페이지 번호 ---------- */
  function pagerHTML(cur, total) {
    if (total <= 1) return '';
    const from = Math.max(1, Math.min(cur - 2, total - 4)), to = Math.min(total, from + 4);
    let h = '<button class="pg_ar" type="button" data-pg="1"' + (cur === 1 ? ' disabled' : '') + ' aria-label="첫 페이지">' + IC.first + '</button>' +
      '<button class="pg_ar" type="button" data-pg="' + (cur - 1) + '"' + (cur === 1 ? ' disabled' : '') + ' aria-label="이전 페이지">' + IC.prev + '</button>';
    for (let i = from; i <= to; i++) h += '<button type="button" data-pg="' + i + '"' + (i === cur ? ' aria-current="page"' : '') + ' aria-label="' + i + '페이지">' + i + '</button>';
    return h + '<button class="pg_ar" type="button" data-pg="' + (cur + 1) + '"' + (cur === total ? ' disabled' : '') + ' aria-label="다음 페이지">' + IC.next + '</button>' +
      '<button class="pg_ar" type="button" data-pg="' + total + '"' + (cur === total ? ' disabled' : '') + ' aria-label="마지막 페이지">' + IC.last + '</button>';
  }

  /* ---------- 목록 + 페이지 + 건수 (게시판 · 카드 목록 공용) ----------
     UI.initList({ list, items, per, render(item, i, 순번), empty, count, pager, cols, skel })
     → { set(새 목록), go(쪽) }   ?state=loading|empty|error 확인 가능 */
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
      if (count) count.innerHTML = '전체 <b>' + items.length + '</b>건 · ' + page + ' / ' + total + '쪽';
      if (pager) pager.innerHTML = pagerHTML(page, total);
      if (cfg.onDraw) cfg.onDraw(list);
      if (focus && cfg.focus) { cfg.focus.setAttribute('tabindex', '-1'); cfg.focus.focus({ preventScroll: false }); }
    }
    if (pager) pager.addEventListener('click', e => {
      const b = e.target.closest('[data-pg]');
      if (!b || b.disabled) return;
      page = Number(b.dataset.pg); draw(true);
    });
    list.addEventListener('click', e => { if (e.target.closest('[data-retry]')) start(); });
    function start() {
      list.setAttribute('aria-busy', 'true');
      list.innerHTML = cfg.skel || (isRow ? ('<tr aria-hidden="true"><td colspan="' + cols + '"><div class="skel skel_line"></div></td></tr>').repeat(Math.min(per, 6))
        : '<li class="st_li" aria-hidden="true"><div class="skel skel_line"></div></li>'.repeat(3));
      if (Kit.forcedState === 'loading') return;
      App.fakeFetch(items, 300).then(() => {
        list.setAttribute('aria-busy', 'false');
        ready = true;
        if (Kit.forcedState === 'error' || Kit.forcedState === 'empty') {
          list.innerHTML = wrapMsg(Kit.stateMessage(Kit.forcedState === 'error', empty));
          if (count) count.innerHTML = '전체 <b>0</b>건';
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

  /* 게시판 검색 폼: <form class="srch" data-srch> select[name=f] input[name=q] → onSearch(필드, 검색어) */
  function bindSearch(form, onSearch) {
    if (!form) return;
    form.addEventListener('submit', e => {
      e.preventDefault();
      const f = form.querySelector('[name="f"]'), q = form.querySelector('[name="q"]');
      onSearch(f ? f.value : 'title', q.value.trim());
    });
  }

  /* ---------- 게시판 한 줄 ---------- */
  function noticeRow(n, i, no) {
    return '<tr' + (n.pin ? ' class="is_pin"' : '') + '>' +
      '<td class="c_no' + (n.pin ? ' is_keep' : '') + '">' + (n.pin ? '<span class="tag">공지</span>' : no) + '</td>' +
      '<td class="c_cat hide_mo">' + esc(n.tag) + '</td>' +
      '<td class="brd_tit"><a href="' + url('noticeDetail', { id: n.id }) + '">' + mark(esc(n.title), n.q) + '</a>' +
        (n.isNew ? '<span class="brd_new" aria-label="새 글">N</span>' : '') + '</td>' +
      '<td class="c_file">' + (n.files && n.files.length ? '<span class="brd_ic">' + IC.clip + '<span class="blind">첨부 ' + n.files.length + '개</span></span>' : '') + '</td>' +
      '<td class="c_date txt_num" data-lbl="등록일"><time datetime="' + n.date + '">' + formatDate(n.date) + '</time></td>' +
      '<td class="c_view txt_num" data-lbl="조회">' + n.views.toLocaleString('ko-KR') + '</td></tr>';
  }
  const QNA_ST = { wait: ['b_wait', '답변 대기'], done: ['b_ok', '답변 완료'] };
  function qnaRow(q, i, no) {
    const st = QNA_ST[q.status];
    return '<tr>' +
      '<td class="c_no">' + no + '</td>' +
      '<td class="c_cat hide_mo">' + esc(q.cat) + '</td>' +
      '<td class="brd_tit"><a href="' + url('qnaDetail', { id: q.id }) + '"' + (q.secret ? ' data-secret' : '') + '>' + mark(esc(q.title), q.q) + '</a>' +
        (q.secret ? '<span class="brd_lock">' + IC.lock + '<span class="blind">비밀글</span></span>' : '') + '</td>' +
      '<td class="c_who" data-lbl="작성자">' + esc(q.author) + '</td>' +
      '<td class="c_date txt_num" data-lbl="등록일"><time datetime="' + q.date + '">' + formatDate(q.date) + '</time></td>' +
      '<td class="c_st"><span class="badge ' + st[0] + '">' + st[1] + '</span></td></tr>';
  }
  function pressItem(n) {
    return '<li><a class="press" href="' + (n.url || '#') + '" data-soon>' +
      '<div class="press_img"><img src="' + imgPath(n.img) + '" alt="" loading="lazy" width="440" height="275"></div>' +
      '<div class="press_body"><p class="press_meta"><b>' + esc(n.press) + '</b> · <time datetime="' + n.date + '">' + formatDate(n.date) + '</time></p>' +
      '<h2 class="press_tit">' + mark(esc(n.title), n.q) + '</h2>' +
      '<span class="press_go">기사 원문 보기 (새 창) ' + Kit.ICON.arrow16 + '</span></div></a></li>';
  }

  /* ---------- FAQ 아코디언 ---------- */
  function faqItem(f, i) {
    const id = 'faq-' + i;
    return '<li class="acc_item"><h3><button class="acc_btn" type="button" aria-expanded="false" aria-controls="' + id + '">' +
      '<span>' + mark(esc(f.q), f.hl) + '</span><small>' + esc(f.cat) + '</small>' + IC.chev + '</button></h3>' +
      '<div class="acc_pnl" id="' + id + '" inert><div class="acc_in"><p>' + mark(esc(f.a), f.hl) + '</p></div></div></li>';
  }
  function initAcc(root) {
    if (!root || root.dataset.accOn) return;
    root.dataset.accOn = '1';
    root.addEventListener('click', e => {
      const b = e.target.closest('.acc_btn');
      if (!b) return;
      const open = b.getAttribute('aria-expanded') !== 'true';
      b.setAttribute('aria-expanded', String(open));
      Kit.slidePanel(document.getElementById(b.getAttribute('aria-controls')), open);
    });
  }

  /* ---------- 아카이브 카드 ---------- */
  function videoCard(v, i) {
    return '<li><button class="vid" type="button" data-vid="' + v.id + '">' +
      '<span class="vid_img"><img src="' + imgPath(v.img) + '" alt="" loading="lazy" width="640" height="360"><span class="vid_time txt_num"><span class="blind">재생 시간 </span>' + v.time + '</span></span>' +
      '<span class="vid_meta"><b>' + esc(v.cat) + '</b> · <time datetime="' + v.date + '">' + formatDate(v.date) + '</time> · 조회 ' + v.views.toLocaleString('ko-KR') + '</span>' +
      '<span class="vid_tit">' + esc(v.title) + '</span></button></li>';
  }
  function albumCard(a) {
    return '<li><button class="gal" type="button" data-album="' + a.id + '">' +
      '<span class="gal_img"><img src="' + imgPath(a.photos[0]) + '" alt="" loading="lazy" width="640" height="480"><span class="gal_cnt">' + IC.photo + a.photos.length + '<span class="blind">장</span></span></span>' +
      '<span class="gal_tit">' + esc(a.title) + '</span><span class="gal_date"><time datetime="' + a.date + '">' + formatDate(a.date) + '</time></span></button></li>';
  }
  function bookCard(b) {
    return '<li><article class="book">' +
      '<div class="book_cov cov_' + b.tone + '" aria-hidden="true"><small>한결시민지원원</small><span>' + esc(b.title) + '</span><small>' + b.year + '</small></div>' +
      '<div class="book_body"><p class="tag tag_line">' + esc(b.cat) + '</p><h2 class="book_tit">' + esc(b.title) + '</h2>' +
        '<dl class="book_meta"><div><dt>발행</dt><dd>' + b.year + '년</dd></div><div><dt>쪽수</dt><dd>' + b.pages + '쪽</dd></div><div><dt>형식</dt><dd>' + b.fmt + ' · ' + b.size + '</dd></div></dl>' +
        '<p class="book_act"><button class="btn btn_sm btn_pri" type="button" data-dl="' + esc(b.title) + '">' + IC.dl + '내려받기</button>' +
        '<button class="btn btn_sm btn_line" type="button" data-soon>미리보기</button></p></div></article></li>';
  }

  /* ---------- 큰 보기 창 (사진 묶음 · 영상) — 창 마크업: jsp/sian_5/include/lightbox.jsp ---------- */
  function initLightbox() {
    const box = document.getElementById('lbox');
    if (!box) return null;
    const stage = box.querySelector('[data-lb-stage]'), tit = box.querySelector('[data-lb-tit]'), info = box.querySelector('[data-lb-info]');
    const prev = box.querySelector('[data-lb="prev"]'), next = box.querySelector('[data-lb="next"]');
    let photos = [], idx = 0, name = '';
    function show() {
      stage.querySelector('img').src = imgPath(photos[idx]);
      stage.querySelector('img').alt = name + ' 사진 ' + (idx + 1) + ' / ' + photos.length;
      info.textContent = (idx + 1) + ' / ' + photos.length;
      prev.hidden = next.hidden = photos.length < 2;
    }
    prev.addEventListener('click', () => { idx = (idx - 1 + photos.length) % photos.length; show(); });
    next.addEventListener('click', () => { idx = (idx + 1) % photos.length; show(); });
    box.addEventListener('keydown', e => {
      if (photos.length < 2 || box.dataset.mode !== 'photo') return;
      if (e.key === 'ArrowLeft') prev.click();
      if (e.key === 'ArrowRight') next.click();
    });
    return {
      photos(album) {
        box.dataset.mode = 'photo'; photos = album.photos; idx = 0; name = album.title;
        tit.textContent = album.title; stage.querySelector('[data-lb-play]').hidden = true; show();
        App.openModal('lbox');
      },
      video(v) {
        box.dataset.mode = 'video'; photos = [v.img]; idx = 0; name = v.title;
        tit.textContent = v.title; show(); prev.hidden = next.hidden = true;
        stage.querySelector('[data-lb-play]').hidden = false;
        info.textContent = v.cat + ' · ' + formatDate(v.date) + ' · ' + v.time;
        App.openModal('lbox');
      }
    };
  }

  /* ---------- 마이페이지 내역 한 줄 ---------- */
  const MY_ST = {
    wait: ['b_wait', '승인 대기'], ok: ['b_ok', '승인'], pay: ['b_pay', '결제 대기'], done: ['b_done', '이용 완료'], cancel: ['b_cancel', '취소'], use: ['b_use', '대여 중']
  };
  const EQ_ST = Object.assign({}, MY_ST, { ok: ['b_ok', '수령 대기'], done: ['b_done', '반납 완료'] });
  function myFacRow(r) {
    const st = MY_ST[r.status];
    const act = r.status === 'pay' ? '<button class="btn btn_sm btn_pri" type="button" data-soon>결제하기</button>' : '';
    const can = ['wait', 'ok', 'pay'].includes(r.status) ? '<button class="btn btn_sm btn_dngl" type="button" data-cancel="' + r.no + '">예약 취소</button>' : '';
    return '<tr data-row="' + r.no + '">' +
      '<td class="txt_num" data-lbl="예약번호">' + r.no + '</td>' +
      '<td class="ta_left"><a href="' + url('facilityDetail', { id: r.fid }) + '">' + esc(r.name) + '</a></td>' +
      '<td class="txt_num" data-lbl="이용일">' + dayLabel(r.date) + ' ' + r.time + '</td>' +
      '<td class="txt_num" data-lbl="인원">' + r.people + '명</td>' +
      '<td class="txt_num" data-lbl="요금">' + won(r.fee) + (r.note ? '<br><small class="txt_mute">' + esc(r.note) + '</small>' : '') + '</td>' +
      '<td><span class="badge ' + st[0] + '">' + st[1] + '</span></td>' +
      '<td class="c_act">' + (act + can || '<span class="txt_mute">-</span>') + '</td></tr>';
  }
  function myEqRow(r) {
    const st = EQ_ST[r.status];
    const can = ['wait', 'ok'].includes(r.status) ? '<button class="btn btn_sm btn_dngl" type="button" data-cancel="' + r.no + '">예약 취소</button>' : '';
    const ext = r.status === 'use' ? '<button class="btn btn_sm btn_pri" type="button" data-extend="' + r.no + '">하루 연장</button>' : '';
    return '<tr data-row="' + r.no + '">' +
      '<td class="txt_num" data-lbl="예약번호">' + r.no + '</td>' +
      '<td class="ta_left"><a href="' + url('equipmentDetail', { id: r.eid }) + '">' + esc(r.name) + '</a></td>' +
      '<td class="txt_num" data-lbl="대여 기간">' + dayLabel(r.from) + (r.from !== r.to ? ' – ' + dayLabel(r.to) : '') + '</td>' +
      '<td class="txt_num" data-lbl="수량">' + r.qty + '</td>' +
      '<td><span class="badge ' + st[0] + '">' + st[1] + '</span></td>' +
      '<td class="c_act">' + (ext + can || '<span class="txt_mute">-</span>') + '</td></tr>';
  }

  /* ---------- 마이페이지 공통: 회원 요약 · 상태 칩 + 표 ----------
     UI.myHead(내역, [[이름, 조건함수, 강조여부], …])
     UI.myTable(내역, 한줄함수, 열수, [[상태값, 칩 이름], …]) — 취소 · 연장 버튼 처리 포함 */
  function myHead(rows, stats) {
    const me = MOCK.me;
    const q = s => document.querySelector(s);
    if (!q('[data-me-name]')) return;
    q('[data-me-av]').textContent = me.name.slice(0, 1);
    q('[data-me-name]').innerHTML = esc(me.name) + ' 님<small>' + esc(me.type) + '</small>';
    q('[data-me-sub]').textContent = me.id + ' · 가입 ' + formatDate(me.since);
    q('[data-me-sum]').innerHTML = stats.map(s => '<div><dt>' + s[0] + '</dt><dd class="txt_num' + (s[2] && rows.filter(s[1]).length ? ' is_hot' : '') + '">' + rows.filter(s[1]).length + '</dd></div>').join('');
  }
  function myTable(rows, rowFn, cols, sts) {
    const chips = document.querySelector('[data-st-chips]');
    let st = '';
    chips.innerHTML = sts.map((s, i) => '<button class="chip" type="button" aria-pressed="' + (i === 0) + '" data-st="' + s[0] + '">' + s[1] +
      '<small class="txt_num">' + (s[0] ? rows.filter(r => r.status === s[0]).length : rows.length) + '</small></button>').join('');
    const body = document.querySelector('[data-list]');
    const list = initList({ list: body, per: 8, cols, pager: document.querySelector('[data-pager]'), render: rowFn, empty: '해당하는 내역이 없습니다.' });
    const redraw = () => {
      list.set(rows.filter(r => !st || r.status === st));
      chips.querySelectorAll('[data-st]').forEach(b => { const n = b.dataset.st ? rows.filter(r => r.status === b.dataset.st).length : rows.length; b.querySelector('small').textContent = n; });
    };
    chips.addEventListener('click', e => {
      const b = e.target.closest('[data-st]');
      if (!b) return;
      chips.querySelectorAll('[data-st]').forEach(x => x.setAttribute('aria-pressed', String(x === b)));
      st = b.dataset.st; redraw();
    });
    body.addEventListener('click', e => {
      const c = e.target.closest('[data-cancel]'), x = e.target.closest('[data-extend]');
      if (c) {
        const r = rows.find(v => v.no === c.dataset.cancel);
        confirmBox('예약번호 ' + r.no + ' (' + r.name + ')를 취소할까요? 취소한 예약은 되돌릴 수 없습니다.', '예약 취소', true).then(ok => {
          if (!ok) return;
          r.status = 'cancel'; redraw();
          App.toast('예약을 취소했어요. 환불 금액은 3일 안에 돌려 드립니다');
        });
      }
      if (x) {
        const r = rows.find(v => v.no === x.dataset.extend);
        const d = parseDate(r.to); d.setDate(d.getDate() + 1); r.to = isoDate(d);
        redraw(); App.toast('반납일을 ' + dayLabel(r.to) + '로 하루 늘렸어요');
      }
    });
    redraw();
  }

  /* ---------- 날짜 띠 + 시간 칸 (시설 예약) ----------
     UI.initSlotPicker(root, 시설, onChange({date, slots[]})) — 오늘부터 14일, 일요일 휴관 */
  function slotState(fid, date, h) {
    // 시안용: 시설 · 날짜 · 시간으로 정해지는 가짜 예약 현황 (새로고침해도 같음)
    const n = (fid * 31 + Number(date.replace(/-/g, '')) % 97 + h * 7) % 10;
    return n < 3 ? 'off' : 'ok';
  }
  function initSlotPicker(root, fac, onChange) {
    const strip = root.querySelector('[data-dates]'), box = root.querySelector('[data-slots]'), lbl = root.querySelector('[data-slot-date]');
    const today = new Date(); today.setHours(0, 0, 0, 0);
    const hours = fac.unit === 240 ? [9, 13, 18] : [9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20];
    const span = fac.unit === 240 ? 4 : 1;
    let date = null, picked = [];
    let html = '';
    for (let i = 1; i <= 14; i++) {
      const d = new Date(today); d.setDate(today.getDate() + i);
      const off = d.getDay() === 0;
      html += '<button class="dbtn' + (d.getDay() === 6 ? ' is_sat' : '') + (off ? ' is_sun' : '') + '" type="button" data-date="' + isoDate(d) + '" aria-pressed="false"' + (off ? ' disabled' : '') +
        ' aria-label="' + (d.getMonth() + 1) + '월 ' + d.getDate() + '일 ' + WEEK[d.getDay()] + '요일' + (off ? ', 휴관' : '') + '">' +
        '<small>' + WEEK[d.getDay()] + '</small><b class="txt_num">' + d.getDate() + '</b><small>' + (off ? '휴관' : (d.getMonth() + 1) + '월') + '</small></button>';
    }
    strip.innerHTML = html;
    function drawSlots() {
      lbl.textContent = date ? dayLabel(date) + ' 이용 시간' : '날짜를 먼저 고르세요';
      if (!date) { box.innerHTML = ''; return; }
      box.innerHTML = hours.map(h => {
        const st = slotState(fac.id, date, h), on = picked.includes(h);
        const label = pad(h) + ':00 – ' + pad(h + span) + ':00';
        return '<button class="slot" type="button" data-h="' + h + '" aria-pressed="' + on + '"' + (st === 'off' ? ' disabled' : '') + '>' +
          '<span class="txt_num">' + label + '</span><small>' + (st === 'off' ? '예약 마감' : (on ? '선택함' : '가능')) + '</small></button>';
      }).join('');
    }
    strip.addEventListener('click', e => {
      const b = e.target.closest('.dbtn');
      if (!b || b.disabled) return;
      strip.querySelectorAll('.dbtn').forEach(x => x.setAttribute('aria-pressed', String(x === b)));
      date = b.dataset.date; picked = []; drawSlots(); onChange({ date, slots: [], span });
    });
    box.addEventListener('click', e => {
      const b = e.target.closest('.slot');
      if (!b || b.disabled) return;
      const h = Number(b.dataset.h);
      if (picked.includes(h)) picked = picked.filter(x => x !== h);
      else {
        if (span === 1 && picked.length >= 4) { App.toast('하루 최대 4시간까지 예약할 수 있어요'); return; }
        if (span === 4) picked = [];
        picked = picked.concat(h).sort((a, b2) => a - b2);
      }
      drawSlots();
      const again = box.querySelector('[data-h="' + h + '"]'); if (again) again.focus();
      onChange({ date, slots: picked, span });
    });
    drawSlots();
  }
  const slotText = (slots, span) => slots.map(h => pad(h) + ':00–' + pad(h + span) + ':00').join(', ');

  /* ---------- 폼 검사 ----------
     필수: [required] · 형식: data-check="email|phone|pw|same:#id" · 오류 칸: 같은 .frm_row/.fld 안 .frm_err
     UI.checkForm(form) → 첫 오류 칸에 포커스, 통과하면 true */
  const RULE = {
    email: v => /^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(v) || '이메일 형식이 아닙니다. (예: name@example.com)',
    phone: v => /^01[016789]-?\d{3,4}-?\d{4}$/.test(v) || '휴대폰 번호를 확인해 주세요. (예: 010-1234-5678)',
    pw: v => (v.length >= 9 && /[a-zA-Z]/.test(v) && /\d/.test(v) && /[^a-zA-Z0-9]/.test(v)) || '영문 · 숫자 · 특수문자를 섞어 9자 이상 입력해 주세요.',
    id: v => /^[a-z][a-z0-9_]{4,15}$/.test(v) || '영문 소문자로 시작하는 5–16자 (영문 소문자 · 숫자 · _)로 입력해 주세요.'
  };
  // 받침 있으면 '을', 없으면 '를'
  const josa = w => { const c = w.charCodeAt(w.length - 1); return c >= 0xac00 && c <= 0xd7a3 && (c - 0xac00) % 28 ? '을' : '를'; };
  function fieldError(el) {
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
    const row = el.closest('.frm_row, .fld, .agree_row, .agree_all');
    const box = row && row.querySelector('.frm_err');
    if (row) row.classList.toggle('is_err', !!msg);
    el.setAttribute('aria-invalid', msg ? 'true' : 'false');
    if (box) {
      if (!box.id) box.id = 'err-' + (el.id || Math.random().toString(36).slice(2));
      box.textContent = msg;
      const ids = (el.getAttribute('aria-describedby') || '').split(' ').filter(x => x && x !== box.id);
      if (msg) ids.push(box.id);
      if (ids.length) el.setAttribute('aria-describedby', ids.join(' ')); else el.removeAttribute('aria-describedby');
    }
  }
  function checkForm(form) {
    let first = null;
    form.querySelectorAll('[required], [data-check]').forEach(el => {
      if (el.closest('[hidden]') || el.disabled) return;
      const msg = fieldError(el);
      setError(el, msg);
      if (msg && !first) first = el;
    });
    if (first) { first.focus(); App.toast('입력하지 않았거나 잘못된 항목이 있어요'); }
    return !first;
  }
  function liveCheck(form) {
    form.addEventListener('focusout', e => {
      const el = e.target;
      if (el.matches && el.matches('[required], [data-check]') && el.getAttribute('aria-invalid') !== null) setError(el, fieldError(el));
    });
    form.addEventListener('change', e => {
      const el = e.target;
      if (el.matches && el.matches('[type="checkbox"][required]') && el.getAttribute('aria-invalid') !== null) setError(el, fieldError(el));
    });
  }

  /* 약관 동의: [data-agree-all] 전체 동의 ↔ [data-agree] 개별, 내용 보기 버튼 [data-agree-view] */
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

  /* 확인 창 (취소 등): UI.confirm('문장', '확인 버튼 글자') → Promise<boolean>. 창: include/confirm.jsp */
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

  /* ---------- 자동 실행: 모든 서브 페이지 ---------- */
  document.addEventListener('DOMContentLoaded', () => {
    // 현재 메뉴의 1단계 항목 표시
    const cur = document.querySelector('.gnb a[aria-current="page"]');
    if (cur) { const item = cur.closest('.gnb_item'); if (item) item.classList.add('is_cur'); }
    // 가로로 넘치는 표: 키보드로도 옆으로 밀 수 있게
    const wraps = () => document.querySelectorAll('.tbl_wrap').forEach(w => {
      const over = w.scrollWidth > w.clientWidth + 1;
      if (over) {
        w.tabIndex = 0; w.setAttribute('role', 'region');
        const cap = w.querySelector('caption');
        w.setAttribute('aria-label', (cap ? cap.textContent.split(':')[0] : '표') + ' (옆으로 밀어 보기)');
      } else if (w.getAttribute('role') === 'region') { w.removeAttribute('tabindex'); w.removeAttribute('role'); w.removeAttribute('aria-label'); }
    });
    wraps(); addEventListener('resize', wraps);
    // 인쇄 · 주소 복사
    document.addEventListener('click', e => {
      const b = e.target.closest('[data-sub]');
      if (!b) return;
      if (b.dataset.sub === 'print') window.print();
      if (b.dataset.sub === 'copy') {
        const done = () => App.toast('이 화면 주소를 복사했어요');
        if (navigator.clipboard) navigator.clipboard.writeText(location.href).then(done, () => App.toast('주소 복사가 되지 않았어요. 주소창에서 직접 복사해 주세요'));
        else done();
      }
    });
    // 비밀번호 보기
    document.addEventListener('click', e => {
      const b = e.target.closest('.pw_eye');
      if (!b) return;
      const input = b.parentElement.querySelector('input');
      const show = input.type === 'password';
      input.type = show ? 'text' : 'password';
      b.setAttribute('aria-pressed', String(show));
    });
    // 내려받기 (시안: 알림만)
    document.addEventListener('click', e => {
      const b = e.target.closest('[data-dl]');
      if (b) App.toast('"' + b.dataset.dl + '" 내려받기는 실제 사이트에서 동작해요');
    });
  });

  window.UI = {
    url, initHeroSlider, facilityCard, equipmentCard, facilityRes, equipmentRes, newsCard, postCard, LISTS, initCalendar,
    pagerHTML, initList, bindSearch, noticeRow, qnaRow, pressItem, faqItem, initAcc,
    videoCard, albumCard, bookCard, initLightbox, myFacRow, myEqRow, MY_ST, myHead, myTable,
    initSlotPicker, slotText, dayLabel, won, checkForm, liveCheck, setError, initAgree, confirm: confirmBox, IC
  };
})();

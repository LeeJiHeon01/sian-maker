/* ==========================================================
   js/sian_16/ui.js — 시안 16(한빛시 생활문화재단 · 보라 동네 문화지도) 재사용 화면 조각 (window.UI)
   스타일은 css/sian_16/components.css 의 같은 이름 블록.

   UI.center(키) · UI.getCenter() · UI.setCenter(키)   사이트 전체 센터 거르기 (App.store 's12_center')
       바꾸면 document 에 'center:change' 이벤트 → 각 구역이 다시 그림
   UI.ctrCard(키)                    지도 옆 센터 카드 (전체면 3곳 요약)
   UI.initMap(지도)                  지도 핀 ↔ 센터 거르기
   UI.initWeek(목록, 주고르기)        주간 일정 타임라인 (요일 7칸)
   UI.showState(공연) · UI.showRow(공연)   예매 상태 · 공연 현황 표 한 줄 (남은 좌석 막대)
   UI.initFloor(감싼 요소)            센터 · 층 고르기 + 층 도면 위 방 고르기 + 방 정보
   UI.initCourse(감싼 요소)           분야 탭 + 사진 · 강좌 목록 판
   UI.magCard(글) · UI.noticeRow(공지)   매거진 슬라이드 카드 · 공지 줄
   UI.initFlow(감싼 요소, 후기)        가로로 흐르는 후기 띠 (정지 버튼)
   UI.load(요소, 항목, 그리기, 스켈레톤, 빈문구)
   UI.LISTS                          카드 슬라이드 설정 → Kit.initSliders(UI.LISTS)
   (자동 실행) 센터 고르기 줄 · 전체 메뉴 시트 닫기 · 검색 버튼 → 시트 검색 칸 · 통합검색
   ========================================================== */
(function () {
  'use strict';
  const { pad, esc, imgPath } = Kit;
  const DAY = 86400000;
  const WEEK = ['일', '월', '화', '수', '목', '금', '토'];
  const parse = s => { const [y, m, d] = s.split('-').map(Number); return new Date(y, m - 1, d); };
  const iso = d => d.getFullYear() + '-' + pad(d.getMonth() + 1) + '-' + pad(d.getDate());
  const base = () => parse(MOCK.today);
  const md = s => { const d = parse(s); return (d.getMonth() + 1) + '.' + pad(d.getDate()); };
  const dayDiff = s => Math.round((parse(s) - base()) / DAY);
  const ic = name => '<i class="bx ' + name + '" aria-hidden="true"></i>';
  const TYPE = { show: '공연', exhi: '전시', class: '강좌', event: '행사' };

  /* ---------- 센터 거르기 (사이트 전체) ---------- */
  const center = key => MOCK.centers.find(c => c.key === key);
  const getCenter = () => { const k = App.store.get('s12_center', 'all'); return k === 'all' || center(k) ? k : 'all'; };
  const inCenter = item => { const k = getCenter(); return k === 'all' || item.center === k; };
  function syncCenterUI() {
    const k = getCenter();
    document.querySelectorAll('[data-center-pick]').forEach(b => b.setAttribute('aria-pressed', String(b.dataset.centerPick === k)));
    document.querySelectorAll('[data-pin]').forEach(b => b.setAttribute('aria-pressed', String(b.dataset.pin === k)));
    const open = document.querySelector('[data-center-open]');
    if (open) {
      const c = center(k);
      open.textContent = c ? c.name + ' · 오늘 ' + (c.open ? c.hours + ' 운영' : '휴관') : '오늘 한빛 · 은하강 운영, 솔뫼 휴관(일요일)';
    }
  }
  function setCenter(key) {
    App.store.set('s12_center', key);
    syncCenterUI();
    document.dispatchEvent(new CustomEvent('center:change', { detail: key }));
  }

  /* ---------- 목록 하나 불러오기 ---------- */
  const paint = root => root.querySelectorAll('[data-fill]').forEach(b => b.style.setProperty('--fill', b.dataset.fill + '%'));
  function load(el, items, render, skel, empty) {
    if (!el) return;
    const wrap = html => el.tagName === 'TBODY' ? '<tr><td colspan="6">' + html + '</td></tr>' : /^(UL|OL)$/.test(el.tagName) ? '<li class="st_li">' + html + '</li>' : html;
    el.innerHTML = skel;
    el.setAttribute('aria-busy', 'true');
    el.classList.remove('is_ready', 'is_shown');
    if (Kit.forcedState === 'loading') return;
    App.fakeFetch(items, 400 + Math.random() * 300).then(list => {
      el.setAttribute('aria-busy', 'false');
      if (Kit.forcedState === 'error' || Kit.forcedState === 'empty' || !list.length) {
        el.innerHTML = wrap(Kit.stateMessage(Kit.forcedState === 'error', empty));
        const retry = el.querySelector('[data-retry]');
        if (retry) retry.addEventListener('click', () => { Kit.forcedState === 'error' ? App.toast('?state=error 로 확인 중이에요') : load(el, items, render, skel, empty); });
        return;
      }
      el.innerHTML = list.map(render).join('');
      el.classList.add('is_ready');
      requestAnimationFrame(() => requestAnimationFrame(() => { el.classList.add('is_shown'); paint(el); }));
    });
  }

  /* ---------- 지도 옆 센터 카드 ---------- */
  function ctrCard(key) {
    const c = center(key);
    if (!c) {
      return '<p class="ctr_kick">센터 3곳 한눈에</p><ul class="ctr_sum">' + MOCK.centers.map(x =>
        '<li><button class="ctr_row" type="button" data-center-go="' + x.key + '"><b>' + esc(x.name) + '</b>' +
        '<span>' + esc(x.area) + ' · 빈 공간 <b class="txt_num">' + x.free + '</b>곳' + (x.open ? '' : ' · 오늘 휴관') + '</span>' + ic('bx-chevron-right') + '</button></li>').join('') + '</ul>';
    }
    const shows = MOCK.shows.filter(s => s.center === key && showState(s).cls !== 'end').length;
    const courses = MOCK.courses.filter(x => x.center === key).length;
    return '<p class="ctr_kick">' + (c.open ? '<span class="ctr_on">오늘 운영 ' + esc(c.hours) + '</span>' : '<span class="ctr_off">오늘 휴관</span>') + '</p>' +
      '<p class="ctr_name">' + esc(c.name) + '</p>' +
      '<p class="ctr_addr">' + ic('bx-map') + esc(c.addr) + ' · ' + esc(c.way) + '</p>' +
      '<dl class="ctr_dl"><div><dt>예매 중 공연</dt><dd class="txt_num">' + shows + '</dd></div><div><dt>1분기 강좌</dt><dd class="txt_num">' + courses + '</dd></div><div><dt>오늘 빈 공간</dt><dd class="txt_num">' + c.free + '</dd></div></dl>' +
      '<div class="ctr_act"><a class="btn btn_pri" href="#rsv">층 도면 보기' + ic('bx-right-arrow-alt') + '</a><button class="btn btn_line" type="button" data-center-go="all">3곳 모두 보기</button></div>';
  }
  function initMap(card) {
    if (!card) return;
    const draw = () => { card.innerHTML = ctrCard(getCenter()); card.classList.remove('tab_in'); void card.offsetWidth; card.classList.add('tab_in'); };
    document.addEventListener('click', e => {
      const pin = e.target.closest('[data-pin]');
      if (pin) setCenter(pin.getAttribute('aria-pressed') === 'true' ? 'all' : pin.dataset.pin);
      const go = e.target.closest('[data-center-go]');
      if (go) setCenter(go.dataset.centerGo);
    });
    document.addEventListener('center:change', draw);
    draw();
  }

  /* ---------- 주간 일정 타임라인 ---------- */
  function dayCol(d, evs) {
    const key = iso(d), today = key === MOCK.today;
    return '<li class="wk_day' + (today ? ' is_today' : '') + (evs.length ? '' : ' is_none') + '">' +
      '<p class="wk_date"><span class="wk_dow">' + WEEK[d.getDay()] + (today ? ' · 오늘' : '') + '</span><b class="txt_num">' + (d.getMonth() + 1) + '.' + pad(d.getDate()) + '</b></p>' +
      '<span class="wk_dot" aria-hidden="true"></span>' +
      (evs.length ? '<ul class="wk_list">' + evs.map(ev => '<li class="wk_ev t_' + ev.type + '"><span class="wk_type">' + TYPE[ev.type] + '</span>' +
        '<a class="wk_tit" href="#" data-soon>' + esc(ev.title) + '</a><span class="wk_meta txt_num">' + esc(ev.time) + ' · ' + esc(center(ev.center).short) + '</span></li>').join('') + '</ul>'
        : '<p class="wk_none">일정 없음</p>') + '</li>';
  }
  function initWeek(list, pick) {
    if (!list || !pick) return;
    const start = base(); start.setDate(start.getDate() - start.getDay());
    const weeks = [0, 1, 2, 3].map(i => new Date(start.getFullYear(), start.getMonth(), start.getDate() + i * 7));
    let cur = 0;
    pick.innerHTML = weeks.map((w, i) => {
      const e = new Date(w.getFullYear(), w.getMonth(), w.getDate() + 6);
      return '<button class="pill" type="button" aria-pressed="' + (i === 0) + '" data-wk="' + i + '">' + (i === 0 ? '이번 주' : md(iso(w)) + '–' + md(iso(e))) + '</button>';
    }).join('');
    const draw = () => {
      const w = weeks[cur];
      const days = [...Array(7)].map((_, i) => new Date(w.getFullYear(), w.getMonth(), w.getDate() + i));
      list.innerHTML = days.map(d => dayCol(d, MOCK.events.filter(ev => ev.date === iso(d) && inCenter(ev)).sort((a, b) => a.time.localeCompare(b.time)))).join('');
      list.classList.remove('tab_in'); void list.offsetWidth; list.classList.add('tab_in');
    };
    pick.addEventListener('click', e => {
      const b = e.target.closest('[data-wk]');
      if (!b) return;
      cur = Number(b.dataset.wk);
      pick.querySelectorAll('[data-wk]').forEach(x => x.setAttribute('aria-pressed', String(x === b)));
      draw();
    });
    document.addEventListener('center:change', draw);
    draw();
  }

  /* ---------- 공연 예매 현황 표 ---------- */
  function showState(s) {
    const close = dayDiff(s.close);
    if (s.left === 0) return { cls: 'end', label: '매진', text: '' };
    if (close < 0) return { cls: 'end', label: '예매 마감', text: '' };
    if (close <= 3 || s.left <= 15) return { cls: 'few', label: '마감 임박', text: close <= 3 ? (close === 0 ? '오늘 마감' : 'D-' + close) : '잔여 ' + s.left + '석' };
    return { cls: 'ok', label: '예매 중', text: md(s.close) + ' 마감' };
  }
  function showRow(s) {
    const d = parse(s.date), st = showState(s), c = center(s.center);
    const sold = Math.round(((s.seats - s.left) / s.seats) * 100);
    return '<tr class="st_' + st.cls + '">' +
      '<th scope="row"><span class="shw_gen">' + esc(s.genre) + '</span><a class="shw_tit" href="#" data-soon>' + esc(s.title) + '</a></th>' +
      '<td class="txt_num"><b>' + md(s.date) + ' (' + WEEK[d.getDay()] + ')</b><br>' + esc(s.time) + '</td>' +
      '<td>' + esc(c.short) + ' · ' + esc(s.place) + '</td>' +
      '<td><span class="seat"><span class="seat_bar" aria-hidden="true"><span class="seat_fill" data-fill="' + sold + '"></span></span>' +
        '<span class="seat_txt txt_num">' + (s.left ? '잔여 <b>' + s.left + '</b> / ' + s.seats + '석' : '매진 · ' + s.seats + '석') + '</span></span></td>' +
      '<td><span class="bdg bdg_' + st.cls + '">' + ic(st.cls === 'end' ? 'bx-block' : st.cls === 'few' ? 'bx-time-five' : 'bx-check-circle') + st.label +
        (st.text ? '<small class="txt_num">' + st.text + '</small>' : '') + '</span></td>' +
      '<td>' + (st.cls === 'end' ? '<a class="btn btn_sm btn_line" href="#" data-soon>취소표 알림</a>' : '<a class="btn btn_sm btn_pri" href="#" data-soon>예매</a>') + '</td></tr>';
  }

  /* ---------- 층 도면에서 공간 고르기 ---------- */
  const ST_LABEL = { ok: '대관 가능', full: '오늘 예약 마감', none: '대관 안 함' };
  function roomInfo(r, c, f) {
    if (!r) return '<p class="room_hint">' + ic('bx-pointer') + '도면에서 보라색 방을 눌러 보세요.</p>';
    const times = r.free.length ? '<ul class="room_time">' + r.free.map(t => '<li><a class="pill" href="#" data-soon>' + t + '</a></li>').join('') + '</ul>'
      : '<p class="room_full">오늘은 예약이 모두 찼습니다. 다른 날짜를 골라 신청하세요.</p>';
    return '<div class="room_img"><img src="' + imgPath(r.img) + '" alt="" width="800" height="500" loading="lazy"></div>' +
      '<p class="room_loc">' + esc(c.short) + ' · ' + esc(f.name) + ' · ' + esc(r.kind) + '</p>' +
      '<h3 class="room_name">' + esc(r.name) + '</h3>' +
      '<dl class="room_dl"><div><dt>넓이</dt><dd>' + esc(r.area) + '</dd></div><div><dt>정원</dt><dd>' + esc(r.cap) + '</dd></div>' +
      '<div><dt>요금</dt><dd>' + esc(r.fee) + '</dd></div><div><dt>비치</dt><dd>' + esc(r.gear) + '</dd></div></dl>' +
      '<p class="room_sub">오늘 빈 시간 <span class="txt_num">(2시간 단위)</span></p>' + times +
      '<a class="btn btn_pri btn_wide" href="#" data-soon>' + esc(r.name) + ' 대관 신청' + ic('bx-right-arrow-alt') + '</a>';
  }
  function initFloor(box) {
    if (!box) return;
    let ck = getCenter() === 'all' ? 'hb' : getCenter(), fi = 0, rid = null;
    box.innerHTML = '<div class="flr_bar"><div class="flr_ctr" role="group" aria-label="센터 고르기"></div><div class="flr_tabs" role="group" aria-label="층 고르기"></div></div>' +
      '<div class="flr_body"><div class="plan_box"><div class="plan" role="group"></div>' +
      '<ul class="plan_lgd"><li><span class="lg_ok" aria-hidden="true"></span>대관 가능</li><li><span class="lg_full" aria-hidden="true"></span>오늘 예약 마감</li><li><span class="lg_none" aria-hidden="true"></span>통로 · 사무 공간</li></ul></div>' +
      '<div class="room" aria-live="polite"></div></div>';
    const ctrBox = box.querySelector('.flr_ctr'), tabBox = box.querySelector('.flr_tabs'), plan = box.querySelector('.plan'), info = box.querySelector('.room');
    const floors = () => MOCK.floors[ck];
    const drawInfo = () => {
      const f = floors()[fi], r = f.rooms.find(x => x.id === rid);
      info.innerHTML = roomInfo(r, center(ck), f);
      info.classList.remove('tab_in'); void info.offsetWidth; info.classList.add('tab_in');
    };
    const drawPlan = () => {
      const f = floors()[fi];
      plan.setAttribute('aria-label', center(ck).name + ' ' + f.name + ' 도면');
      if (!f.rooms.some(r => r.id === rid)) rid = (f.rooms.find(r => r.st === 'ok') || {}).id || null;
      plan.innerHTML = f.rooms.map(r => r.st === 'none'
        ? '<div class="rm is_none" data-x="' + r.x + '" data-y="' + r.y + '" data-w="' + r.w + '" data-h="' + r.h + '"><span>' + esc(r.name) + '</span></div>'
        : '<button class="rm st_' + r.st + '" type="button" data-room="' + r.id + '" aria-pressed="' + (r.id === rid) + '" data-x="' + r.x + '" data-y="' + r.y + '" data-w="' + r.w + '" data-h="' + r.h + '">' +
          '<b>' + esc(r.name) + '</b><span>' + ST_LABEL[r.st] + (r.st === 'ok' ? ' · 빈 시간 ' + r.free.length : '') + '</span></button>').join('');
      plan.querySelectorAll('.rm').forEach(el => ['x', 'y', 'w', 'h'].forEach(k => el.style.setProperty('--' + k, el.dataset[k] + '%')));
      plan.classList.remove('tab_in'); void plan.offsetWidth; plan.classList.add('tab_in');
      drawInfo();
    };
    const drawTabs = () => {
      ctrBox.innerHTML = MOCK.centers.map(c => '<button class="pill" type="button" aria-pressed="' + (c.key === ck) + '" data-flr-ctr="' + c.key + '">' + esc(c.short) + '</button>').join('');
      tabBox.innerHTML = floors().map((f, i) => '<button class="flr_tab" type="button" aria-pressed="' + (i === fi) + '" data-flr="' + i + '"><b class="txt_num">' + f.key + '</b><span>' + esc(f.name) + '</span></button>').join('');
      drawPlan();
    };
    box.addEventListener('click', e => {
      const c = e.target.closest('[data-flr-ctr]'), f = e.target.closest('[data-flr]'), r = e.target.closest('[data-room]');
      if (c) { ck = c.dataset.flrCtr; fi = 0; rid = null; drawTabs(); }
      if (f) { fi = Number(f.dataset.flr); rid = null; tabBox.querySelectorAll('[data-flr]').forEach(x => x.setAttribute('aria-pressed', String(x === f))); drawPlan(); }
      if (r) { rid = r.dataset.room; plan.querySelectorAll('[data-room]').forEach(x => x.setAttribute('aria-pressed', String(x === r))); drawInfo(); }
    });
    document.addEventListener('center:change', e => { if (e.detail !== 'all' && e.detail !== ck) { ck = e.detail; fi = 0; rid = null; drawTabs(); } });
    drawTabs();
  }

  /* ---------- 문화강좌: 분야 탭 + 넓은 판 ---------- */
  const seatText = c => c.left === 0 ? '정원 마감 · 대기 신청' : c.left + '석 남음';
  function courseLine(c) {
    return '<li class="crs_row"><a class="crs_a" href="#" data-soon>' +
      '<span class="crs_day" aria-hidden="true">' + esc(c.day) + '</span>' +
      '<span class="crs_txt"><b class="crs_tit">' + esc(c.title) + '</b>' +
      '<span class="crs_meta txt_num">매주 ' + esc(c.day) + ' ' + esc(c.time) + ' · ' + c.weeks + '주 · ' + esc(center(c.center).name) + ' · ' + esc(c.fee) + '</span></span>' +
      '<span class="crs_seat txt_num' + (c.left === 0 ? ' is_end' : c.left <= 5 ? ' is_few' : '') + '">' + seatText(c) + '</span></a></li>';
  }
  function initCourse(box) {
    if (!box) return;
    box.innerHTML = '<div class="crs_tabs" role="tablist" aria-label="강좌 분야">' + MOCK.fields.map((f, i) =>
      '<button class="crs_tab" type="button" role="tab" id="crs-t' + i + '" aria-controls="crs-pn" aria-selected="' + (i === 0) + '"' + (i ? ' tabindex="-1"' : '') + ' data-field="' + f.key + '">' + esc(f.name) + '</button>').join('') + '</div>' +
      '<div class="crs_pn" id="crs-pn" role="tabpanel" tabindex="0" aria-labelledby="crs-t0"></div>';
    const tabs = [...box.querySelectorAll('[role="tab"]')], pn = box.querySelector('.crs_pn');
    let field = MOCK.fields[0].key;
    const draw = () => {
      const all = MOCK.courses.filter(c => c.field === field), list = all.filter(inCenter), lead = list[0] || all[0];
      const k = getCenter(), note = k === 'all' ? '' : '<p class="crs_note">' + ic('bx-filter-alt') + esc(center(k).name) + ' 강좌만 보는 중</p>';
      pn.innerHTML = '<div class="crs_img"><img src="' + imgPath(lead.img) + '" alt="" width="900" height="640" loading="lazy"><p class="crs_cap">' + esc(lead.teacher) + ' · ' + esc(lead.title) + '</p></div>' +
        '<div class="crs_side">' + note + '<p class="crs_cnt">' + esc(MOCK.fields.find(f => f.key === field).name) + ' 강좌 <b class="txt_num">' + list.length + '</b>개</p>' +
        (list.length ? '<ul class="crs_list">' + list.map(courseLine).join('') + '</ul>'
          : '<div class="empty_st"><p>고른 센터에는 이 분야 강좌가 없습니다.</p><button class="btn btn_sm btn_line" type="button" data-center-go="all">센터 3곳 모두 보기</button></div>') +
        '<a class="link_more" href="#" data-soon>강좌 전체 · 요일별로 보기' + ic('bx-chevron-right') + '</a></div>';
      pn.classList.remove('tab_in'); void pn.offsetWidth; pn.classList.add('tab_in');
    };
    const select = (t, focus) => {
      tabs.forEach(x => { const on = x === t; x.setAttribute('aria-selected', String(on)); x.tabIndex = on ? 0 : -1; });
      pn.setAttribute('aria-labelledby', t.id);
      field = t.dataset.field;
      if (focus) t.focus();
      draw();
    };
    tabs.forEach((t, i) => {
      t.addEventListener('click', () => select(t));
      t.addEventListener('keydown', e => {
        const dir = { ArrowRight: 1, ArrowLeft: -1 }[e.key];
        if (e.key === 'Home') { e.preventDefault(); select(tabs[0], true); }
        else if (e.key === 'End') { e.preventDefault(); select(tabs[tabs.length - 1], true); }
        else if (dir) { e.preventDefault(); select(tabs[(i + dir + tabs.length) % tabs.length], true); }
      });
    });
    document.addEventListener('center:change', draw);
    draw();
  }

  /* ---------- 매거진 · 공지 ---------- */
  function magCard(m) {
    const img = m.img ? '<img src="' + imgPath(m.img) + '" alt="" width="800" height="560" loading="lazy">' : '<span class="mag_ph" aria-hidden="true">' + ic('bx-news') + '</span>';
    return '<div class="swiper-slide"><article class="mag"><a class="mag_a" href="#" data-soon><span class="mag_img">' + img + '<span class="mag_kind">' + esc(m.kind) + '</span></span>' +
      '<b class="mag_tit">' + esc(m.title) + '</b><span class="mag_sub">' + esc(m.sub) + '</span><span class="mag_date txt_num">' + Kit.formatDate(m.date) + '</span></a></article></div>';
  }
  function noticeRow(n) {
    return '<li class="ntc_row"><a class="ntc_a" href="#" data-soon>' + (n.pin ? '<span class="ntc_pin">' + ic('bxs-pin') + '<span class="blind">중요 공지</span></span>' : '') +
      '<span class="ntc_cat">' + esc(n.cat) + '</span><span class="ntc_txt">' + esc(n.title) + '</span><span class="ntc_date txt_num">' + md(n.date) + '</span></a></li>';
  }

  /* ---------- 흐르는 후기 띠 ---------- */
  function initFlow(box, list) {
    if (!box) return;
    const items = list.map(r => '<li class="flow_item"><p class="flow_q">' + esc(r.quote) + '</p><p class="flow_by">' + esc(r.by) + ' · ' + esc(r.where) + '</p></li>').join('');
    box.innerHTML = '<div class="flow_trk"><ul class="flow_list">' + items + '</ul><ul class="flow_list" aria-hidden="true">' + items + '</ul></div>';
    box.querySelectorAll('[aria-hidden="true"] a').forEach(a => { a.tabIndex = -1; });
    const btn = document.querySelector('[data-flow-toggle]');
    const set = p => {
      box.classList.toggle('is_pause', p);
      if (!btn) return;
      btn.setAttribute('aria-pressed', String(p));
      btn.innerHTML = ic(p ? 'bx-play' : 'bx-pause') + '<span>' + (p ? '흐름 다시 시작' : '흐름 멈추기') + '</span>';
    };
    if (btn) btn.addEventListener('click', () => set(btn.getAttribute('aria-pressed') !== 'true'));
    set(Kit.reduced);
  }

  const initTabBox = el => Kit.initTabs(el);
  // 컴포넌트 모음(data-ui-init)용: 요소 하나만 받는 형태
  const initWeekBox = el => initWeek(el.querySelector('[data-wk]'), el.querySelector('[data-wk-pick]'));
  const initFlowBox = el => initFlow(el, MOCK.reviews);

  const LISTS = {
    magazine: { render: magCard, empty: '등록된 기사가 없습니다.', view: { 0: 1, 577: 2 } }
  };

  /* ---------- 자동 실행 ---------- */
  document.addEventListener('DOMContentLoaded', () => {
    syncCenterUI();
    document.querySelectorAll('[data-center-pick]').forEach(b => b.addEventListener('click', () => setCenter(b.dataset.centerPick)));

    const menuBtn = document.querySelector('.hd_menu'), nav = document.querySelector('.nav');
    if (menuBtn && nav) {
      nav.addEventListener('click', e => {
        if (e.target === nav || e.target.closest('[data-nav-close]')) { menuBtn.click(); menuBtn.focus(); return; }
        // 메인의 같은 화면 칸으로 가는 링크(…/index.jsp#shows)면 메뉴를 닫고 그 칸으로 스크롤
        const a = e.target.closest('a[href*="#"]:not([data-soon])');
        if (a && a.pathname === location.pathname && nav.classList.contains('is_open')) menuBtn.click();
      });
      document.querySelectorAll('[data-open-sheet]').forEach(b => b.addEventListener('click', () => {
        if (!nav.classList.contains('is_open')) menuBtn.click();
        setTimeout(() => { const q = nav.querySelector('.srch_q'); if (q) q.focus(); }, 80);
      }));
    }
    document.querySelectorAll('[data-srch]').forEach(f => f.addEventListener('submit', e => {
      e.preventDefault();
      const q = f.querySelector('input').value.trim();
      App.toast(q ? '"' + q + '" 검색 결과 화면은 준비 중이에요' : '찾을 말을 입력해 주세요');
    }));
  });

  window.UI = {
    center, getCenter, setCenter, inCenter, ctrCard, initMap, initWeek, showState, showRow,
    initFloor, initCourse, magCard, noticeRow, initFlow, load, paint, initTabBox, initWeekBox, initFlowBox, LISTS
  };
})();

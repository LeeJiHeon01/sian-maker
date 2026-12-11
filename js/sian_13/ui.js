/* ==========================================================
   js/sian_13/ui.js — 시안 13(한빛시 청년창업지원센터 · 남색 공고판) 재사용 화면 조각 (window.UI)
   스타일은 css/sian_13/components.css 의 같은 이름 블록.

   UI.state(공고)                 { cls, text, label, left } 접수 예정 · 접수 중 · 마감 임박 · 마감
   UI.quickItem(항목)             바로가기 한 칸 (선 아이콘 + 이름 + 지금 상황)
   UI.bizRow(공고)                공고 표 한 줄 (<tr>, 좁은 화면에서 카드)
   UI.initBizTable(칩묶음, tbody) 상태 칩 + 공고 표 (건수 · 로딩 · 빈 · 오류)
   UI.courseCard(과정)            교육과정 카드 (슬라이드 한 칸)
   UI.initEduCats(목록, 슬라이더)  분야 버튼 → 슬라이드 다시 그리기
   UI.initDeadCal(감싼 요소)       마감 · 행사 달력 (달 이동 · 날짜 누르면 그날 일정)
   UI.initRsv(날짜탭, 패널)        날짜 탭 → 공간 × 시간 예약 현황 표
   UI.noticeItem · UI.fileItem · UI.eventItem   소식 한 줄 · 자료(첨부 버튼) · 행사 한 줄
   UI.initOrgFlow(감싼 요소)       관련기관 두 줄 흐름 + 정지
   UI.initBizBox · initEduBox · initRsvBox · initTabBox   감싼 요소 하나로 부르기 (컴포넌트 모음)
   UI.LISTS                       카드 슬라이드 설정 → Kit.initSliders(UI.LISTS)
   (자동 실행) 전체 메뉴 닫기 · 통합검색 · 관련기관 흐름
   ========================================================== */
(function () {
  'use strict';
  const { pad, esc, imgPath } = Kit;
  const DAY = 86400000;
  const WEEK = ['일', '월', '화', '수', '목', '금', '토'];
  const parse = s => { const [y, m, d] = s.split('-').map(Number); return new Date(y, m - 1, d); };
  const iso = d => d.getFullYear() + '-' + pad(d.getMonth() + 1) + '-' + pad(d.getDate());
  const base = () => parse(MOCK.today);
  const md = s => { const d = parse(s); return pad(d.getMonth() + 1) + '.' + pad(d.getDate()); };
  const mdw = d => (d.getMonth() + 1) + '월 ' + d.getDate() + '일 (' + WEEK[d.getDay()] + ')';
  const svg = (body, vb) => '<svg viewBox="0 0 ' + (vb || 24) + ' ' + (vb || 24) + '" aria-hidden="true">' + body + '</svg>';
  const LINE = 'fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"';
  const ICONS = {
    doc: '<path ' + LINE + ' d="M6 3.5h8.5L18.5 7.5V20.5H6z"/><path ' + LINE + ' d="M9 11h6M9 14.5h6M9 18h3.5"/>',
    step: '<path ' + LINE + ' d="M3.5 19.5h5v-5h5v-5h5v-5"/><circle cx="18.5" cy="4.5" r="1.6" fill="currentColor"/>',
    cap: '<path ' + LINE + ' d="M2.5 9L12 4.5 21.5 9 12 13.5z"/><path ' + LINE + ' d="M6.5 11v5c1.5 1.6 3.4 2.4 5.5 2.4s4-.8 5.5-2.4v-5M21.5 9v5"/>',
    door: '<path ' + LINE + ' d="M5 20.5V4.5h10v16M3 20.5h18"/><path ' + LINE + ' d="M15 6.5l4 1.2v12.8"/><circle cx="12" cy="12.5" r="1" fill="currentColor"/>',
    file: '<path ' + LINE + ' d="M3.5 7V5.5h6l2 2H20.5V19H3.5z"/><path ' + LINE + ' d="M12 10.5v5.5M9.5 13.5L12 16l2.5-2.5"/>',
    talk: '<path ' + LINE + ' d="M4 5.5h16v10.5h-8.5L7 19.5v-3.5H4z"/><path ' + LINE + ' d="M8 10.5h8"/>'
  };
  const CHEV_L = svg('<path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/>', 18);
  const CHEV_R = svg('<path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/>', 18);
  const DOWN = svg('<path d="M9 3.5v8M5.5 8.5L9 12l3.5-3.5M4 15h10" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"/>', 18);

  /* 공고 상태: 시작 전 / 진행 / 7일 안 마감 / 마감 */
  const ST_LABEL = { soon: '접수 예정', open: '접수 중', hot: '마감 임박', end: '마감' };
  function state(p) {
    const t = base();
    const left = Math.round((parse(p.end) - t) / DAY);
    let cls = 'open';
    if (parse(p.start) > t) cls = 'soon';
    else if (left < 0) cls = 'end';
    else if (left <= 7) cls = 'hot';
    const text = cls === 'end' ? '마감' : cls === 'soon' ? md(p.start) + ' 시작' : left === 0 ? 'D-day' : 'D-' + left;
    return { cls, text, label: ST_LABEL[cls], left };
  }
  const ORDER = { hot: 0, open: 1, soon: 2, end: 3 };
  const sortPrograms = list => list.slice().sort((a, b) => {
    const sa = state(a), sb = state(b);
    return ORDER[sa.cls] - ORDER[sb.cls] || sa.left - sb.left;
  });

  /* 목록 하나 불러오기 (스켈레톤 → 지연 → 순서대로 나타남 / 빈 · 오류) */
  function load(el, getItems, render, skel, empty, wrap) {
    const run = () => {
      el.innerHTML = skel;
      el.setAttribute('aria-busy', 'true');
      el.classList.remove('is_ready', 'is_shown');
      if (Kit.forcedState === 'loading') return;
      App.fakeFetch(getItems(), 400 + Math.random() * 300).then(list => {
        el.setAttribute('aria-busy', 'false');
        if (Kit.forcedState === 'error' || Kit.forcedState === 'empty' || !list.length) {
          const msg = Kit.stateMessage(Kit.forcedState === 'error', empty);
          el.innerHTML = wrap ? wrap(msg) : msg;
          return;
        }
        el.innerHTML = list.map(render).join('');
        el.classList.add('is_ready');
        requestAnimationFrame(() => requestAnimationFrame(() => el.classList.add('is_shown')));
      });
    };
    if (!el._retry) { el._retry = true; el.addEventListener('click', e => { if (e.target.closest('[data-retry]')) run(); }); }
    run();
    return run;
  }
  const liWrap = msg => '<li>' + msg + '</li>';

  /* 같은 패널을 바꾸는 탭 (←→ Home End) */
  function bindTabs(btns, onSelect) {
    const select = (b, focus) => {
      btns.forEach(x => { const on = x === b; x.setAttribute('aria-selected', String(on)); x.tabIndex = on ? 0 : -1; });
      if (focus) b.focus();
      onSelect(b);
    };
    btns.forEach((b, i) => {
      b.addEventListener('click', () => select(b));
      b.addEventListener('keydown', e => {
        const dir = { ArrowRight: 1, ArrowLeft: -1 }[e.key];
        if (e.key === 'Home') { e.preventDefault(); select(btns[0], true); }
        else if (e.key === 'End') { e.preventDefault(); select(btns[btns.length - 1], true); }
        else if (dir) { e.preventDefault(); select(btns[(i + dir + btns.length) % btns.length], true); }
      });
    });
  }

  /* ---------- 바로가기 ---------- */
  function quickItem(q) {
    return '<li><a class="qk_item" href="' + q.href + '"' + (q.href === '#' ? ' data-soon' : '') + '>' +
      '<span class="qk_ic">' + svg(ICONS[q.ic]) + '</span>' +
      '<span class="qk_txt"><b>' + esc(q.label) + '</b><small>' + esc(q.sub) + '</small></span></a></li>';
  }

  /* ---------- 공고 표 ---------- */
  function bizRow(p) {
    const s = state(p);
    return '<tr class="biz_row" role="row">' +
      '<td class="biz_st" role="cell"><span class="badge bd_' + s.cls + '">' + s.label + '</span></td>' +
      '<td class="biz_fld" role="cell">' + esc(p.field) + '</td>' +
      '<td class="biz_name" role="cell"><a href="#" data-soon>' + esc(p.title) + '</a>' +
        '<small>' + esc(p.amount) + ' · ' + esc(p.target) + ' · ' + p.seats + '팀 선정</small></td>' +
      '<td class="biz_prd txt_num" role="cell"><span class="biz_lbl">접수</span>' + md(p.start) + ' – ' + md(p.end) + '</td>' +
      '<td class="biz_dd" role="cell"><b class="dd dd_' + s.cls + ' txt_num">' + s.text + '</b></td></tr>';
  }
  function initBizTable(chipBox, tbody, limit) {
    const all = sortPrograms(MOCK.programs);
    const keys = [['all', '전체'], ['open', '접수 중'], ['hot', '마감 임박'], ['soon', '접수 예정'], ['end', '마감']];
    const count = k => k === 'all' ? all.length : all.filter(p => state(p).cls === k).length;
    let cur = 'all';
    chipBox.innerHTML = keys.map(([k, t]) =>
      '<button class="chip" type="button" aria-pressed="' + (k === cur) + '" data-chip="' + k + '">' + t + ' <span class="chip_n txt_num">' + count(k) + '</span></button>').join('');
    const skel = '<tr class="biz_row" role="row"><td colspan="5" role="cell"><div class="skel skel_line"></div></td></tr>';
    const items = () => all.filter(p => cur === 'all' || state(p).cls === cur).slice(0, limit || 99);
    const run = load(tbody, items, bizRow, skel.repeat(5), '이 상태의 공고가 없습니다.', msg => '<tr role="row"><td colspan="5" role="cell">' + msg + '</td></tr>');
    chipBox.addEventListener('click', e => {
      const b = e.target.closest('[data-chip]');
      if (!b || b.dataset.chip === cur) return;
      cur = b.dataset.chip;
      chipBox.querySelectorAll('[data-chip]').forEach(x => x.setAttribute('aria-pressed', String(x === b)));
      run();
    });
  }

  /* ---------- 교육과정 카드 ---------- */
  function courseCard(c) {
    const seat = c.left === 0 ? '<p class="crs_seat is_end">모집 마감</p>'
      : '<p class="crs_seat' + (c.left <= 5 ? ' is_few' : '') + '">남은 자리 <b class="txt_num">' + c.left + '</b> / ' + c.cap + '석</p>';
    return '<div class="swiper-slide"><article class="crs">' +
      '<div class="crs_img"><img src="' + imgPath(c.img) + '" alt="" width="560" height="380" loading="lazy"><span class="crs_cat">' + esc(c.cat) + '</span></div>' +
      '<div class="crs_body"><h3 class="crs_tit"><a href="#" data-soon>' + esc(c.title) + '</a></h3>' +
        '<dl class="crs_dl"><div><dt>일정</dt><dd class="txt_num">' + esc(c.period) + '</dd></div><div><dt>장소</dt><dd>' + esc(c.place) + '</dd></div></dl>' +
        seat + '</div></article></div>';
  }
  function initEduCats(list, slider) {
    if (!list || !slider) return;
    const cats = ['전체'].concat(MOCK.courseCats);
    const n = c => c === '전체' ? MOCK.courses.length : MOCK.courses.filter(x => x.cat === c).length;
    list.innerHTML = cats.map((c, i) => '<li><button class="edu_cat" type="button" aria-pressed="' + (i === 0) + '" data-cat="' + esc(c) + '">' +
      '<span>' + esc(c) + '</span><span class="txt_num">' + pad(n(c)) + '</span></button></li>').join('');
    list.addEventListener('click', e => {
      const b = e.target.closest('[data-cat]');
      if (!b || b.getAttribute('aria-pressed') === 'true') return;
      list.querySelectorAll('[data-cat]').forEach(x => x.setAttribute('aria-pressed', String(x === b)));
      const c = b.dataset.cat;
      LISTS.courses.data = c === '전체' ? MOCK.courses : MOCK.courses.filter(x => x.cat === c);
      Kit.loadSlider(slider, LISTS);
    });
  }

  /* ---------- 마감 · 행사 달력 ---------- */
  function calItems(day) {
    const out = [];
    MOCK.programs.forEach(p => {
      if (p.end === day) out.push({ type: 'end', tag: '접수 마감', title: p.title, href: '#biz' });
      if (p.start === day) out.push({ type: 'open', tag: '접수 시작', title: p.title, href: '#biz' });
    });
    MOCK.events.forEach(e => { if (e.date === day) out.push({ type: 'evt', tag: '행사 ' + e.time, title: e.title, href: '#news' }); });
    return out;
  }
  function initDeadCal(box) {
    if (!box) return;
    const t = base();
    const min = new Date(t.getFullYear(), t.getMonth(), 1);
    const max = new Date(t.getFullYear(), t.getMonth() + 2, 1);
    let view = new Date(min);
    // 처음 고른 날: 오늘 이후 일정이 있는 첫날
    let pick = iso(t);
    for (let i = 0; i < 60; i++) { const d = new Date(t.getFullYear(), t.getMonth(), t.getDate() + i); if (calItems(iso(d)).length) { pick = iso(d); break; } }

    box.innerHTML = '<div class="cal_head"><div><p class="cal_lbl">마감 · 행사 달력</p><h2 class="cal_tit" data-cal-tit aria-live="polite"></h2></div>' +
      '<div class="cal_nav"><button class="cal_btn" type="button" data-cal-mv="-1" aria-label="이전 달">' + CHEV_L + '</button>' +
      '<button class="cal_btn" type="button" data-cal-mv="1" aria-label="다음 달">' + CHEV_R + '</button></div></div>' +
      '<table class="cal_tbl"><caption class="blind" data-cal-cap></caption><thead><tr>' +
        WEEK.map((w, i) => '<th scope="col"' + (i === 0 ? ' class="is_sun"' : '') + '>' + w + '</th>').join('') + '</tr></thead><tbody data-cal-body></tbody></table>' +
      '<ul class="cal_lgd"><li><i class="cal_mk mk_end" aria-hidden="true"></i>접수 마감</li><li><i class="cal_mk mk_open" aria-hidden="true"></i>접수 시작</li><li><i class="cal_mk mk_evt" aria-hidden="true"></i>행사</li></ul>' +
      '<div class="cal_pick" data-cal-pick aria-live="polite"></div>';
    const tit = box.querySelector('[data-cal-tit]'), cap = box.querySelector('[data-cal-cap]');
    const body = box.querySelector('[data-cal-body]'), pickBox = box.querySelector('[data-cal-pick]');
    const prev = box.querySelector('[data-cal-mv="-1"]'), next = box.querySelector('[data-cal-mv="1"]');

    function renderPick() {
      const d = parse(pick), items = calItems(pick);
      pickBox.innerHTML = '<p class="cal_ptit">' + mdw(d) + (pick === iso(t) ? ' · 오늘' : '') + '</p>' +
        (items.length ? '<ul class="cal_plist">' + items.map(it => '<li><span class="cal_tag tg_' + it.type + '">' + it.tag + '</span><a href="' + it.href + '">' + esc(it.title) + '</a></li>').join('') + '</ul>'
          : '<p class="cal_none">이날은 마감 · 행사 일정이 없습니다.</p>');
    }
    function render() {
      const y = view.getFullYear(), m = view.getMonth();
      tit.textContent = y + '년 ' + (m + 1) + '월';
      cap.textContent = y + '년 ' + (m + 1) + '월 마감 · 행사 일정. 표시된 날짜를 누르면 아래에 그날 일정이 나옵니다.';
      const first = new Date(y, m, 1).getDay(), last = new Date(y, m + 1, 0).getDate();
      let html = '', cell = 0;
      for (let w = 0; cell < first + last; w++) {
        html += '<tr>';
        for (let i = 0; i < 7; i++, cell++) {
          const day = cell - first + 1;
          if (day < 1 || day > last) { html += '<td></td>'; continue; }
          const key = y + '-' + pad(m + 1) + '-' + pad(day);
          const items = calItems(key);
          const isToday = key === iso(t);
          const cls = (i === 0 ? ' is_sun' : '') + (isToday ? ' is_today' : '');
          if (!items.length) { html += '<td><span class="cal_num' + cls + '">' + day + (isToday ? '<span class="blind"> 오늘</span>' : '') + '</span></td>'; continue; }
          const types = [...new Set(items.map(x => x.type))];
          html += '<td><button class="cal_day' + cls + '" type="button" data-day="' + key + '" aria-pressed="' + (key === pick) + '" aria-label="' + (m + 1) + '월 ' + day + '일' + (isToday ? ' 오늘' : '') + ', 일정 ' + items.length + '건">' +
            '<span class="cal_n">' + day + '</span><span class="cal_mks" aria-hidden="true">' + types.map(x => '<i class="cal_mk mk_' + x + '"></i>').join('') + '</span></button></td>';
        }
        html += '</tr>';
      }
      body.innerHTML = html;
      prev.disabled = view <= min;
      next.disabled = new Date(y, m + 1, 1) > max;
    }
    box.addEventListener('click', e => {
      const mv = e.target.closest('[data-cal-mv]');
      if (mv) { view = new Date(view.getFullYear(), view.getMonth() + Number(mv.dataset.calMv), 1); render(); return; }
      const b = e.target.closest('[data-day]');
      if (!b) return;
      pick = b.dataset.day;
      body.querySelectorAll('[data-day]').forEach(x => x.setAttribute('aria-pressed', String(x === b)));
      renderPick();
    });
    render(); renderPick();
  }

  /* ---------- 공간 예약 현황 ---------- */
  function rsvTable(dayIdx) {
    const d = new Date(base().getFullYear(), base().getMonth(), base().getDate() + dayIdx);
    const now = dayIdx === 0 ? MOCK.nowHour : 0;
    const head = MOCK.hours.map(h => '<th scope="col">' + pad(h) + '</th>').join('');
    const rows = MOCK.spaces.map(s => {
      const booked = s.booked[dayIdx] || [];
      let free = 0;
      const cells = MOCK.hours.map(h => {
        const st = h < now ? 'past' : booked.includes(h) ? 'full' : 'ok';
        if (st === 'ok') free++;
        const txt = { past: '지난 시간', full: '예약됨', ok: '예약 가능' }[st];
        return '<td class="rsv_c st_' + st + '"><span class="blind">' + pad(h) + '시 ' + txt + '</span></td>';
      }).join('');
      const act = free ? '<a class="btn btn_sm btn_line" href="#" data-soon aria-label="' + esc(s.name) + ' 예약하기">예약</a>' : '<span class="rsv_end">마감</span>';
      return '<tr><th scope="row" class="rsv_name"><b>' + esc(s.name) + '</b><small>' + esc(s.floor) + ' · ' + esc(s.cap) + ' · 빈 시간 ' + free + '</small></th>' + cells + '<td class="rsv_act">' + act + '</td></tr>';
    }).join('');
    return '<div class="rsv_scrl" tabindex="0" role="region" aria-label="공간별 시간대 예약 현황 (옆으로 밀어 보기)">' +
      '<table class="rsv_tbl"><caption class="blind">' + mdw(d) + ' 공간별 시간대 예약 현황 — 09시부터 21시까지 1시간 단위</caption>' +
      '<colgroup><col class="w_20"><col span="12"><col class="w_10"></colgroup>' +
      '<thead><tr><th scope="col">공간</th>' + head + '<th scope="col"><span class="blind">예약</span></th></tr></thead><tbody>' + rows + '</tbody></table></div>' +
      '<ul class="rsv_lgd"><li><i class="rsv_mk st_ok" aria-hidden="true"></i>예약 가능</li><li><i class="rsv_mk st_full" aria-hidden="true"></i>예약됨</li><li><i class="rsv_mk st_past" aria-hidden="true"></i>지난 시간</li>' +
      '<li class="rsv_rule">예약은 2주 전부터 · 1시간 단위 · 하루 최대 4시간</li></ul>';
  }
  function initRsv(tabBox, panel) {
    if (!tabBox || !panel) return;
    const t = base();
    tabBox.innerHTML = [0, 1, 2].map(i => {
      const d = new Date(t.getFullYear(), t.getMonth(), t.getDate() + i);
      return '<button class="rsv_day" type="button" role="tab" id="rsv-d' + i + '" aria-controls="' + panel.id + '" aria-selected="' + (i === 0) + '"' + (i ? ' tabindex="-1"' : '') + ' data-rday="' + i + '">' +
        '<span>' + (i === 0 ? '오늘' : WEEK[d.getDay()] + '요일') + '</span><b class="txt_num">' + pad(d.getMonth() + 1) + '.' + pad(d.getDate()) + '</b></button>';
    }).join('');
    const show = i => {
      panel.setAttribute('aria-labelledby', 'rsv-d' + i);
      panel.innerHTML = rsvTable(i);
      panel.classList.remove('tab_in'); void panel.offsetWidth; panel.classList.add('tab_in');
    };
    bindTabs([...tabBox.querySelectorAll('[role="tab"]')], b => show(Number(b.dataset.rday)));
    show(0);
  }

  /* ---------- 소식 ---------- */
  function noticeItem(n) {
    return '<li class="ntc_item"><a href="#" data-soon>' + (n.pin ? '<span class="ntc_pin">중요</span>' : '') +
      '<span class="ntc_txt">' + esc(n.title) + '</span><span class="ntc_date txt_num">' + Kit.formatDate(n.date) + '</span></a></li>';
  }
  function fileItem(f) {
    return '<li class="ntc_item is_file"><a href="#" data-soon><span class="ntc_txt">' + esc(f.title) + '</span><span class="ntc_date txt_num">' + Kit.formatDate(f.date) + '</span></a>' +
      '<a class="file" href="#" data-soon><span class="file_ic">' + DOWN + '</span><span class="file_name">' + esc(f.file) + '</span><span class="file_size txt_num">' + esc(f.size) + '</span></a></li>';
  }
  function eventItem(e) {
    const d = parse(e.date);
    return '<li class="evt_item"><p class="evt_date"><b class="txt_num">' + pad(d.getDate()) + '</b><span>' + (d.getMonth() + 1) + '월 · ' + WEEK[d.getDay()] + '</span></p>' +
      '<div class="evt_body"><a class="evt_name" href="#" data-soon>' + esc(e.title) + '</a>' +
      '<p class="evt_meta"><span class="txt_num">' + e.time + '</span><span>' + esc(e.place) + '</span><span>' + esc(e.seats) + '</span></p></div></li>';
  }

  /* ---------- 관련기관 두 줄 흐름 ---------- */
  function initOrgFlow(box) {
    const org = box && box.closest('.org');
    if (!org) return;
    const half = Math.ceil(MOCK.orgs.length / 2);
    const rows = [MOCK.orgs.slice(0, half), MOCK.orgs.slice(half)];
    const list = (names, copy) => '<ul class="org_list"' + (copy ? ' aria-hidden="true" inert' : '') + '>' +
      names.map(n => '<li><a class="org_item" href="#" data-soon>' + esc(n) + '</a></li>').join('') + '</ul>';
    box.querySelectorAll('[data-org-row]').forEach(r => {
      const names = rows[Number(r.dataset.orgRow)] || [];
      r.innerHTML = '<div class="org_track">' + list(names) + list(names, true) + '</div>';
    });
    const btn = org.querySelector('[data-org-toggle]');
    const set = p => {
      org.classList.toggle('is_pause', p);
      btn.setAttribute('aria-pressed', String(p));
      btn.setAttribute('aria-label', p ? '관련기관 흐름 재생' : '관련기관 흐름 정지');
    };
    btn.addEventListener('click', () => set(!org.classList.contains('is_pause')));
    set(Kit.reduced);
  }

  /* 감싼 요소 하나로 부르기 (컴포넌트 모음 data-ui-init) */
  const initTabBox = el => Kit.initTabs(el);
  const initBizBox = box => initBizTable(box.querySelector('[data-biz-chips]'), box.querySelector('[data-biz]'));
  const initEduBox = box => initEduCats(box.querySelector('.edu_cats'), box.querySelector('.slider'));
  const initRsvBox = box => initRsv(box.querySelector('[role="tablist"]'), box.querySelector('[role="tabpanel"]'));

  const LISTS = {
    courses: { render: courseCard, empty: '이 분야에 모집 중인 과정이 없습니다.', view: { 0: 1, 641: 2, 1281: 3 } }
  };

  /* ---------- 자동 실행 ---------- */
  document.addEventListener('DOMContentLoaded', () => {
    const menuBtn = document.querySelector('.hd_menu'), nav = document.querySelector('.nav');
    if (menuBtn && nav) {
      nav.addEventListener('click', e => {
        if (e.target === nav || e.target.closest('[data-nav-close]')) { menuBtn.click(); menuBtn.focus(); }
      });
    }
    document.querySelectorAll('[data-srch]').forEach(f => f.addEventListener('submit', e => {
      e.preventDefault();
      const q = f.querySelector('input').value.trim();
      App.toast(q ? '"' + q + '" 검색 결과 화면은 준비 중이에요' : '찾을 말을 입력해 주세요');
    }));
    initOrgFlow(document.querySelector('[data-org-flow]'));
  });

  window.UI = { state, sortPrograms, load, quickItem, bizRow, initBizTable, courseCard, initEduCats, initDeadCal, rsvTable, initRsv, noticeItem, fileItem, eventItem, initOrgFlow, initTabBox, initBizBox, initEduBox, initRsvBox, LISTS };
})();

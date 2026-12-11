/* ==========================================================
   js/sian_11/ui.js — 시안 11(온누리청년정책센터) 재사용 화면 조각 (window.UI)
   메인뿐 아니라 정책 목록 · 지원사업 · 청년공간 화면에서도 그대로 불러 쓴다.
   스타일은 css/sian_11/components.css 의 같은 이름 블록.

   UI.state(마감일)              { cls, text } 마감 · D-n · 접수 중
   UI.match(정책, 조건)          맞춤 찾기 조건(age · region · fields)에 맞는지
   UI.policyRow(정책)            분야별 정책 표 한 줄 <tr>
   UI.dueItem(정책)              이번 주 마감 목록 한 줄 <li>
   UI.programCard(사업)          지원사업 카드 (슬라이드 한 칸)
   UI.postItem(글)               게시판 한 줄 (공지 · 행사 · 자료)
   UI.initSpaces(thead, tbody)   청년공간 시간대 예약 표 (UI.initSpaceBox(감싼 요소)도 같음)
   UI.initCalendar(요소)         정책 달력 (한 달 표 + 표시한 날 목록)
   UI.LISTS                      카드 슬라이드 설정 → Kit.initSliders(UI.LISTS)
   (자동 실행) 전체 메뉴 닫기 버튼 · 통합검색 · 관련 사이트 이동
   ========================================================== */
(function () {
  'use strict';
  const { pad, esc, ICON } = Kit;
  const DAY = 86400000;
  const parse = s => { const [y, m, d] = s.split('-').map(Number); return new Date(y, m - 1, d); };
  const base = () => parse(MOCK.today);
  const md = s => { const d = parse(s); return pad(d.getMonth() + 1) + '.' + pad(d.getDate()); };
  const FCLS = { job: 'job', house: 'hus', startup: 'biz', money: 'fin', culture: 'cul' };   // 분야 값 → 짧은 클래스 이름표
  const fieldName = id => ((MOCK.fields || []).find(f => f.id === id) || {}).name || '';
  const regionName = id => ((MOCK.regions || []).find(r => r.id === id) || {}).name || '';

  /* ---------- 상태: 마감 · D-n(7일 이내) · 접수 중 ---------- */
  function state(end) {
    const left = Math.round((parse(end) - base()) / DAY);
    if (left < 0) return { cls: 'end', text: '마감', left };
    if (left <= 7) return { cls: 'hot', text: left === 0 ? 'D-day' : 'D-' + left, left };
    return { cls: 'open', text: '접수 중', left };
  }
  const badge = end => { const s = state(end); return '<span class="bdg bdg_' + s.cls + '">' + s.text + '</span>'; };

  /* ---------- 맞춤 조건 ---------- */
  function match(p, cond) {
    if (!cond) return true;
    if (cond.age && (cond.age < p.ages[0] || cond.age > p.ages[1])) return false;
    if (cond.region && p.region !== 'all' && p.region !== cond.region) return false;
    if (!cond.region && p.region !== 'all') return false;
    if (cond.fields && cond.fields.length && cond.fields.indexOf(p.field) < 0) return false;
    return state(p.end).left >= 0;
  }

  /* ---------- 조각 ---------- */
  function policyRow(p) {
    const reg = p.region === 'all' ? '' : ' · ' + regionName(p.region) + ' 거주';
    return '<tr>' +
      '<td class="ptbl_tit"><span class="fdot fd_' + FCLS[p.field] + '">' + esc(fieldName(p.field)) + '</span>' +
        '<a href="#" data-soon>' + esc(p.title) + '</a><small>' + esc(p.org) + '</small></td>' +
      '<td class="txt_num">만 ' + p.ages[0] + '–' + p.ages[1] + '세' + esc(reg) + '</td>' +
      '<td>' + esc(p.support) + '</td>' +
      '<td class="txt_num">' + md(p.start) + ' – ' + md(p.end) + '</td>' +
      '<td>' + badge(p.end) + '</td></tr>';
  }

  function dueItem(p) {
    const s = state(p.end);
    return '<li class="due_item"><a href="#" data-soon>' +
      '<span class="due_dd txt_num">' + s.text + '</span>' +
      '<span class="due_txt"><b>' + esc(p.title) + '</b><small>' + esc(fieldName(p.field)) + ' · ' + md(p.end) + ' 18:00 마감</small></span></a></li>';
  }

  function programCard(p) {
    const s = state(p.end);
    const rate = p.applied / p.seats;
    const comp = rate >= 1 ? '경쟁 ' + rate.toFixed(1) + ' : 1' : '모집 ' + p.seats + '명 중 ' + p.applied + '명 신청';
    return '<div class="swiper-slide"><article class="pcard">' +
      '<div class="pcard_top"><span class="fdot fd_' + FCLS[p.field] + '">' + esc(fieldName(p.field)) + '</span>' + badge(p.end) + '</div>' +
      '<h3 class="pcard_tit"><a href="#" data-soon>' + esc(p.title) + '</a></h3>' +
      '<p class="pcard_amt">' + esc(p.amount) + '</p>' +
      '<dl class="pcard_dl"><div><dt>대상</dt><dd>' + esc(p.target) + '</dd></div>' +
        '<div><dt>마감</dt><dd class="txt_num">' + md(p.end) + ' 18:00' + (s.left >= 0 ? ' (' + s.left + '일 남음)' : '') + '</dd></div></dl>' +
      '<p class="pcard_bar"><span data-w="' + Math.min(100, Math.round(rate * 100)) + '"></span></p>' +
      '<p class="pcard_cmp txt_num">' + comp + '</p>' +
    '</article></div>';
  }

  function postItem(it) {
    let meta = '<span class="txt_num">' + Kit.formatDate(it.date) + '</span>';
    let lead = it.pin ? '<span class="post_pin">고정</span>' : '';
    if (it.place) { lead = '<span class="post_kind">' + esc(it.kind) + '</span>'; meta = '<span class="txt_num">' + Kit.formatDate(it.date) + '</span><span>' + esc(it.place) + '</span>'; }
    if (it.file) meta += '<span class="post_file">' + esc(it.file) + '</span>';
    return '<li class="post"><a href="#" data-soon>' + lead + '<span class="post_tit">' + esc(it.title) + '</span></a><p class="post_meta">' + meta + '</p></li>';
  }

  /* ---------- 청년공간 예약 표 ---------- */
  const SLOT = { ok: '가능', few: '1자리', end: '마감' };
  function initSpaces(head, body) {
    if (!head || !body) return;
    head.innerHTML = '<tr><th scope="col">공간</th>' + MOCK.slotTimes.map(t => '<th scope="col" class="txt_num">' + t + '</th>').join('') + '</tr>';
    body.innerHTML = MOCK.spaces.map(() => '<tr class="stbl_skel"><td colspan="' + (MOCK.slotTimes.length + 1) + '"><div class="skel skel_row"></div></td></tr>').slice(0, 4).join('');
    if (Kit.forcedState === 'loading') return;
    App.fakeFetch(MOCK.spaces, 500).then(list => {
      body.setAttribute('aria-busy', 'false');
      if (Kit.forcedState === 'error' || Kit.forcedState === 'empty' || !list.length) {
        body.innerHTML = '<tr><td colspan="' + (MOCK.slotTimes.length + 1) + '">' + Kit.stateMessage(Kit.forcedState === 'error', '오늘 운영하는 공간이 없습니다.') + '</td></tr>';
        return;
      }
      body.innerHTML = list.map(s => '<tr><th scope="row"><b>' + esc(s.name) + '</b><small>' + esc(s.floor) + ' · ' + esc(s.cap) + '</small></th>' +
        s.slots.map((st, i) => '<td>' + (st === 'end'
          ? '<span class="slot slot_end">마감</span>'
          : '<a class="slot slot_' + st + '" href="#" data-soon aria-label="' + esc(s.name) + ' ' + MOCK.slotTimes[i] + ' ' + SLOT[st] + ', 예약하기">' + SLOT[st] + '</a>') + '</td>').join('') + '</tr>').join('');
    });
  }

  // 표 하나를 감싼 요소로 부르기 (컴포넌트 모음 data-ui-init)
  const initSpaceBox = box => initSpaces(box.querySelector('thead'), box.querySelector('tbody'));

  /* ---------- 정책 달력 ---------- */
  function initCalendar(box) {
    if (!box) return;
    const c = MOCK.calendar, today = base();
    const first = new Date(c.year, c.month - 1, 1), days = new Date(c.year, c.month, 0).getDate();
    let cells = [], html = '';
    for (let i = 0; i < first.getDay(); i++) cells.push('<td></td>');
    for (let d = 1; d <= days; d++) {
      const mark = c.marks[d], isToday = d === today.getDate() && c.month === today.getMonth() + 1;
      cells.push('<td' + (isToday ? ' class="is_today" aria-current="date"' : '') + '><span class="txt_num' + (mark ? ' is_mark' : '') + '">' + d + '</span>' +
        (mark ? '<span class="blind"> ' + esc(mark) + '</span>' : '') + '</td>');
    }
    while (cells.length % 7) cells.push('<td></td>');
    for (let i = 0; i < cells.length; i += 7) html += '<tr>' + cells.slice(i, i + 7).join('') + '</tr>';
    const week = ['일', '월', '화', '수', '목', '금', '토'];
    box.innerHTML = '<p class="cal_mon txt_num">' + c.year + '. ' + pad(c.month) + '</p>' +
      '<table class="cal_tbl"><caption class="blind">' + c.year + '년 ' + c.month + '월 정책 달력. 점이 있는 날은 마감 또는 행사가 있습니다.</caption>' +
      '<thead><tr>' + week.map(w => '<th scope="col">' + w + '</th>').join('') + '</tr></thead><tbody>' + html + '</tbody></table>' +
      '<ul class="cal_list">' + Object.keys(c.marks).map(d => '<li><b class="txt_num">' + pad(c.month) + '.' + pad(d) + '</b><span>' + esc(c.marks[d]) + '</span></li>').join('') + '</ul>';
  }

  /* ---------- 분야 세로 탭 (탭 여러 개가 표 하나를 바꿈) ----------
     tabs: [{ id, name, count }] · onChange(id) */
  function initFieldTabs(list, tabs, onChange) {
    list.innerHTML = tabs.map((t, i) =>
      '<button class="ftab" type="button" role="tab" id="ftab-' + t.id + '" aria-controls="pol-panel" aria-selected="' + (i === 0) + '"' + (i ? ' tabindex="-1"' : '') + ' data-id="' + t.id + '">' +
      '<span>' + esc(t.name) + '</span><b class="txt_num" data-fcnt>' + t.count + '</b></button>').join('');
    const btns = [...list.querySelectorAll('.ftab')];
    const panel = document.getElementById('pol-panel');
    const select = (b, focus) => {
      btns.forEach(x => { const on = x === b; x.setAttribute('aria-selected', String(on)); x.tabIndex = on ? 0 : -1; });
      if (panel) panel.setAttribute('aria-labelledby', b.id);
      if (focus) b.focus();
      onChange(b.dataset.id);
    };
    btns.forEach((b, i) => {
      b.addEventListener('click', () => select(b, false));
      b.addEventListener('keydown', e => {
        const dir = { ArrowDown: 1, ArrowRight: 1, ArrowUp: -1, ArrowLeft: -1 }[e.key];
        if (e.key === 'Home') { e.preventDefault(); select(btns[0], true); }
        else if (e.key === 'End') { e.preventDefault(); select(btns[btns.length - 1], true); }
        else if (dir) { e.preventDefault(); select(btns[(i + dir + btns.length) % btns.length], true); }
      });
    });
    if (panel && btns[0]) panel.setAttribute('aria-labelledby', btns[0].id);
  }

  /* ---------- 카드 슬라이드 ---------- */
  const LISTS = {
    programs: { render: programCard, empty: '지금 모집 중인 지원사업이 없습니다.', view: { 0: 1, 640: 2, 1025: 3 } }
  };

  /* ---------- 자동 실행 ---------- */
  document.addEventListener('DOMContentLoaded', () => {
    // 전체 메뉴: 서랍 안 닫기 버튼 · 어두운 바깥 누르면 닫기
    const menuBtn = document.querySelector('.hd_menu'), nav = document.querySelector('.nav');
    if (menuBtn && nav) {
      nav.addEventListener('click', e => {
        if (e.target === nav || e.target.closest('[data-nav-close]')) { menuBtn.click(); menuBtn.focus(); }
      });
    }
    // 통합검색: 결과 화면 준비 전이라 안내만
    document.querySelectorAll('[data-srch]').forEach(f => f.addEventListener('submit', e => {
      e.preventDefault();
      const q = f.querySelector('input').value.trim();
      App.toast(q ? '"' + q + '" 검색 결과 화면은 준비 중이에요' : '검색어를 입력해 주세요');
    }));
    // 관련 사이트 이동
    document.querySelectorAll('[data-site-go]').forEach(f => f.addEventListener('submit', e => {
      e.preventDefault();
      const sel = f.querySelector('select');
      App.toast(sel.value ? sel.value + '(으)로 이동합니다 (시안)' : '이동할 사이트를 골라 주세요');
    }));
    // 카드 막대 길이 (data-w → --w)
    new MutationObserver(() => document.querySelectorAll('[data-w]').forEach(b => b.style.setProperty('--w', b.dataset.w + '%')))
      .observe(document.body, { childList: true, subtree: true });
  });

  window.UI = { state, match, fieldName, policyRow, dueItem, programCard, postItem, initSpaces, initSpaceBox, initCalendar, initFieldTabs, LISTS, ARROW: ICON.arrow16 };
})();

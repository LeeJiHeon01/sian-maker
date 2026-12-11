/* ==========================================================
   js/sian_15/ui.js — 시안 15(한빛시 생활문화재단 · 와인 막 문화 월보) 재사용 화면 조각 (window.UI)
   스타일은 css/sian_15/components.css 의 같은 이름 블록.

   UI.center(키)                       센터 { name, short, … }
   UI.showState(공연)                  { cls: ok|few|end, label, text } 예매 중 · 마감 임박 · 매진/예매 마감
   UI.showRow(공연)                    큰 날짜 숫자 줄 한 칸
   UI.initChips(묶음, 항목, onChange)   거르기 칩 (aria-pressed, 칩 옆 개수)
   UI.initCover(목록, 공연들)           표지 "이달의 무대" — 올리거나 포커스하면 표지 사진이 바뀜
   UI.initCal(감싼 요소)                월 달력 + 고른 날 행사 (화살표 키로 날짜 이동)
   UI.exhiMain · UI.exhiItem(전시)      대표 전시(사진 + 겹친 글 상자) · 작은 전시 줄
   UI.courseRow(강좌) · UI.coursePv(강좌) · UI.initCourse(목록, 미리보기)
   UI.magCard(글, 순서) · UI.renderMag(감싼 요소, 글들)   매거진 모자이크
   UI.reviewSlide(후기)                 큰 인용 한 장 (슬라이드)
   UI.rentRow(센터) · UI.noticeRow(공지)
   UI.load(요소, 항목, 그리기, 스켈레톤, 빈문구)   스켈레톤 → 지연 → 순서대로 나타남 / 빈 · 오류
   UI.LISTS                             슬라이드 설정 → Kit.initSliders(UI.LISTS)
   (자동 실행) 헤더 날짜 · 전체 메뉴 닫기 · 통합검색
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
  const ARW = '<i class="bx bx-right-arrow-alt" aria-hidden="true"></i>';

  const center = key => MOCK.centers.find(c => c.key === key) || MOCK.centers[0];
  const fieldName = key => (MOCK.fields.find(f => f.key === key) || { name: '' }).name;

  /* ---------- 목록 하나 불러오기 ---------- */
  function load(el, items, render, skel, empty) {
    if (!el) return;
    const run = () => {
      el.innerHTML = skel;
      el.setAttribute('aria-busy', 'true');
      el.classList.remove('is_ready', 'is_shown');
      if (Kit.forcedState === 'loading') return;
      App.fakeFetch(items, 400 + Math.random() * 300).then(list => {
        el.setAttribute('aria-busy', 'false');
        if (Kit.forcedState === 'error' || Kit.forcedState === 'empty' || !list.length) {
          el.innerHTML = (el.tagName === 'UL' || el.tagName === 'OL' ? '<li class="st_li">' : '<div class="st_li">') +
            Kit.stateMessage(Kit.forcedState === 'error', empty) + (el.tagName === 'UL' || el.tagName === 'OL' ? '</li>' : '</div>');
          return;
        }
        el.innerHTML = typeof render === 'function' ? list.map(render).join('') : render.all(list);
        el.classList.add('is_ready');
        requestAnimationFrame(() => requestAnimationFrame(() => el.classList.add('is_shown')));
        if (render.after) render.after(el, list);
      });
    };
    if (!el._retry) {
      el._retry = true;
      el.addEventListener('click', e => { if (e.target.closest('[data-retry]')) run(); });
    }
    run();
  }

  /* ---------- 공연 예매 상태 ---------- */
  function showState(s) {
    const close = dayDiff(s.close);
    if (s.left === 0) return { cls: 'end', label: '매진', text: '매진' };
    if (close < 0) return { cls: 'end', label: '예매 마감', text: '예매 마감' };
    if (close <= 3 || s.left <= 15) {
      return { cls: 'few', label: '마감 임박', text: close <= 3 ? (close === 0 ? '오늘 마감' : 'D-' + close) : '잔여 ' + s.left + '석' };
    }
    return { cls: 'ok', label: '예매 중', text: md(s.close) + '까지' };
  }
  const badge = st => '<p class="bdg bdg_' + st.cls + '"><span class="bdg_mk" aria-hidden="true"></span>' + st.label +
    (st.text !== st.label ? '<span class="bdg_txt txt_num">' + st.text + '</span>' : '') + '</p>';

  function showRow(s) {
    const d = parse(s.date), st = showState(s), c = center(s.center);
    const act = st.cls === 'end'
      ? '<a class="btn btn_sm btn_line" href="#" data-soon>취소표 알림 받기</a>'
      : '<a class="btn btn_sm btn_pri" href="#" data-soon>예매하기' + ARW + '</a>';
    return '<li class="shw_row st_' + st.cls + '">' +
      '<p class="shw_date"><b class="txt_num">' + pad(d.getDate()) + '</b><span class="shw_md"><span>' + (d.getMonth() + 1) + '월</span><span>' + WEEK[d.getDay()] + '요일</span></span></p>' +
      '<div class="shw_body"><p class="shw_gen">' + esc(s.genre) + ' · ' + esc(c.name) + '</p>' +
        '<h3 class="shw_tit"><a href="#" data-soon>' + esc(s.title) + '</a></h3>' +
        '<p class="shw_meta">' + esc(s.time) + ' · ' + esc(s.place) + ' · ' + esc(s.price) + '</p></div>' +
      '<div class="shw_act">' + badge(st) +
        '<p class="shw_seat txt_num">' + (s.left ? '잔여 ' + s.left + '석 / ' + s.seats + '석' : '전 ' + s.seats + '석 매진') + '</p>' + act + '</div></li>';
  }

  /* ---------- 거르기 칩 ---------- */
  function initChips(box, items, onChange) {
    if (!box) return;
    box.innerHTML = items.map((it, i) => '<button class="chip" type="button" aria-pressed="' + (i === 0) + '" data-key="' + it.key + '">' +
      esc(it.label) + '<span class="chip_cnt txt_num">' + it.count + '</span></button>').join('');
    box.addEventListener('click', e => {
      const b = e.target.closest('.chip');
      if (!b || b.getAttribute('aria-pressed') === 'true') return;
      box.querySelectorAll('.chip').forEach(x => x.setAttribute('aria-pressed', String(x === b)));
      onChange(b.dataset.key);
    });
  }

  /* ---------- 표지: 이달의 무대 ---------- */
  function initCover(list, shows) {
    if (!list) return;
    const img = document.querySelector('[data-cover-img]');
    const dateEl = document.querySelector('[data-cover-date]'), metaEl = document.querySelector('[data-cover-meta]');
    list.innerHTML = shows.map((s, i) => '<li class="cov_item' + (i === 0 ? ' is_cur' : '') + '" data-i="' + i + '">' +
      '<a class="cov_a" href="#shows"><span class="cov_no txt_num">' + pad(i + 1) + '</span>' +
      '<span class="cov_txt"><b class="cov_tit">' + esc(s.title) + '</b><span class="cov_meta txt_num">' + md(s.date) + ' ' + WEEK[parse(s.date).getDay()] + ' · ' + esc(center(s.center).short) + ' · ' + showState(s).label + '</span></span></a></li>').join('');
    list.setAttribute('aria-busy', 'false');
    const pick = li => {
      if (!li || li.classList.contains('is_cur')) return;
      const s = shows[Number(li.dataset.i)];
      list.querySelectorAll('.cov_item').forEach(x => x.classList.toggle('is_cur', x === li));
      img.classList.add('is_swap');
      setTimeout(() => {
        img.src = imgPath(s.img);
        dateEl.textContent = md(s.date);
        metaEl.textContent = s.genre + ' · ' + center(s.center).name;
        img.classList.remove('is_swap');
      }, Kit.reduced ? 0 : 220);
    };
    list.addEventListener('mouseover', e => pick(e.target.closest('.cov_item')));
    list.addEventListener('focusin', e => pick(e.target.closest('.cov_item')));
    pick(list.firstElementChild);
  }

  /* ---------- 행사 달력 ---------- */
  const TYPE = { show: '공연', exhi: '전시', class: '강좌', event: '행사' };
  function initCal(box) {
    if (!box) return;
    const byDate = {};
    MOCK.events.forEach(ev => { (byDate[ev.date] = byDate[ev.date] || []).push(ev); });
    const MIN = new Date(2026, 10, 1), MAX = new Date(2027, 0, 1);
    let month = new Date(2026, 11, 1), sel = '2026-12-06';

    box.innerHTML = '<div class="cal_main"><div class="cal_top"><h3 class="cal_mon txt_num" aria-live="polite"></h3>' +
      '<div class="cal_nav"><button class="sl_btn" type="button" data-cal-prev aria-label="이전 달"><i class="bx bx-chevron-left" aria-hidden="true"></i></button>' +
      '<button class="sl_btn" type="button" data-cal-next aria-label="다음 달"><i class="bx bx-chevron-right" aria-hidden="true"></i></button></div></div>' +
      '<table class="cal_tbl"><caption class="blind"></caption><thead><tr>' + WEEK.map(w => '<th scope="col" abbr="' + w + '요일">' + w + '</th>').join('') + '</tr></thead><tbody></tbody></table>' +
      '<ul class="cal_lgd">' + Object.keys(TYPE).map(k => '<li><span class="cal_mk mk_' + k + '" aria-hidden="true"></span>' + TYPE[k] + '</li>').join('') + '</ul></div>' +
      '<div class="cal_side"><p class="cal_date" aria-live="polite"></p><ul class="cal_list"></ul></div>';
    const tbody = box.querySelector('tbody'), title = box.querySelector('.cal_mon'), cap = box.querySelector('caption');
    const side = box.querySelector('.cal_list'), sideDate = box.querySelector('.cal_date');

    const drawSide = () => {
      const d = parse(sel), list = (byDate[sel] || []).slice().sort((a, b) => a.time.localeCompare(b.time));
      sideDate.innerHTML = '<b class="txt_num">' + (d.getMonth() + 1) + '.' + pad(d.getDate()) + '</b>' + WEEK[d.getDay()] + '요일 · 행사 ' + list.length + '건';
      side.innerHTML = list.length ? list.map(ev => '<li class="cal_item"><span class="cal_type"><span class="cal_mk mk_' + ev.type + '" aria-hidden="true"></span>' + TYPE[ev.type] + '</span>' +
        '<a class="cal_tit" href="#" data-soon>' + esc(ev.title) + '</a><span class="cal_meta txt_num">' + esc(ev.time) + ' · ' + esc(center(ev.center).name) + '</span></li>').join('')
        : '<li class="cal_none">이 날은 예정된 행사가 없습니다. 점이 있는 날짜를 골라 보세요.</li>';
    };
    const draw = focus => {
      const y = month.getFullYear(), m = month.getMonth();
      title.textContent = y + '. ' + pad(m + 1);
      cap.textContent = y + '년 ' + (m + 1) + '월 행사 달력';
      const first = new Date(y, m, 1).getDay(), last = new Date(y, m + 1, 0).getDate();
      if (parse(sel).getMonth() !== m) sel = iso(new Date(y, m, 1));
      let html = '<tr>', cell = 0;
      for (let i = 0; i < first; i++, cell++) html += '<td></td>';
      for (let d = 1; d <= last; d++, cell++) {
        if (cell && cell % 7 === 0) html += '</tr><tr>';
        const key = iso(new Date(y, m, d)), evs = byDate[key] || [], on = key === sel, today = key === MOCK.today;
        const kinds = [...new Set(evs.map(ev => ev.type))];
        html += '<td><button class="cal_day' + (today ? ' is_today' : '') + (evs.length ? ' is_has' : '') + '" type="button" data-date="' + key + '" aria-pressed="' + on + '" tabindex="' + (on ? 0 : -1) + '"' +
          ' aria-label="' + (m + 1) + '월 ' + d + '일 ' + WEEK[(first + d - 1) % 7] + '요일' + (today ? ', 오늘' : '') + (evs.length ? ', 행사 ' + evs.length + '건' : '') + '">' +
          '<span class="txt_num">' + d + '</span><span class="cal_mks" aria-hidden="true">' + kinds.map(k => '<span class="cal_mk mk_' + k + '"></span>').join('') + '</span></button></td>';
      }
      while (cell % 7) { html += '<td></td>'; cell++; }
      tbody.innerHTML = html + '</tr>';
      box.querySelector('[data-cal-prev]').disabled = month <= MIN;
      box.querySelector('[data-cal-next]').disabled = month >= MAX;
      drawSide();
      if (focus) tbody.querySelector('[aria-pressed="true"]').focus();
    };
    const select = (key, focus) => {
      const d = parse(key);
      if (d < MIN || d >= new Date(2027, 1, 1)) return;
      sel = key;
      if (d.getMonth() !== month.getMonth() || d.getFullYear() !== month.getFullYear()) { month = new Date(d.getFullYear(), d.getMonth(), 1); draw(focus); return; }
      tbody.querySelectorAll('.cal_day').forEach(b => { const on = b.dataset.date === key; b.setAttribute('aria-pressed', String(on)); b.tabIndex = on ? 0 : -1; });
      if (focus) tbody.querySelector('[aria-pressed="true"]').focus();
      drawSide();
    };
    box.addEventListener('click', e => {
      const day = e.target.closest('.cal_day');
      if (day) { select(day.dataset.date); return; }
      if (e.target.closest('[data-cal-prev]')) { month = new Date(month.getFullYear(), month.getMonth() - 1, 1); draw(); }
      if (e.target.closest('[data-cal-next]')) { month = new Date(month.getFullYear(), month.getMonth() + 1, 1); draw(); }
    });
    tbody.addEventListener('keydown', e => {
      const day = e.target.closest('.cal_day');
      const step = { ArrowLeft: -1, ArrowRight: 1, ArrowUp: -7, ArrowDown: 7 }[e.key];
      if (!day || !step) return;
      e.preventDefault();
      const d = parse(day.dataset.date);
      select(iso(new Date(d.getFullYear(), d.getMonth(), d.getDate() + step)), true);
    });
    draw();
  }

  /* ---------- 전시 ---------- */
  function exhiState(e) {
    const s = dayDiff(e.start), end = dayDiff(e.end);
    if (s > 0) return { cls: 'soon', text: md(e.start) + ' 개막' };
    if (end < 0) return { cls: 'end', text: '전시 종료' };
    return { cls: 'on', text: '전시 중 · ' + (end === 0 ? '오늘까지' : md(e.end) + '까지') };
  }
  function exhiMain(e) {
    const st = exhiState(e), c = center(e.center);
    return '<article class="exh_main">' +
      '<div class="exh_pic"><img src="' + imgPath(e.img) + '" alt="" width="1400" height="934" loading="lazy"></div>' +
      '<div class="exh_box"><p class="exh_st st_' + st.cls + ' txt_num">' + st.text + '</p>' +
        '<h3 class="exh_tit">' + esc(e.title) + '</h3>' +
        '<p class="exh_desc">' + esc(e.desc) + '</p>' +
        '<dl class="exh_dl"><div><dt>기간</dt><dd class="txt_num">' + Kit.formatDate(e.start) + ' – ' + md(e.end) + '</dd></div>' +
        '<div><dt>장소</dt><dd>' + esc(c.name) + ' ' + esc(e.place) + '</dd></div><div><dt>관람</dt><dd>무료 · 월요일 휴관</dd></div></dl>' +
        '<a class="btn btn_pri" href="#" data-soon>전시 자세히 보기' + ARW + '</a></div></article>';
  }
  function exhiItem(e) {
    const st = exhiState(e);
    return '<li class="exh_item"><a class="exh_a" href="#" data-soon>' +
      '<span class="exh_thumb"><img src="' + imgPath(e.img) + '" alt="" width="400" height="300" loading="lazy"></span>' +
      '<span class="exh_txt"><span class="exh_st st_' + st.cls + ' txt_num">' + st.text + '</span>' +
      '<b class="exh_tit">' + esc(e.title) + '</b><span class="exh_meta">' + esc(center(e.center).short) + ' · ' + esc(e.place) + ' · ' + esc(e.desc) + '</span></span></a></li>';
  }
  const exhiAll = { all: list => exhiMain(list[0]) + '<ul class="exh_more">' + list.slice(1).map(exhiItem).join('') + '</ul>' };

  /* ---------- 문화강좌: 줄 목록 + 미리보기 ---------- */
  const seatText = c => c.left === 0 ? '정원 마감' : c.left + '석 남음';
  function courseRow(c) {
    return '<li class="crs_row"><a class="crs_a" href="#" data-soon data-crs-id="' + c.id + '">' +
      '<span class="crs_fld">' + esc(fieldName(c.field)) + '</span>' +
      '<b class="crs_tit">' + esc(c.title) + '</b>' +
      '<span class="crs_when txt_num">' + esc(c.day) + ' ' + esc(c.time.split('–')[0]) + ' · ' + esc(center(c.center).short) + '</span>' +
      '<span class="crs_seat txt_num' + (c.left === 0 ? ' is_end' : c.left <= 5 ? ' is_few' : '') + '">' + seatText(c) + '</span></a></li>';
  }
  function coursePv(c) {
    const act = c.left === 0
      ? '<a class="btn btn_line" href="#" data-soon>대기자로 신청하기</a>'
      : '<a class="btn btn_pri" href="#" data-soon>수강 신청하기' + ARW + '</a>';
    return '<div class="crs_pvimg rt_16x9"><img src="' + imgPath(c.img) + '" alt="" width="800" height="600" loading="lazy"></div>' +
      '<p class="crs_pvfld">' + esc(fieldName(c.field)) + ' · ' + esc(center(c.center).name) + '</p>' +
      '<h3 class="crs_pvtit">' + esc(c.title) + '</h3>' +
      '<dl class="crs_dl"><div><dt>강사</dt><dd>' + esc(c.teacher) + '</dd></div>' +
      '<div><dt>일정</dt><dd class="txt_num">매주 ' + esc(c.day) + ' ' + esc(c.time) + ' · ' + c.weeks + '주</dd></div>' +
      '<div><dt>개강</dt><dd class="txt_num">' + Kit.formatDate(c.start) + '</dd></div>' +
      '<div><dt>수강료</dt><dd>' + esc(c.fee) + '</dd></div>' +
      '<div><dt>정원</dt><dd class="txt_num">' + c.cap + '명 · ' + seatText(c) + '</dd></div></dl>' + act;
  }
  function initCourse(list, pv) {
    if (!list || !pv || list._bound) return;
    list._bound = true;
    const show = a => {
      if (!a || a.parentNode.classList.contains('is_cur')) return;
      const c = MOCK.courses.find(x => x.id === Number(a.dataset.crsId));
      list.querySelectorAll('.crs_row').forEach(r => r.classList.toggle('is_cur', r === a.parentNode));
      pv.innerHTML = coursePv(c);
      pv.classList.remove('tab_in'); void pv.offsetWidth; pv.classList.add('tab_in');
    };
    list.addEventListener('mouseover', e => show(e.target.closest('.crs_a')));
    list.addEventListener('focusin', e => show(e.target.closest('.crs_a')));
  }

  /* ---------- 매거진 모자이크 ---------- */
  function magCard(m, i) {
    const img = m.img ? '<span class="mag_img"><img src="' + imgPath(m.img) + '" alt="" width="1000" height="667" loading="lazy"></span>' : '';
    return '<article class="mag_card' + (i === 0 ? ' is_big' : '') + (m.img ? '' : ' is_txt') + '">' +
      '<a class="mag_a" href="#" data-soon>' + img +
      '<span class="mag_txt"><span class="mag_kind">' + esc(m.kind) + '</span><b class="mag_tit">' + esc(m.title) + '</b>' +
      '<span class="mag_sub">' + esc(m.sub) + '</span><span class="mag_date txt_num">' + Kit.formatDate(m.date) + '</span></span></a></article>';
  }
  const magAll = { all: list => magCard(list[0], 0) + '<div class="mag_col">' + list.slice(1).map((m, i) => magCard(m, i + 1)).join('') + '</div>' };

  /* ---------- 시민 후기 (슬라이드 한 장) ---------- */
  function reviewSlide(r) {
    return '<div class="swiper-slide"><figure class="rvw"><blockquote class="rvw_q"><p>' + esc(r.quote) + '</p></blockquote>' +
      '<figcaption class="rvw_by"><b>' + esc(r.by) + '</b><span>' + esc(r.where) + '</span></figcaption></figure></div>';
  }

  /* ---------- 대관 · 공지 ---------- */
  function rentRow(c) {
    return '<li class="rent_row"><a class="rent_a" href="#" data-soon>' +
      '<span class="rent_name"><b>' + esc(c.name) + '</b><small>' + esc(c.area) + ' · 대관 공간 ' + c.spaces + '곳</small></span>' +
      '<span class="rent_free"><b class="txt_num">' + c.free + '</b>곳 비어 있음</span>' + ARW + '</a></li>';
  }
  function noticeRow(n) {
    return '<li class="ntc_row' + (n.pin ? ' is_pin' : '') + '"><a class="ntc_a" href="#" data-soon>' +
      '<span class="ntc_cat">' + (n.pin ? '<span class="blind">중요 공지, </span>' : '') + esc(n.cat) + '</span>' +
      '<span class="ntc_txt">' + esc(n.title) + '</span><span class="ntc_date txt_num">' + md(n.date) + '</span></a></li>';
  }

  const initTabBox = el => Kit.initTabs(el);   // 컴포넌트 모음 data-ui-init

  const LISTS = {
    reviews: { render: reviewSlide, empty: '등록된 후기가 없습니다.', view: { 0: 1 } }
  };

  /* ---------- 자동 실행 ---------- */
  document.addEventListener('DOMContentLoaded', () => {
    const t = base();
    document.querySelectorAll('[data-today]').forEach(el => {
      el.textContent = t.getFullYear() + '. ' + (t.getMonth() + 1) + '. ' + t.getDate() + '. ' + WEEK[t.getDay()] + '요일';
    });
    const live = MOCK.shows.filter(s => showState(s).cls !== 'end').length;
    document.querySelectorAll('[data-today-cnt]').forEach(el => { el.textContent = '예매 중인 공연 ' + live + '편'; });

    const menuBtn = document.querySelector('.hd_menu'), nav = document.querySelector('.nav');
    if (menuBtn && nav) {
      nav.addEventListener('click', e => {
        if (e.target === nav || e.target.closest('[data-nav-close]')) { menuBtn.click(); menuBtn.focus(); return; }
        // 메인의 같은 화면 칸으로 가는 링크(…/index.jsp#shows)면 메뉴를 닫고 그 칸으로 스크롤
        const a = e.target.closest('a[href*="#"]:not([data-soon])');
        if (a && a.pathname === location.pathname && nav.classList.contains('is_open')) menuBtn.click();
      });
    }
    document.querySelectorAll('[data-srch]').forEach(f => f.addEventListener('submit', e => {
      e.preventDefault();
      const q = f.querySelector('input').value.trim();
      App.toast(q ? '"' + q + '" 검색 결과 화면은 준비 중이에요' : '찾을 말을 입력해 주세요');
    }));
  });

  window.UI = {
    center, showState, showRow, initChips, initCover, initCal, exhiMain, exhiItem, exhiAll,
    courseRow, coursePv, initCourse, magCard, magAll, reviewSlide, rentRow, noticeRow, load, initTabBox, LISTS
  };
})();

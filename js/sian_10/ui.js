/* ==========================================================
   js/sian_10/ui.js — 시안 10(누리골목) 재사용 화면 조각 (window.UI)
   메인 말고 상권 지도 · 지원사업 · 축제 페이지에서도 그대로 불러 쓴다.
   스타일은 css/sian_10/components.css 의 같은 이름 블록.

   UI.initMap(.mapbox 요소)          골목 핀 지도 + 선택한 골목 요약 (핀 = 버튼, aria-pressed)
   UI.initFinder(form, 결과칸, map)  업종 · 골목 · 검색어로 가게 찾기 → 결과 목록 + 지도 핀 강조
   UI.initAnalysis(탭목록, 패널)     골목별 상권 분석: 숫자 · 시간대 유동인구 표(막대) · 업종 구성
   UI.initAnaBox(감싼 요소)          위와 같음, 탭 · 패널을 감싼 요소 하나로
   UI.programRow(사업)               지원사업 표 한 줄 <tr> (D-day 상태)
   UI.eventCard(행사)                축제 · 장터 카드 .evt
   UI.couponCard(쿠폰)               쿠폰 .cpn (받기 버튼, 남은 수량 막대)
   UI.postItem(글)                   게시판 한 줄 .post
   UI.LISTS                          카드 슬라이드 설정 → Kit.initSliders(UI.LISTS)
   (자동 실행) 헤더 검색 → 메인 가게 찾기, 관련 사이트 이동, 맨 위로 고리
   ========================================================== */
(function () {
  'use strict';
  const { pad, esc, reduced, countUp, ICON } = Kit;
  const ARROW = ICON.arrow;
  const DAY = 86400000;

  const CAT = { food: '음식점', cafe: '카페 · 디저트', retail: '소매 · 잡화', service: '생활서비스', craft: '공방 · 체험' };
  const today = () => { const d = new Date(); d.setHours(0, 0, 0, 0); return d; };
  const parse = s => { const [y, m, d] = s.split('-').map(Number); return new Date(y, m - 1, d); };
  const md = s => { const d = parse(s); return pad(d.getMonth() + 1) + '.' + pad(d.getDate()); };
  const dist = id => (MOCK.districts || []).find(d => d.id === id) || {};
  const num = n => n.toLocaleString('ko-KR');

  /* ---------- 상권 지도 ---------- */
  function initMap(box, onPick) {
    if (!box) return null;
    const pins = box.querySelector('[data-pins]');
    const sum = box.querySelector('[data-msum]');
    const ds = MOCK.districts;
    pins.innerHTML = ds.map(d =>
      '<button class="pin" type="button" data-id="' + d.id + '" aria-pressed="false">' +
        '<span class="pin_dot" aria-hidden="true"></span>' +
        '<span class="pin_name">' + esc(d.short) + '</span>' +
        '<span class="blind"> — ' + esc(d.name) + ', 가게 ' + d.stores + '곳</span>' +
      '</button>').join('');
    [...pins.children].forEach((b, i) => { b.style.setProperty('--x', ds[i].x); b.style.setProperty('--y', ds[i].y); });

    function pick(id) {
      const d = dist(id);
      [...pins.children].forEach(b => b.setAttribute('aria-pressed', String(b.dataset.id === id)));
      const up = d.change >= 0;
      sum.innerHTML =
        '<div class="msum_head"><h3 class="msum_tit">' + esc(d.name) + '</h3>' +
          '<a class="msum_go" href="#analysis" data-ana-go="' + d.id + '">상권 분석 ' + ARROW + '</a></div>' +
        '<dl class="msum_dl">' +
          '<div><dt>영업 중인 가게</dt><dd><b class="txt_num">' + d.stores + '</b>곳</dd></div>' +
          '<div><dt>하루 평균 방문</dt><dd><b class="txt_num">' + num(d.visitors) + '</b>명</dd></div>' +
          '<div><dt>지난달보다</dt><dd class="' + (up ? 'is_up' : 'is_down') + '"><b class="txt_num">' + (up ? '+' : '') + d.change + '</b>%</dd></div>' +
          '<div><dt>많은 업종</dt><dd>' + esc(d.top) + '</dd></div>' +
        '</dl>' +
        '<p class="msum_evt"><span>이번 주</span>' + esc(d.event) + '</p>';
      if (onPick) onPick(id);
    }
    pins.addEventListener('click', e => { const b = e.target.closest('.pin'); if (b) pick(b.dataset.id); });
    pick(ds[0].id);
    return {
      pick,
      mark(ids) {   // 검색 결과가 있는 골목 핀 강조
        [...pins.children].forEach(b => b.classList.toggle('is_hit', ids ? ids.includes(b.dataset.id) : false));
      }
    };
  }

  /* ---------- 가게 찾기 ---------- */
  function initFinder(form, out, map) {
    if (!form) return null;
    const cat = form.querySelector('#find-cat'), di = form.querySelector('#find-dist'), q = form.querySelector('#hero-q');
    function run() {
      const word = q.value.trim().toLowerCase();
      const hits = MOCK.stores.filter(s =>
        (!cat.value || s.category === cat.value) && (!di.value || s.district === di.value) &&
        (!word || (s.name + ' ' + s.tag + ' ' + dist(s.district).name).toLowerCase().includes(word)));
      const ids = [...new Set(hits.map(s => s.district))];
      if (map) { map.mark(hits.length ? ids : null); if (ids.length === 1) map.pick(ids[0]); }
      if (!hits.length) {
        out.innerHTML = '<p class="find_none">조건에 맞는 가게가 없어요. 업종이나 골목을 넓혀 보세요.</p>';
        return;
      }
      out.innerHTML = '<p class="find_cnt"><b class="txt_num">' + hits.length + '</b>곳을 찾았어요' +
          (ids.length > 1 ? ' · 지도에 표시한 골목 ' + ids.length + '곳' : '') + '</p>' +
        '<ul class="find_list">' + hits.slice(0, 4).map(s =>
          '<li><a href="#" data-soon><b>' + esc(s.name) + '</b><span>' + esc(dist(s.district).short) + ' · ' + CAT[s.category] + '</span><small>' + esc(s.tag) + '</small></a></li>').join('') +
        '</ul>' + (hits.length > 4 ? '<a class="find_more" href="#" data-soon>' + (hits.length - 4) + '곳 더 보기 ' + ARROW + '</a>' : '');
    }
    form.addEventListener('submit', e => { e.preventDefault(); run(); });
    // 많이 찾는 조건 칩 → 검색어로 넣고 바로 찾기
    const hot = form.parentElement.querySelector('.find_hot');
    if (hot) hot.addEventListener('click', e => { const b = e.target.closest('[data-find-q]'); if (b) { q.value = b.dataset.findQ; run(); } });
    [cat, di].forEach(s => s.addEventListener('change', run));
    return { run, setQuery(v) { q.value = v; run(); } };
  }

  /* ---------- 상권 분석 ---------- */
  const HOURS = ['06 – 10시', '10 – 14시', '14 – 18시', '18 – 22시', '22 – 02시'];
  const MIX = ['음식점', '카페', '소매', '생활서비스'];
  function anaHTML(d) {
    const max = Math.max(...d.hourly);
    const peak = d.hourly.indexOf(max);
    const up = d.change >= 0;
    return '<div class="ana_nums">' +
        '<p class="ana_lbl">하루 평균 방문</p>' +
        '<p class="ana_big"><b class="txt_num" data-count="' + d.visitors + '">' + num(d.visitors) + '</b>명</p>' +
        '<dl class="ana_dl">' +
          '<div><dt>영업 중인 가게</dt><dd class="txt_num">' + d.stores + '곳</dd></div>' +
          '<div><dt>영업률</dt><dd class="txt_num">' + d.open + '%</dd></div>' +
          '<div><dt>지난달 대비</dt><dd class="txt_num ' + (up ? 'is_up' : 'is_down') + '">' + (up ? '▲ ' : '▼ ') + Math.abs(d.change) + '%</dd></div>' +
        '</dl>' +
      '</div>' +
      '<div class="ana_hour">' +
        '<table class="hbar">' +
          '<caption>' + esc(d.name) + ' 시간대별 하루 평균 방문 (가장 붐비는 때: ' + HOURS[peak] + ')</caption>' +
          '<thead><tr><th scope="col">시간대</th><th scope="col">방문(명)</th></tr></thead><tbody>' +
          d.hourly.map((v, i) => '<tr' + (i === peak ? ' class="is_peak"' : '') + '><th scope="row">' + HOURS[i] + '</th>' +
            '<td><span class="hbar_bar" data-pct="' + Math.round(v / max * 100) + '" aria-hidden="true"></span><span class="txt_num">' + num(v) + '</span></td></tr>').join('') +
          '</tbody></table>' +
      '</div>' +
      '<div class="ana_mix">' +
        '<p class="ana_lbl">업종 구성</p>' +
        '<p class="mix_bar" aria-hidden="true">' + d.mix.map((v, i) => '<span class="mix_' + (i + 1) + '" data-pct="' + v + '"></span>').join('') + '</p>' +
        '<dl class="mix_dl">' + d.mix.map((v, i) => '<div><dt><i class="mix_' + (i + 1) + '" aria-hidden="true"></i>' + MIX[i] + '</dt><dd class="txt_num">' + v + '%</dd></div>').join('') + '</dl>' +
        '<p class="ana_top">많은 업종 <b>' + esc(d.top) + '</b></p>' +
      '</div>';
  }
  function initAnalysis(tablist, panel) {
    if (!tablist || !panel) return null;
    function show(id) {
      const d = dist(id);
      panel.hidden = false;   // 탭 여러 개가 패널 하나를 같이 쓴다
      panel.innerHTML = anaHTML(d);
      panel.setAttribute('aria-labelledby', 'atab-' + id);
      // 막대 길이: 그린 뒤 다음 프레임에 늘려 움직임을 준다
      const bars = panel.querySelectorAll('[data-pct]');
      requestAnimationFrame(() => requestAnimationFrame(() => bars.forEach(b => b.style.setProperty('--w', b.dataset.pct))));
      const big = panel.querySelector('[data-count]');
      if (big && !reduced) countUp(big, Number(big.dataset.count), 700);
    }
    Kit.initTabs(tablist, tab => show(tab.dataset.district));
    show(tablist.querySelector('[aria-selected="true"]').dataset.district);
    return {
      select(id) { const t = tablist.querySelector('[data-district="' + id + '"]'); if (t) t.click(); }
    };
  }

  // 탭 목록(.dist_tabs)과 패널([data-ana])을 감싼 요소 하나로 시작 (컴포넌트 모음 · 다른 페이지용)
  const initAnaBox = box => initAnalysis(box.querySelector('.dist_tabs'), box.querySelector('[data-ana]'));

  /* ---------- 지원사업 한 줄 ---------- */
  function programState(p) {
    const t = today(), s = parse(p.start), e = parse(p.end);
    if (t < s) return { key: 'soon', label: '접수 예정', sub: Math.round((s - t) / DAY) + '일 뒤 시작' };
    if (t > e) return { key: 'end', label: '마감', sub: '' };
    const left = Math.round((e - t) / DAY);
    return left <= 3 ? { key: 'hot', label: left === 0 ? '오늘 마감' : 'D-' + left, sub: '마감 임박' } : { key: 'open', label: '접수 중', sub: 'D-' + left };
  }
  const STATE_ORDER = { hot: 0, open: 1, soon: 2, end: 3 };
  function programRow(p) {
    const st = programState(p);
    return '<tr role="row" class="prg_' + st.key + '">' +
      '<td role="cell" class="prg_c1"><span class="prg_type">' + esc(p.type) + '</span></td>' +
      '<th role="rowheader" scope="row" class="prg_name"><a href="#" data-soon>' + esc(p.title) + '</a><small>' + esc(p.org) + '</small></th>' +
      '<td role="cell" class="prg_ben">' + esc(p.benefit) + '</td>' +
      '<td role="cell" class="prg_c4 txt_num"><span class="blind">접수 기간 </span>' + md(p.start) + ' – ' + md(p.end) + '</td>' +
      '<td role="cell" class="prg_c5"><span class="dday dday_' + st.key + '">' + st.label + '</span>' + (st.sub ? '<small>' + st.sub + '</small>' : '') + '</td>' +
      '</tr>';
  }
  const sortPrograms = list => list.slice().sort((a, b) => {
    const x = STATE_ORDER[programState(a).key], y = STATE_ORDER[programState(b).key];
    return x - y || parse(a.end) - parse(b.end);
  });

  /* ---------- 축제 · 장터 카드 ---------- */
  const KIND = { 축제: 'k1', 장터: 'k2', 공연: 'k3', 체험: 'k4' };
  function eventState(ev) {
    const t = today(), s = parse(ev.start), e = parse(ev.end);
    if (t > e) return '<span class="dday dday_end">끝남</span>';
    if (t >= s) return '<span class="dday dday_hot">진행 중</span>';
    return '<span class="dday dday_open">D-' + Math.round((s - t) / DAY) + '</span>';
  }
  function eventCard(ev) {
    const range = ev.start === ev.end ? md(ev.start) : md(ev.start) + ' – ' + md(ev.end);
    return '<div class="swiper-slide"><a class="evt" href="#" data-soon>' +
      '<div class="evt_top evt_' + (KIND[ev.kind] || 'k1') + '">' +
        '<p class="evt_kind">' + esc(ev.kind) + '</p>' +
        '<p class="evt_date txt_num"><time datetime="' + ev.start + '">' + range + '</time></p>' +
        eventState(ev) +
      '</div>' +
      '<div class="evt_body">' +
        '<h3 class="evt_tit">' + esc(ev.title) + '</h3>' +
        '<dl class="evt_dl">' +
          '<div><dt>장소</dt><dd>' + esc(ev.place) + '</dd></div>' +
          '<div><dt>시간</dt><dd class="txt_num">' + esc(ev.time) + '</dd></div>' +
        '</dl>' +
        '<p class="evt_note">' + esc(ev.note) + '</p>' +
      '</div></a></div>';
  }

  /* ---------- 쿠폰 ---------- */
  const SAVED_KEY = 'sian10.coupons';
  function couponCard(c) {
    const saved = App.store.get(SAVED_KEY, []).includes(c.id);
    const out = c.left === 0;
    const pct = Math.round(c.left / c.total * 100);
    return '<li class="cpn' + (out ? ' is_out' : '') + (saved ? ' is_saved' : '') + '">' +
      '<div class="cpn_main">' +
        '<p class="cpn_store">' + esc(c.store) + '<span>' + esc(dist(c.district).short) + '</span></p>' +
        '<h3 class="cpn_offer">' + esc(c.offer) + '</h3>' +
        '<p class="cpn_cond">' + esc(c.cond) + ' · ' + md(c.until) + '까지</p>' +
      '</div>' +
      '<div class="cpn_side">' +
        '<p class="cpn_left"><span class="cpn_gauge" aria-hidden="true"><span data-pct="' + pct + '"></span></span>' +
          '<span>' + (out ? '모두 받아 갔어요' : '남은 <b class="txt_num">' + c.left + '</b> / ' + c.total + '장') + '</span></p>' +
        '<button class="cpn_btn" type="button" data-cpn-id="' + c.id + '" aria-pressed="' + saved + '"' + (out && !saved ? ' disabled' : '') + '>' +
          (saved ? '받은 쿠폰' : (out ? '마감' : '쿠폰 받기')) + '<span class="blind"> — ' + esc(c.store) + ' ' + esc(c.offer) + '</span></button>' +
      '</div></li>';
  }
  function initCoupons(list, counter) {
    if (!list) return;
    const sync = () => {
      const n = App.store.get(SAVED_KEY, []).length;
      if (counter) counter.textContent = n;
      list.querySelectorAll('.cpn_gauge [data-pct]').forEach(s => s.style.setProperty('--w', s.dataset.pct));
    };
    list.addEventListener('click', e => {
      const b = e.target.closest('[data-cpn-id]');
      if (!b || b.disabled) return;
      const id = b.dataset.cpnId;
      let saved = App.store.get(SAVED_KEY, []);
      const on = !saved.includes(id);
      saved = on ? saved.concat(id) : saved.filter(x => x !== id);
      App.store.set(SAVED_KEY, saved);
      const c = MOCK.coupons.find(x => x.id === id);
      const li = b.closest('.cpn');
      li.outerHTML = couponCard(c);
      sync();
      const again = list.querySelector('[data-cpn-id="' + id + '"]');
      if (again) again.focus();
      App.toast(on ? c.store + ' 쿠폰을 받았어요. 받은 쿠폰함에 담겼어요.' : '쿠폰 받기를 취소했어요.');
    });
    requestAnimationFrame(() => requestAnimationFrame(sync));
    return sync;
  }

  /* ---------- 게시판 한 줄 ---------- */
  function postItem(p) {
    return '<li><a class="post" href="#" data-soon>' +
      '<span class="post_tag">' + esc(p.tag) + '</span>' +
      '<span class="post_tit">' + esc(p.title) + (p.isNew ? '<span class="post_new">새 글</span>' : '') + '</span>' +
      '<time class="post_date txt_num" datetime="' + p.date + '">' + p.date.replace(/-/g, '.') + '</time>' +
      '</a></li>';
  }

  const LISTS = {
    events: { render: eventCard, empty: '이번 달 예정된 골목 행사가 없습니다.', view: { 0: 1, 601: 2, 1025: 3 } }
  };

  /* ---------- 자동 실행: 헤더 검색 · 관련 사이트 · 맨 위로 고리 ---------- */
  document.addEventListener('DOMContentLoaded', () => {
    const hs = document.querySelector('.hd_srch');
    if (hs) hs.addEventListener('submit', e => {
      e.preventDefault();
      const v = hs.querySelector('input').value.trim();
      const q = document.getElementById('hero-q');
      if (q) {               // 메인: 가게 찾기로 넘겨서 바로 검색
        q.value = v;
        q.form.requestSubmit();
        document.getElementById('map').scrollIntoView({ behavior: reduced ? 'auto' : 'smooth' });
        q.focus({ preventScroll: true });
      } else App.toast('통합검색 결과 화면은 준비 중이에요');
    });

    const go = document.querySelector('[data-site-go]');
    if (go) go.addEventListener('submit', e => {
      e.preventDefault();
      const sel = go.querySelector('select');
      App.toast(sel.value ? sel.value + ' — 새 창 이동은 준비 중이에요' : '이동할 관련 사이트를 먼저 골라 주세요');
      if (!sel.value) sel.focus();
    });

    const top = document.querySelector('.to_top');
    if (top) {
      let ticking = false;
      const set = () => {
        const max = document.documentElement.scrollHeight - innerHeight;
        top.style.setProperty('--prog', max > 0 ? Math.min(1, scrollY / max).toFixed(3) : 0);
        ticking = false;
      };
      addEventListener('scroll', () => { if (!ticking) { ticking = true; requestAnimationFrame(set); } }, { passive: true });
      set();
    }
  });

  window.UI = { initMap, initFinder, initAnalysis, initAnaBox, programRow, programState, sortPrograms, eventCard, couponCard, initCoupons, postItem, LISTS, CAT };
})();

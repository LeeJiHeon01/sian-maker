/* 시안 13 상권닥터 — 재사용 조각 (window.UI): 주소 표 · 매물 카드 · 순위 줄 · 업종 칸 · 후기 카드 · 찜 · 빠른 메뉴 */
(function () {
  'use strict';
  const { esc, icon, imgPath } = Kit;
  const ctx = Kit.ctx;

  /* Screen ids from the design doc (S-xx) → folder. ready=false → "준비 중" toast */
  const ROUTES = {
    home: { path: 'index', ready: true },
    search: { path: 'search/result/searchResult', sid: 'S-13', ready: true },
    franchise: { path: 'franchise/category/categoryList', sid: 'S-03', ready: true },
    brand: { path: 'franchise/brand/brandList', sid: 'S-04', ready: true },
    realestate: { path: 'realestate/list/realestateList', sid: 'S-02', ready: true },
    detail: { path: 'item/detail/itemDetail', sid: 'S-05', ready: true },
    register: { path: 'item/register/registerForm', sid: 'S-07', ready: true },
    consult: { path: 'consult/apply/consultForm', sid: 'S-08', ready: true },
    review: { path: 'review/list/reviewList', sid: 'S-09', ready: true },
    reviewDetail: { path: 'review/list/reviewDetail', sid: 'S-09', ready: true },
    about: { path: 'about/intro/about', sid: 'S-12', ready: true },
    map: { path: 'map/search/mapSearch', sid: 'S-14', ready: true }
  };
  function url(name, query) {
    const r = ROUTES[name];
    const qs = query ? '?' + new URLSearchParams(query).toString() : '';
    return ctx + '/jsp/sian_13/' + r.path + '.jsp' + qs;
  }
  /* href attribute + data-soon until the screen exists */
  function href(name, query) {
    return ROUTES[name].ready ? 'href="' + url(name, query) + '"' : 'href="' + url(name, query) + '" data-soon';
  }

  const BADGE = { deal: '거래가능', urgent: '급매', talk: '협의중', new: 'NEW', new_open: '신규 창업', rec: '추천' };
  const badges = list => '<ul class="badge_list">' + list.map(b =>
    '<li><span class="badge ' + b + '">' + BADGE[b] + '</span></li>').join('') + '</ul>';

  /* ---------- 찜 (이 기기 저장) ---------- */
  const FAV_KEY = 'sk13_fav';
  const favList = () => App.store.get(FAV_KEY, []);
  const isFav = id => favList().some(f => f.id === id);
  function favBtn(item, title) {
    const on = isFav(item.id);
    return '<button class="fav_btn" type="button" data-fav="' + esc(item.id) + '" aria-pressed="' + on + '" aria-label="' + esc(title) + ' 찜하기">' +
      icon(on ? 'bxs-heart' : 'bx-heart') + '</button>';
  }
  function allItems() {
    return [].concat(MOCK.frAll || [], MOCK.reAll || [], MOCK.frRec, MOCK.reRec, MOCK.latestFr, MOCK.latestRe);
  }
  function toggleFav(id) {
    const item = allItems().find(i => i.id === id);
    let list = favList();
    const on = !list.some(f => f.id === id);
    if (on && item) list = [{ id, t: item.title, p: priceText(item), img: item.img, kind: item.type ? 're' : (item.kind === 'new' ? 'new' : 'fr') }].concat(list);
    else list = list.filter(f => f.id !== id);
    App.store.set(FAV_KEY, list);
    document.querySelectorAll('[data-fav="' + id + '"]').forEach(b => {
      b.setAttribute('aria-pressed', String(on));
      b.innerHTML = icon(on ? 'bxs-heart' : 'bx-heart');
    });
    App.toast(on ? '찜한 매물에 담았어요 · 이 기기에 저장' : '찜을 해제했어요');
    renderQuick();
  }
  function priceText(item) {
    if (item.type) return item.price.map(p => p[0] + ' ' + p[1]).join(' / ');
    return '권리금 ' + item.premium;
  }

  /* ---------- 프랜차이즈 카드 (상가모아형) ---------- */
  function frCard(item, opt) {
    const o = opt || {};
    const sum = item.fresh
      ? '보증금 <b>' + item.deposit + '</b> / 월세 <b>' + item.rent + '</b> · 예상 월매출 <b>' + item.expect + '</b> (추정)'
      : '월 평균매출 <b>' + item.sales + '</b> · 월순수익 <b>' + item.profit + '</b> (순수익률 ' + item.rate + ')';
    return '<article class="fr_card' + (o.row ? ' row' : '') + '" data-id="' + item.id + '">' +
      '<div class="card_img"><img src="' + imgPath(item.img) + '" alt="" width="600" height="420" loading="lazy">' + badges((o.rec && item.rec ? ['rec'] : []).concat(item.badges)) + '</div>' +
      favBtn(item, item.title) +
      '<div class="card_body">' +
        (o.kind ? '<span class="kind_lbl fr">프랜차이즈</span>' : '') +
        '<p class="fr_money"><span class="fr_won">권</span><strong class="txt_num">' + item.premium + '</strong></p>' +
        '<h3 class="fr_head"><a class="card_link" ' + href('detail', { kind: item.kind === 'new' ? 'new' : 'fr', id: item.id }) + '>' +
          '<span class="fr_sum">' + sum + '</span><span class="fr_tit">' + esc(item.title) + '</span></a></h3>' +
        '<p class="fr_cost"><span>' + item.costLbl + '</span> <span class="txt_num">' + item.cost + '</span></p>' +
        '<p class="card_meta"><b class="txt_num">[' + item.id + ']</b> ' + item.city + ' | ' + item.cate + '</p>' +
      '</div></article>';
  }

  /* ---------- 부동산 카드 ---------- */
  function reCard(item, opt) {
    const o = opt || {};
    const price = item.price.map(p => '<span>' + p[0] + ' <b class="txt_num">' + p[1] + '</b></span>').join('<i class="re_sep" aria-hidden="true">/</i>') +
      (item.yield ? '<span class="re_yield">수익률 <b class="txt_num">' + item.yield + '</b></span>' : '');
    return '<article class="re_card' + (o.row ? ' row' : '') + '" data-id="' + item.id + '">' +
      '<div class="card_img"><img src="' + imgPath(item.img) + '" alt="" width="600" height="420" loading="lazy">' + badges(item.badges) + '</div>' +
      favBtn(item, item.title) +
      '<div class="card_body">' +
        (o.kind ? '<span class="kind_lbl re">부동산</span>' : '') +
        '<p class="re_kind">' + item.type + ' · ' + item.trade + '</p>' +
        '<h3 class="re_tit"><a class="card_link" ' + href('detail', { kind: 're', id: item.id }) + '>' + esc(item.title) + '</a></h3>' +
        '<p class="re_price">' + price + '</p>' +
        '<p class="card_meta">' + item.area + ' · ' + item.size + ' · ' + item.floor + '</p>' +
      '</div></article>';
  }
  const anyCard = (item, opt) => item.type ? reCard(item, opt) : frCard(item, opt);

  /* ---------- 업종 · 매물 유형 칸 ---------- */
  function cateTile(item, target) {
    const q = item.key === 'all' ? null : (target === 'franchise' ? { cate: item.key } : { type: item.key });
    return '<li><a class="cate_tile' + (item.key === 'all' ? ' all' : '') + '" ' + href(target, q) + '>' +
      '<span class="cate_ic">' + icon(item.ic) + '</span><span class="cate_name">' + item.name + '</span></a></li>';
  }

  /* ---------- 창업후기 카드 ---------- */
  function reviewCard(item) {
    return '<div class="swiper-slide"><article class="rv_card">' +
      '<div class="rv_img"><img src="' + imgPath(item.img) + '" alt="" width="600" height="760"></div>' +
      '<div class="rv_body"><p class="rv_cate">' + item.cate + '</p>' +
      '<h3 class="rv_tit"><a class="card_link" ' + href('reviewDetail', { id: item.id }) + '>' + esc(item.title) + '</a></h3>' +
      '<p class="rv_who">' + esc(item.who) + '</p></div></article></div>';
  }

  /* ---------- 주간 조회 순위 ---------- */
  const MOVE = { up: ['▲', '계단 상승'], down: ['▼', '계단 하락'], same: ['–', '변동 없음'] };
  function rankItem(item, i) {
    const m = MOVE[item.move];
    const label = item.step ? item.step + m[1] : m[1];
    return '<li><a ' + href('brand', { brand: item.brand }) + '><b class="rank_no txt_num">' + (i + 1) + '</b>' +
      '<span class="rank_name">' + esc(item.brand) + ' <small>(' + item.cate + ')</small></span></a>' +
      '<em class="rank_move ' + item.move + '"><span aria-hidden="true">' + m[0] + (item.step || '') + '</span><span class="sr_only">' + label + '</span></em></li>';
  }
  function initRank(bar) {
    const roll = bar.querySelector('.rank_roll');
    const all = bar.querySelector('.rank_all');
    const more = bar.querySelector('.rank_more');
    const stop = bar.querySelector('.rank_stop');
    roll.innerHTML = MOCK.rank.map(rankItem).join('');
    all.innerHTML = MOCK.rank.map(rankItem).join('');
    const items = [...roll.children];
    let cur = 0, paused = Kit.reduced, hover = false;
    const show = () => items.forEach((li, i) => {
      li.dataset.state = i === cur ? 'on' : (i === (cur - 1 + items.length) % items.length ? 'out' : 'wait');
      li.inert = i !== cur;
    });
    show();
    setInterval(() => { if (!paused && !hover && !document.hidden) { cur = (cur + 1) % items.length; show(); } }, 3000);
    bar.addEventListener('mouseenter', () => { hover = true; });
    bar.addEventListener('mouseleave', () => { hover = false; });
    bar.addEventListener('focusin', () => { hover = true; });
    bar.addEventListener('focusout', e => { if (!bar.contains(e.relatedTarget)) hover = false; });
    const setStop = v => {
      paused = v;
      stop.setAttribute('aria-pressed', String(v));
      stop.setAttribute('aria-label', v ? '순위 자동 넘김 시작' : '순위 자동 넘김 정지');
      stop.innerHTML = icon(v ? 'bx-play' : 'bx-pause');
    };
    setStop(paused);
    stop.addEventListener('click', () => setStop(!paused));
    const setOpen = open => {
      more.setAttribute('aria-expanded', String(open));
      more.setAttribute('aria-label', open ? '주간 조회 순위 접기' : '주간 조회 순위 1~8위 펼치기');
      all.hidden = !open;
      bar.dataset.state = open ? 'open' : 'closed';
    };
    more.addEventListener('click', () => setOpen(more.getAttribute('aria-expanded') !== 'true'));
    document.addEventListener('click', e => { if (!bar.contains(e.target)) setOpen(false); });
    document.addEventListener('keydown', e => {
      if (e.key === 'Escape' && bar.dataset.state === 'open') { setOpen(false); more.focus(); }
    });
  }

  /* ---------- 빠른 메뉴 (찜 · 최근 본) ---------- */
  const RECENT = ['A9', 'A10', 'R21'];
  function qcard(f, removable) {
    return '<li class="qcard"><a ' + href('detail', { kind: f.kind, id: f.id }) + '><img src="' + imgPath(f.img) + '" alt="" width="56" height="56">' +
      '<span class="qcard_txt"><b class="ellip">' + esc(f.t) + '</b><em>' + esc(f.p) + '</em></span></a>' +
      (removable ? '<button class="btn-icon qcard_x" type="button" data-unfav="' + esc(f.id) + '" aria-label="' + esc(f.t) + ' 찜 해제">' + icon('bx-x') + '</button>' : '') + '</li>';
  }
  function renderQuick() {
    const favBox = document.getElementById('qp_fav_list');
    if (!favBox) return;
    const list = favList();
    favBox.innerHTML = list.length
      ? '<ul>' + list.map(f => qcard(f, true)).join('') + '</ul>'
      : '<p class="qpanel_empty">' + icon('bx-heart') + '아직 찜한 매물이 없습니다.<br>매물 사진 위 하트를 누르면 이 기기에 저장됩니다.</p>';
    const n = document.querySelector('[data-fav-count]');
    if (n) n.textContent = list.length || '';
    const recentBox = document.getElementById('qp_recent_list');
    if (recentBox) {
      const items = allItems();
      const ids = App.store.get('sk13_recent', []).filter(id => items.some(i => i.id === id));
      const list = ids.length ? ids : RECENT;
      const rn = document.querySelector('[data-recent-count]');
      if (rn) rn.textContent = list.length;
      recentBox.innerHTML = '<ul>' + list.map(id => {
        const it = items.find(i => i.id === id);
        return qcard({ id, t: it.title, p: priceText(it), img: it.img, kind: it.type ? 're' : (it.kind === 'new' ? 'new' : 'fr') }, false);
      }).join('') + '</ul>';
    }
  }
  function initQuick() {
    const wrap = document.querySelector('.quick_wrap');
    if (!wrap) return;
    renderQuick();
    const btns = [...wrap.querySelectorAll('.quick_btn[aria-controls]')];
    const close = (panel, focus) => {
      const btn = btns.find(b => b.getAttribute('aria-controls') === panel.id);
      btn.setAttribute('aria-expanded', 'false');
      App.closeModal(panel, !focus);
    };
    btns.forEach(btn => btn.addEventListener('click', () => {
      const panel = document.getElementById(btn.getAttribute('aria-controls'));
      const open = btn.getAttribute('aria-expanded') !== 'true';
      wrap.querySelectorAll('.qpanel[data-state="open"]').forEach(p => close(p, false));
      if (!open) return;
      btn.setAttribute('aria-expanded', 'true');
      App.openModal(panel, [wrap.querySelector('.quick_rail')]);
    }));
    wrap.addEventListener('click', e => {
      const x = e.target.closest('[data-qclose]');
      if (x) close(x.closest('.qpanel'), true);
    });
    document.addEventListener('keydown', e => {
      const open = wrap.querySelector('.qpanel[data-state="open"]');
      if (e.key === 'Escape' && open) close(open, true);
    });
    document.addEventListener('click', e => {
      const open = wrap.querySelector('.qpanel[data-state="open"]');
      if (open && document.contains(e.target) && !wrap.contains(e.target)) close(open, false);
    });
  }

  document.addEventListener('click', e => {
    const fav = e.target.closest('[data-fav]');
    if (fav) { e.preventDefault(); toggleFav(fav.dataset.fav); }
    const unfav = e.target.closest('[data-unfav]');
    if (unfav) toggleFav(unfav.dataset.unfav);
  });
  /* Links whose address is still awaiting the client's reply */
  document.addEventListener('click', e => {
    if (!e.target.closest('[data-wait]')) return;
    e.preventDefault();
    App.toast('연결 주소 회신 대기 중이에요');
  });
  /* Search: listing number (A9 · A10 …) jumps straight to the detail screen (S-13 rule) */
  function searchGo(scope, q) {
    const no = q.trim().toUpperCase();
    const item = /^[AR]\d+$/.test(no) && allItems().find(i => i.id === no);
    if (item) return url('detail', { kind: item.type ? 're' : (item.kind === 'new' ? 'new' : 'fr'), id: item.id });
    if (scope === 'fr') return url('franchise', { q });
    if (scope === 're') return url('realestate', { q });
    return url('search', { q });
  }
  document.addEventListener('DOMContentLoaded', initQuick);

  window.UI = { ROUTES, url, href, searchGo, allItems, frCard, reCard, anyCard, cateTile, reviewCard, rankItem, initRank, renderQuick };
})();

/* ---------- 서브 화면 공통 조각 (UI 확장): 띠 공지 · 필터 단추 · 범위 슬라이더 · 지도 · 목록 · 폼 검사 · 금액 ---------- */
(function () {
  'use strict';
  const { esc, icon } = Kit;

  /* Page-specific strip notice: <body data-notice="..."> */
  function initNotice() {
    const text = document.body.dataset.notice;
    const p = document.querySelector('.top_notice p');
    if (!text || !p) return;
    const m = text.match(/(.*?)(\d{3}-\d{3,4}-\d{4})$/);
    p.innerHTML = m ? esc(m[1]) + '<a href="tel:' + m[2] + '" class="txt_num">' + m[2] + '</a>' : esc(text);
  }

  /* ---------- 금액 · 면적 ---------- */
  const comma = n => Number(n).toLocaleString('ko-KR');
  /* 12000 (만원) → "1억 2,000만원" */
  function won(man) {
    const n = Math.round(Number(man) || 0);
    if (!n) return '';
    const eok = Math.floor(n / 10000), rest = n % 10000;
    return (eok ? eok + '억' : '') + (eok && rest ? ' ' : '') + (rest ? comma(rest) + '만' : '') + '원';
  }
  const m2 = py => (Number(py) * 3.3058).toFixed(1);

  /* ---------- 한 줄 필터 단추 + 작은 레이어 ---------- */
  function initFilters(bar) {
    const btns = [...bar.querySelectorAll('.flt_btn[aria-controls]')];
    const close = (btn, focus) => {
      btn.setAttribute('aria-expanded', 'false');
      document.getElementById(btn.getAttribute('aria-controls')).hidden = true;
      if (focus) btn.focus();
    };
    btns.forEach(btn => btn.addEventListener('click', () => {
      const open = btn.getAttribute('aria-expanded') !== 'true';
      btns.forEach(b => { if (b !== btn) close(b); });
      btn.setAttribute('aria-expanded', String(open));
      const layer = document.getElementById(btn.getAttribute('aria-controls'));
      layer.hidden = !open;
      if (open) {
        layer.style.setProperty('--shift', '0px');
        const r = layer.getBoundingClientRect();
        const over = r.right - (document.documentElement.clientWidth - 12);
        if (over > 0) layer.style.setProperty('--shift', -over + 'px');
      }
    }));
    document.addEventListener('click', e => {
      if (!bar.contains(e.target) && document.contains(e.target)) btns.forEach(b => close(b));
    });
    bar.addEventListener('keydown', e => {
      if (e.key !== 'Escape') return;
      const open = btns.find(b => b.getAttribute('aria-expanded') === 'true');
      if (open) close(open, true);
    });
    bar.querySelectorAll('[data-flt-close]').forEach(b => b.addEventListener('click', () => {
      const btn = btns.find(x => x.getAttribute('aria-controls') === b.closest('.flt_layer').id);
      close(btn, true);
    }));
  }
  /* Button summary: "지역 · 범어동" */
  function setSummary(btn, label, value) {
    btn.querySelector('.flt_val').textContent = value ? ' · ' + value : '';
    btn.dataset.on = String(!!value);
    btn.setAttribute('aria-label', label + (value ? ' · ' + value : ' · 전체') + ' 조건 열기');
  }

  /* Toggle chips (aria-pressed); single=true keeps one */
  function initChips(box, onChange, single) {
    box.addEventListener('click', e => {
      const chip = e.target.closest('.chip[aria-pressed]');
      if (!chip) return;
      const on = chip.getAttribute('aria-pressed') !== 'true';
      if (single) box.querySelectorAll('.chip[aria-pressed]').forEach(c => c.setAttribute('aria-pressed', 'false'));
      chip.setAttribute('aria-pressed', String(single ? true : on));
      if (onChange) onChange(pressed(box));
    });
  }
  const pressed = box => [...box.querySelectorAll('.chip[aria-pressed="true"]')].map(c => c.dataset.val);

  /* ---------- 양쪽 손잡이 범위 슬라이더 + 숫자 칸 ---------- */
  function rangeSlider(box, opt) {
    const [lo, hi] = box.querySelectorAll('input[type=range]');
    const [nLo, nHi] = box.querySelectorAll('input[type=number]');
    const fill = box.querySelector('.range_fill');
    const note = box.querySelector('.range_note');
    const set = (a, b, from, silent) => {
      a = Math.max(opt.min, Math.min(a, opt.max)); b = Math.max(opt.min, Math.min(b, opt.max));
      if (a > b) { if (from === 'lo') b = a; else a = b; }
      lo.value = a; hi.value = b; nLo.value = a; nHi.value = b;
      const p = v => ((v - opt.min) / (opt.max - opt.min)) * 100;
      fill.style.setProperty('--from', p(a) + '%');
      fill.style.setProperty('--to', p(b) + '%');
      lo.setAttribute('aria-valuetext', opt.fmt(a)); hi.setAttribute('aria-valuetext', opt.fmt(b));
      if (note && opt.note) note.textContent = opt.note(a, b);
      const all = a === opt.min && b === opt.max;
      if (opt.onChange && !silent) opt.onChange(a, b, all);
    };
    lo.addEventListener('input', () => set(+lo.value, +hi.value, 'lo'));
    hi.addEventListener('input', () => set(+lo.value, +hi.value, 'hi'));
    nLo.addEventListener('change', () => set(+nLo.value, +nHi.value, 'lo'));
    nHi.addEventListener('change', () => set(+nLo.value, +nHi.value, 'hi'));
    set(opt.from != null ? opt.from : opt.min, opt.to != null ? opt.to : opt.max, null, true);
    return { reset: () => set(opt.min, opt.max), set };
  }

  /* ---------- 지도 (그림 + 확대 · 끌기 · 처음 위치) ----------
     .map_box > .map_view > .map_layer(그림 + 핀), .map_ctrl [data-zoom="in|out|reset"] [data-zoom-val] */
  function initMap(box, opt) {
    const o = Object.assign({ min: 1, max: 3, start: 1, cx: 50, cy: 50, onZoom: null, onPick: null }, opt);
    const view = box.querySelector('.map_view');
    const layer = box.querySelector('.map_layer');
    const val = box.querySelector('[data-zoom-val]');
    let z = o.start, tx = 0, ty = 0;
    const clamp = () => {
      const w = view.clientWidth, h = view.clientHeight;
      const maxX = (w * z - w) / 2, maxY = (h * z - h) / 2;
      tx = Math.max(-maxX, Math.min(maxX, tx));
      ty = Math.max(-maxY, Math.min(maxY, ty));
    };
    const apply = () => {
      clamp();
      layer.style.transform = 'translate3d(' + tx + 'px,' + ty + 'px,0) scale(' + z + ')';
      box.style.setProperty('--z', z);
      if (val) val.textContent = Math.round(z * 100) + '%';
      if (o.onZoom) o.onZoom(z);
    };
    const center = (cx, cy) => {
      tx = (50 - cx) / 100 * view.clientWidth * z;
      ty = (50 - cy) / 100 * view.clientHeight * z;
    };
    const zoomTo = (nz, cx, cy) => {
      z = Math.max(o.min, Math.min(o.max, nz));
      if (cx != null) center(cx, cy);
      apply();
    };
    view.addEventListener('wheel', e => {
      e.preventDefault();
      const nz = Math.max(o.min, Math.min(o.max, z * (e.deltaY < 0 ? 1.15 : 1 / 1.15)));
      const r = view.getBoundingClientRect();
      const mx = e.clientX - r.left - r.width / 2, my = e.clientY - r.top - r.height / 2;
      tx = mx - (mx - tx) * (nz / z); ty = my - (my - ty) * (nz / z);
      z = nz; apply();
    }, { passive: false });
    let drag = null;
    view.addEventListener('pointerdown', e => {
      if (e.target.closest('a, button')) return;
      drag = { x: e.clientX, y: e.clientY, tx, ty, moved: false };
      view.setPointerCapture(e.pointerId);
    });
    view.addEventListener('pointermove', e => {
      if (!drag) return;
      const dx = e.clientX - drag.x, dy = e.clientY - drag.y;
      if (Math.abs(dx) + Math.abs(dy) > 5) drag.moved = true;
      if (!drag.moved) return;
      box.dataset.drag = 'true';
      tx = drag.tx + dx; ty = drag.ty + dy; apply();
    });
    view.addEventListener('pointerup', e => {
      const d = drag; drag = null; box.dataset.drag = 'false';
      if (!d || d.moved || !o.onPick) return;
      const r = layer.getBoundingClientRect();
      o.onPick((e.clientX - r.left) / r.width * 100, (e.clientY - r.top) / r.height * 100);
    });
    box.querySelectorAll('[data-zoom]').forEach(b => b.addEventListener('click', () => {
      const k = b.dataset.zoom;
      if (k === 'in') zoomTo(z * 1.3);
      else if (k === 'out') zoomTo(z / 1.3);
      else { tx = 0; ty = 0; z = o.start; center(o.cx, o.cy); apply(); }
    }));
    requestAnimationFrame(() => { center(o.cx, o.cy); apply(); });
    window.addEventListener('resize', apply);
    return { zoomTo, get z() { return z; } };
  }
  /* Pin markup in % of the layer */
  function pin(x, y, html, attrs, cls) {
    return '<' + (attrs.indexOf('href=') >= 0 ? 'a' : 'button type="button"') + ' class="map_pin ' + (cls || '') + '" ' + attrs + ' data-x="' + x + '" data-y="' + y + '">' + html + '</' + (attrs.indexOf('href=') >= 0 ? 'a' : 'button') + '>';
  }
  /* position pins from data-x/y (style via CSS custom props) */
  function placePins(root) {
    root.querySelectorAll('[data-x]').forEach(p => {
      p.style.setProperty('--x', p.dataset.x + '%');
      p.style.setProperty('--y', p.dataset.y + '%');
    });
  }
  const reShort = it => it.sale ? it.type + ' ' + it.price[0][1] : (it.rent ? it.type + ' ' + comma(it.dep) + '/' + comma(it.rent) : it.type + ' ' + it.price[0][1]);

  /* ---------- 목록: 불러오는 중 → 그림, 빈 · 오류, 더 보기 ---------- */
  function initList(cfg) {
    const { list, render, count, more, per, emptyText } = cfg;
    let items = [], shown = 0;
    const skeleton = n => Array.from({ length: n }, () => '<li class="skel_box" aria-hidden="true"><span class="skel_img"></span><span class="skel_line"></span><span class="skel_line sm"></span></li>').join('');
    const draw = reset => {
      const next = items.slice(shown, shown + per);
      const html = next.map((it, i) => '<li data-reveal data-reveal-delay="' + Math.min(i % 4, 3) + '">' + render(it) + '</li>').join('');
      if (reset) list.innerHTML = html; else list.insertAdjacentHTML('beforeend', html);
      shown += next.length;
      if (more) more.hidden = shown >= items.length;
      App.reveal(list);
      if (cfg.after) cfg.after(items.slice(0, shown));
    };
    const set = data => {
      list.setAttribute('aria-busy', 'true');
      list.innerHTML = skeleton(Math.min(per, 4));
      if (more) more.hidden = true;
      if (Kit.forcedState === 'loading') return Promise.resolve();
      return App.fakeFetch(data, 300 + Math.random() * 300).then(d => {
        list.setAttribute('aria-busy', 'false');
        items = d; shown = 0;
        if (count) count.textContent = Kit.forcedState ? 0 : d.length;
        if (Kit.forcedState === 'error' || Kit.forcedState === 'empty' || !d.length) {
          list.innerHTML = '<li class="state_li">' + Kit.stateMessage(Kit.forcedState === 'error', emptyText) + '</li>';
          if (cfg.after) cfg.after([]);
          return;
        }
        draw(true);
      });
    };
    if (more) more.addEventListener('click', () => draw(false));
    list.addEventListener('click', e => {
      if (!e.target.closest('[data-retry]')) return;
      const u = new URL(location.href); u.searchParams.delete('state'); location.href = u.toString();
    });
    return { set };
  }

  /* ---------- 폼 검사 ---------- */
  const CHECK = {
    phone: v => /^0\d{1,2}-?\d{3,4}-?\d{4}$/.test(v) || '전화번호 형식으로 입력해 주세요. (예: 010-1234-5678)',
    name: v => (v.length >= 2 && v.length <= 20) || '2~20자로 입력해 주세요.'
  };
  function setError(field, msg) {
    const box = field.closest('.form_group') || field.parentElement;
    let err = box.querySelector('.err_txt');
    if (!msg) { field.removeAttribute('aria-invalid'); if (err) err.remove(); return; }
    if (!err) {
      err = document.createElement('p');
      err.className = 'err_txt';
      err.id = (field.id || field.name) + '_err';
      box.appendChild(err);
    }
    err.innerHTML = icon('bx-error-circle') + esc(msg);
    field.setAttribute('aria-invalid', 'true');
    const ids = (field.getAttribute('aria-describedby') || '').split(' ').filter(x => x && x !== err.id);
    field.setAttribute('aria-describedby', ids.concat(err.id).join(' '));
  }
  const josa = (word, a, b) => { const c = word.charCodeAt(word.length - 1) - 0xac00; return (c >= 0 && c % 28) ? a : b; };
  function checkField(f) {
    if (f.closest('[hidden]') || f.disabled) { setError(f, ''); return true; }
    const label = f.dataset.label || (f.labels && f.labels[0] ? f.labels[0].textContent.replace('*', '').trim() : '이 항목');
    const v = f.type === 'checkbox' ? f.checked : (f.type === 'radio' ? !!(f.form && f.form.querySelector('[name="' + f.name + '"]:checked')) : f.value.trim());
    if (f.required && !v) {
      setError(f, f.type === 'checkbox' ? label + '에 동의해 주세요.' : label + josa(label, '을', '를') + (f.type === 'radio' || f.tagName === 'SELECT' ? ' 골라 주세요.' : ' 입력해 주세요.'));
      return false;
    }
    const rule = f.dataset.check && CHECK[f.dataset.check];
    const res = rule && v ? rule(v) : true;
    setError(f, res === true ? '' : res);
    return res === true;
  }
  function checkForm(form) {
    const fields = [...form.querySelectorAll('[required], [data-check]')];
    const bad = fields.filter(f => !checkField(f));
    if (bad.length) {
      bad[0].focus();
      App.toast('필수 항목 ' + bad.length + '개를 확인해 주세요');
    }
    return !bad.length;
  }
  function liveCheck(form) {
    form.addEventListener('change', e => { if (e.target.matches('[required], [data-check]') && e.target.hasAttribute('aria-invalid')) checkField(e.target); });
    form.addEventListener('input', e => { if (e.target.hasAttribute('aria-invalid')) checkField(e.target); });
  }
  /* "금액: 1억 2,000만원" under money inputs, "= 46.3㎡" under area */
  function bindHelpers(root) {
    root.querySelectorAll('input[data-won]').forEach(inp => {
      const out = document.getElementById(inp.dataset.won);
      const upd = () => { out.textContent = '금액: ' + (won(inp.value) || '- 만원'); };
      inp.addEventListener('input', upd); upd();
    });
    root.querySelectorAll('input[data-m2]').forEach(inp => {
      const out = document.getElementById(inp.dataset.m2);
      const upd = () => { out.textContent = inp.value > 0 ? '= ' + m2(inp.value) + '㎡' : '= ㎡ 자동 표시'; };
      inp.addEventListener('input', upd); upd();
    });
    root.querySelectorAll('[data-count]').forEach(inp => {
      const out = document.getElementById(inp.dataset.count);
      const upd = () => { out.textContent = inp.value.length + ' / ' + inp.maxLength; };
      inp.addEventListener('input', upd); upd();
    });
  }
  /* Linked selects 시·도 → 시·군·구 → 동 */
  function bindRegion(sido, gu, dong, onChange) {
    const fill = (sel, list, all) => {
      sel.innerHTML = '<option value="">' + all + '</option>' + list.map(v => '<option>' + esc(v) + '</option>').join('');
      sel.disabled = !list.length;
    };
    sido.addEventListener('change', () => {
      fill(gu, sido.value ? Object.keys(MOCK.region[sido.value]) : [], '시 · 군 · 구');
      if (dong) fill(dong, [], '읍 · 면 · 동');
      if (onChange) onChange();
    });
    gu.addEventListener('change', () => {
      if (dong) fill(dong, gu.value ? MOCK.region[sido.value][gu.value] : [], '읍 · 면 · 동');
      if (onChange) onChange();
    });
    if (dong) dong.addEventListener('change', () => { if (onChange) onChange(); });
    const set = (a, b, c) => {
      sido.value = a; sido.dispatchEvent(new Event('change'));
      gu.value = b; gu.dispatchEvent(new Event('change'));
      if (dong && c) { dong.value = c; dong.dispatchEvent(new Event('change')); }
    };
    return { set };
  }

  function copy(text, msg) {
    const done = () => App.toast(msg || '주소를 복사했어요');
    if (navigator.clipboard) navigator.clipboard.writeText(text).then(done, done); else done();
  }

  Object.assign(window.UI, { initNotice, won, m2, comma, initFilters, setSummary, initChips, pressed, rangeSlider, initMap, pin, placePins, reShort, initList, checkForm, liveCheck, setError, bindHelpers, bindRegion, copy });
  document.addEventListener('DOMContentLoaded', initNotice);
})();

/* ---------- 프랜차이즈 조건 (S-03 · S-04 공통): 권리금 · 창업예산 · 월수익 · '양도'만 · 검색어 ---------- */
(function () {
  'use strict';
  const RANGE = {
    prem: { lt1: [0, 9999], '1to2': [10000, 19999], '2to5': [20000, 49999], gt5: [50000, Infinity] },
    cost: { lt1: [0, 9999], '1to2': [10000, 19999], '2to3': [20000, 29999], gt3: [30000, Infinity] },
    profit: { lt500: [1, 499], '500to1000': [500, 999], gt1000: [1000, Infinity] }
  };
  const FIELD = { prem: 'pNum', cost: 'cNum', profit: 'profitNum' };
  const LABEL = { prem: '권리금', cost: '창업예산', profit: '월수익' };
  function frMatch(it, st) {
    for (const g of ['prem', 'cost', 'profit']) {
      if (!st[g].length) continue;
      const v = it[FIELD[g]] || 0;
      if (!st[g].some(k => v >= RANGE[g][k][0] && v <= RANGE[g][k][1])) return false;
    }
    if (st.transfer && it.kind !== 'fr') return false;
    if (st.q) {
      const hay = [it.title, it.brand, it.cate, it.city, it.id].join(' ').toLowerCase();
      if (hay.indexOf(st.q.toLowerCase()) < 0) return false;
    }
    return true;
  }
  /* rec first, then latest (array order) */
  const frSort = list => list.filter(i => i.rec).concat(list.filter(i => !i.rec));
  function initFrFilters(root, onChange) {
    const st = { prem: [], cost: [], profit: [], transfer: false, q: App.getParam('q') || '' };
    const bar = root.querySelector('[data-filter]');
    UI.initFilters(bar);
    const sum = g => {
      const btn = bar.querySelector('[data-sum="' + g + '"]');
      const txt = [...bar.querySelectorAll('[data-group="' + g + '"] .chip[aria-pressed="true"]')].map(c => c.textContent);
      UI.setSummary(btn, LABEL[g], txt.length > 1 ? txt[0] + ' 외 ' + (txt.length - 1) : txt[0]);
    };
    bar.querySelectorAll('[data-group]').forEach(box => UI.initChips(box, vals => {
      st[box.dataset.group] = vals; sum(box.dataset.group); onChange(st);
    }));
    const search = root.querySelector('[data-search]');
    const input = search.querySelector('input');
    input.value = st.q;
    search.addEventListener('submit', e => { e.preventDefault(); st.q = input.value.trim(); onChange(st); });
    const tr = root.querySelector('[data-transfer]');
    tr.addEventListener('change', () => { st.transfer = tr.checked; onChange(st); });
    bar.querySelector('[data-reset]').addEventListener('click', () => {
      bar.querySelectorAll('.chip[aria-pressed="true"]').forEach(c => c.setAttribute('aria-pressed', 'false'));
      ['prem', 'cost', 'profit'].forEach(g => { st[g] = []; sum(g); });
      st.q = ''; input.value = ''; st.transfer = false; tr.checked = false;
      onChange(st);
    });
    ['prem', 'cost', 'profit'].forEach(sum);
    return st;
  }
  Object.assign(window.UI, { frMatch, frSort, initFrFilters });
})();

/* ---------- 창업후기 · 전문가 진단 카드 (S-09 목록 · 상세 연관) ---------- */
(function () {
  'use strict';
  const { esc, imgPath } = Kit;
  function storyCard(it) {
    const rep = it.type === 'report';
    return '<article class="story_card' + (rep ? ' report' : '') + '">' +
      '<div class="story_img"><img src="' + imgPath(it.img) + '" alt="" width="600" height="420" loading="lazy">' +
      (rep ? '<span class="story_tag">전문가 진단</span>' : '') + '</div>' +
      '<div class="story_body"><p class="story_cate">' + esc(it.cate) + ' · ' + (rep ? '전문가 진단' : '창업후기') + '</p>' +
      '<h3 class="story_tit"><a class="card_link" ' + UI.href('reviewDetail', { id: it.id }) + '>' + esc(it.title) + '</a></h3>' +
      '<p class="story_sum">' + esc(it.sum) + '</p></div></article>';
  }
  Object.assign(window.UI, { storyCard });
})();

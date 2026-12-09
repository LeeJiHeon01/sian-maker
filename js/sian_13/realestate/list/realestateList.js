/* S-02 부동산 목록 · 지도 — 한 줄 필터 → 목록 · 지도 함께 갱신, 지도 확대 160% 미만은 동 묶음 「매물 N」, 이상은 가격 핀(→ 상세)
   목록 카드를 가리키면 그 핀 강조, 지도 전체 보기, 모바일 목록 / 지도 전환 */
(function () {
  'use strict';
  const { esc } = Kit;
  const BIZ = ['shop', 'office', 'factory', 'land'];
  const FLOOR = { b1: it => it.floorKey === 'b1', 1: it => it.floorKey === '1', 2: it => it.floorKey === '2', low: it => ['1', '2', 'b1'].indexOf(it.floorKey) >= 0, mid: it => it.floorKey === 'mid', high: it => it.floorKey === 'high' };

  document.addEventListener('DOMContentLoaded', () => {
    const bar = document.querySelector('[data-filter]');
    const st = { sido: '', gu: '', dong: '', type: [], trade: [], dep: null, rent: null, size: null, year: null, floor: [], opt: [], deal: false, sort: 'new' };
    UI.initFilters(bar);

    /* 매물 유형 칩 */
    const typeBoxes = bar.querySelectorAll('[data-group="type"]');
    typeBoxes.forEach(box => {
      const list = MOCK.reType.filter(t => t.key !== 'all' && (box.dataset.of === 'biz') === (BIZ.indexOf(t.key) >= 0));
      box.innerHTML = list.map(t => '<button class="chip" type="button" aria-pressed="false" data-val="' + t.key + '">' + t.name + '</button>').join('');
    });
    const typeName = k => MOCK.reType.find(t => t.key === k).name;
    const preType = App.getParam('type');
    if (preType) { const c = bar.querySelector('[data-group="type"] [data-val="' + preType + '"]'); if (c) { c.setAttribute('aria-pressed', 'true'); st.type = [preType]; } }

    const sumOf = (g, label, vals, nameFn) => {
      const btn = bar.querySelector('[data-sum="' + g + '"]');
      const names = vals.map(nameFn || (v => v));
      UI.setSummary(btn, label, names.length > 1 ? names[0] + ' 외 ' + (names.length - 1) : names[0]);
    };
    const groupVals = g => [].concat.apply([], [...bar.querySelectorAll('[data-group="' + g + '"]')].map(UI.pressed));
    bar.querySelectorAll('[data-group]').forEach(box => UI.initChips(box, () => {
      const g = box.dataset.group;
      st[g] = groupVals(g);
      if (g === 'type') {
        sumOf('type', '매물 유형', st.type, typeName);
        bar.querySelector('[data-res-opts]').hidden = !st.type.some(k => BIZ.indexOf(k) < 0);
      }
      if (g === 'trade') { sumOf('trade', '거래 유형', st.trade); tradePrice(); }
      if (g === 'floor') sumOf('floor', '층수', st.floor, v => bar.querySelector('[data-group="floor"] [data-val="' + v + '"]').textContent);
      if (g === 'opt') sumOf('opt', '상세조건', st.opt.length ? [st.opt.length + '개'] : []);
      draw();
    }));

    /* 지역 */
    const region = UI.bindRegion(document.getElementById('rg_sido'), document.getElementById('rg_gu'), document.getElementById('rg_dong'), () => {
      st.sido = document.getElementById('rg_sido').value;
      st.gu = document.getElementById('rg_gu').value;
      st.dong = document.getElementById('rg_dong').value;
      UI.setSummary(bar.querySelector('[data-sum="region"]'), '지역', st.dong || st.gu || st.sido);
      draw();
      const p = MOCK.dongPos[st.dong];
      if (p && map) map.zoomTo(2, p[0], p[1]);
    });

    /* 가격 · 면적 · 사용승인일 슬라이더 */
    const man = v => v >= 10000 ? UI.won(v).replace('원', '') : UI.comma(v) + '만';
    const priceBox = bar.querySelector('[data-range="dep"]');
    let depMax = 10000;
    const dep = UI.rangeSlider(priceBox, { min: 0, max: 10000, fmt: man, onChange: (a, b, all) => { st.dep = all ? null : [a, b]; priceSum(); draw(); } });
    const rent = UI.rangeSlider(bar.querySelector('[data-range="rent"]'), { min: 0, max: 500, fmt: v => v + '만', onChange: (a, b, all) => { st.rent = all ? null : [a, b]; priceSum(); draw(); } });
    function priceSum() {
      const lbl = bar.querySelector('[data-price-lbl]').textContent;
      const parts = [];
      if (st.dep) parts.push(man(st.dep[0]) + '~' + man(st.dep[1]));
      if (st.rent) parts.push('월세 ' + st.rent[0] + '~' + st.rent[1] + '만');
      UI.setSummary(bar.querySelector('[data-sum="price"]'), lbl, parts.join(' · '));
    }
    /* 매매만 고르면 매매가, 아니면 보증금 */
    function tradePrice() {
      const sale = st.trade.length === 1 && st.trade[0] === '매매';
      const lbl = sale ? '매매가' : '보증금';
      bar.querySelector('[data-price-lbl]').textContent = lbl;
      bar.querySelector('[data-price-tit]').textContent = lbl + ' (만원)';
      bar.querySelector('[data-range="rent"]').hidden = sale || (st.trade.length > 0 && st.trade.indexOf('월세') < 0);
      const max = sale ? 150000 : 10000;
      if (max !== depMax) {
        depMax = max;
        priceBox.querySelectorAll('input').forEach(i => { i.max = max; i.step = sale ? 5000 : 500; });
        priceBox.querySelector('[data-mid]').textContent = sale ? '7억 5,000만' : '5,000만';
        priceBox.querySelector('[data-end]').textContent = sale ? '15억~' : '1억~';
        dep.set(0, max);
      }
    }
    const pyNote = (a, b) => '약 ' + UI.m2(a) + '㎡ ~ ' + UI.m2(b) + '㎡ (1평 = 3.3058㎡)';
    const size = UI.rangeSlider(bar.querySelector('[data-range="size"]'), { min: 0, max: 100, fmt: v => v + '평', note: pyNote,
      onChange: (a, b, all) => { st.size = all ? null : [a, b]; UI.setSummary(bar.querySelector('[data-sum="size"]'), '면적', all ? '' : a + '~' + b + '평'); draw(); } });
    const yLbl = v => v === 0 ? '최소' : (v === 35 ? '최대' : v + '년');
    const year = UI.rangeSlider(bar.querySelector('[data-range="year"]'), { min: 0, max: 35, fmt: yLbl,
      onChange: (a, b, all) => { st.year = all ? null : [a, b]; UI.setSummary(bar.querySelector('[data-sum="year"]'), '사용승인일', all ? '' : yLbl(a) + '~' + yLbl(b)); draw(); } });

    const dealChk = bar.querySelector('[data-deal]');
    dealChk.addEventListener('change', () => { st.deal = dealChk.checked; draw(); });
    document.getElementById('re_sort').addEventListener('change', e => { st.sort = e.target.value; draw(); });
    bar.querySelector('[data-reset]').addEventListener('click', () => {
      bar.querySelectorAll('.chip[aria-pressed="true"]').forEach(c => c.setAttribute('aria-pressed', 'false'));
      Object.assign(st, { type: [], trade: [], floor: [], opt: [], deal: false });
      dealChk.checked = false;
      ['type', 'trade', 'floor', 'opt'].forEach(g => UI.setSummary(bar.querySelector('[data-sum="' + g + '"]'), bar.querySelector('[data-sum="' + g + '"] span').textContent, ''));
      bar.querySelector('[data-res-opts]').hidden = true;
      region.set('', '');
      tradePrice(); dep.reset(); rent.reset(); size.reset(); year.reset();
      draw();
    });

    /* 거르기 */
    const match = it => {
      if (st.sido && (st.sido === '경상북도') !== !!it.far) return false;
      if (st.gu && it.gu !== st.gu) return false;
      if (st.dong && it.dong !== st.dong) return false;
      if (st.type.length && st.type.indexOf(it.typeKey) < 0) return false;
      if (st.trade.length && st.trade.indexOf(it.trade) < 0) return false;
      if (st.dep) { const v = it.trade === '매매' ? it.sale : it.dep; if (v < st.dep[0] || v > st.dep[1]) return false; }
      if (st.rent && (it.rent < st.rent[0] || it.rent > st.rent[1])) return false;
      if (st.size && (it.py < st.size[0] || it.py > st.size[1])) return false;
      if (st.year && (it.years < st.year[0] || it.years > st.year[1])) return false;
      if (st.floor.length && !st.floor.some(f => FLOOR[f](it))) return false;
      if (st.opt.indexOf('park') >= 0 && !it.park) return false;
      if (st.opt.indexOf('elev') >= 0 && !it.elev) return false;
      if (st.deal && it.badges.indexOf('deal') < 0) return false;
      const q = App.getParam('q');
      if (q && [it.title, it.area, it.type].join(' ').indexOf(q) < 0) return false;
      return true;
    };
    const SORT = { new: null, dep: (a, b) => a.dep - b.dep, rent: (a, b) => a.rent - b.rent, size: (a, b) => b.py - a.py };

    /* 지도 */
    const mapBox = document.querySelector('[data-map]');
    const pinsEl = mapBox.querySelector('[data-pins]');
    let shown = [], near = false;
    function drawPins() {
      const onMap = shown.filter(it => it.x);
      if (!near) {
        const groups = {};
        onMap.forEach(it => { (groups[it.dong] = groups[it.dong] || []).push(it); });
        pinsEl.innerHTML = Object.keys(groups).map(d => {
          const g = groups[d], p = MOCK.dongPos[d] || [g[0].x, g[0].y];
          return g.length > 1
            ? UI.pin(p[0], p[1], esc(d) + ' <b>매물 ' + g.length + '</b>', 'data-dong="' + esc(d) + '" aria-label="' + esc(d) + ' 매물 ' + g.length + '건, 눌러서 확대"', 'group')
            : UI.pin(g[0].x, g[0].y, esc(UI.reShort(g[0])), 'href="' + UI.url('detail', { kind: 're', id: g[0].id }) + '" data-pin="' + g[0].id + '" aria-label="' + esc(g[0].title) + ' 상세 보기"');
        }).join('');
      } else {
        pinsEl.innerHTML = onMap.map(it => UI.pin(it.x, it.y, esc(UI.reShort(it)), 'href="' + UI.url('detail', { kind: 're', id: it.id }) + '" data-pin="' + it.id + '" aria-label="' + esc(it.title) + ' 상세 보기"')).join('');
      }
      UI.placePins(pinsEl);
    }
    const map = UI.initMap(mapBox, { max: 3, start: 1.3, cx: 52, cy: 58, onZoom: z => { const n = z >= 1.6; if (n !== near) { near = n; drawPins(); } } });
    pinsEl.addEventListener('click', e => {
      const g = e.target.closest('[data-dong]');
      if (!g) return;
      const p = MOCK.dongPos[g.dataset.dong];
      map.zoomTo(2.2, p[0], p[1]);
    });

    /* 목록 */
    const ul = document.querySelector('[data-list]');
    const list = UI.initList({
      list: ul,
      count: document.querySelector('[data-count]'),
      more: document.querySelector('[data-more]'),
      per: 10,
      render: it => UI.reCard(it, { row: true }),
      emptyText: '조건에 맞는 부동산 매물이 없습니다. 조건을 줄이거나 초기화해 보세요.',
      after: () => drawPins()
    });
    function draw() {
      shown = MOCK.reAll.filter(match);
      if (SORT[st.sort]) shown = shown.slice().sort(SORT[st.sort]);
      list.set(shown);
    }
    /* 목록 카드를 가리키면 핀 강조 */
    const hot = (id, on) => {
      const p = pinsEl.querySelector('[data-pin="' + id + '"]');
      if (p) p.dataset.hot = String(on);
    };
    ['mouseover', 'focusin'].forEach(ev => ul.addEventListener(ev, e => { const c = e.target.closest('[data-id]'); if (c) hot(c.dataset.id, true); }));
    ['mouseout', 'focusout'].forEach(ev => ul.addEventListener(ev, e => { const c = e.target.closest('[data-id]'); if (c) hot(c.dataset.id, false); }));

    /* 지도 전체 보기 · 모바일 전환 */
    const split = document.querySelector('.re_split');
    const full = mapBox.querySelector('[data-full]');
    full.addEventListener('click', () => {
      const on = full.getAttribute('aria-pressed') !== 'true';
      full.setAttribute('aria-pressed', String(on));
      full.querySelector('span').textContent = on ? '목록 함께 보기' : '지도 전체 보기';
      split.dataset.full = String(on);
      setTimeout(() => window.dispatchEvent(new Event('resize')), 350);
    });
    const tg = document.querySelector('[data-toggle-view]');
    tg.addEventListener('click', () => {
      const toList = split.dataset.view !== 'list';
      split.dataset.view = toList ? 'list' : 'map';
      tg.setAttribute('aria-pressed', String(toList));
      tg.innerHTML = Kit.icon(toList ? 'bx-map' : 'bx-list-ul') + '<span>' + (toList ? '지도 보기' : '목록 보기') + '</span>';
      window.dispatchEvent(new Event('resize'));
    });

    if (preType) sumOf('type', '매물 유형', st.type, typeName);
    draw();
  });
})();

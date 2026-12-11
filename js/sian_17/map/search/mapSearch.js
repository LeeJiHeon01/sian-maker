/* S-14 지도로 찾기 — 종류 탭 · 한 줄 필터 → 지도 · 목록 함께 갱신
   지도: 프랜차이즈 = 시 · 군 원(누르면 목록이 그 시 · 군만), 부동산 = 구 · 시 묶음 → 160% 이상이면 동 묶음 · 가격 핀(→ 상세) */
(function () {
  'use strict';
  const { esc, icon } = Kit;
  /* 지역 지도 위 위치 (%) */
  const CITY = { daegu: ['대구', 55, 60], gumi: ['구미', 22, 22], gyeongsan: ['경산', 84, 50], chilgok: ['칠곡', 36, 48] };
  const CITY_NAME = { daegu: '대구광역시', gumi: '경상북도 구미시', gyeongsan: '경상북도 경산시', chilgok: '경상북도 칠곡군' };
  const GU = { 수성구: [59, 73], 달서구: [48, 76], 중구: [53, 69], 구미시: [25, 28], 경산시: [86, 57] };
  /* 대구 시내 지도 좌표 → 지역 지도 좌표 */
  const toRegion = (x, y) => [42.5 + x * 0.25, 55.5 + y * 0.25];
  const PREM = { lt1: [0, 9999], '1to2': [10000, 19999], '2to5': [20000, 49999], gt5: [50000, Infinity] };

  document.addEventListener('DOMContentLoaded', () => {
    const bar = document.querySelector('[data-filter]');
    const st = { kind: 'all', cate: [], rtype: [], trade: [], prem: [], dep: null, rent: null, size: null, sido: '', gu: '', dong: '', city: '', brand: '', sort: 'new' };
    UI.initFilters(bar);

    bar.querySelector('[data-group="cate"]').innerHTML = MOCK.frCate.filter(c => c.key !== 'all').map(c => '<button class="chip" type="button" aria-pressed="false" data-val="' + c.key + '">' + c.name + '</button>').join('');
    bar.querySelector('[data-group="rtype"]').innerHTML = MOCK.reType.filter(c => c.key !== 'all').map(c => '<button class="chip" type="button" aria-pressed="false" data-val="' + c.key + '">' + c.name + '</button>').join('');
    const vals = g => [].concat.apply([], [...bar.querySelectorAll('[data-group="' + g + '"]')].map(UI.pressed));
    const sum = () => {
      const s = (g, label, list) => UI.setSummary(bar.querySelector('[data-sum="' + g + '"]'), label, list.length > 1 ? list[0] + ' 외 ' + (list.length - 1) : list[0]);
      const name = (g, v) => bar.querySelector('[data-group="' + g + '"] [data-val="' + v + '"]').textContent;
      s('type', '매물 유형', st.cate.map(v => name('cate', v)).concat(st.rtype.map(v => name('rtype', v))));
      s('trade', '거래 유형', st.trade);
      const pr = st.prem.map(v => '권리금 ' + name('prem', v)).concat(st.dep ? ['보증금 ' + st.dep[0] + '~' + st.dep[1] + '만'] : []).concat(st.rent ? ['월세 ' + st.rent[0] + '~' + st.rent[1] + '만'] : []);
      s('price', '가격', pr);
      UI.setSummary(bar.querySelector('[data-sum="size"]'), '면적', st.size ? st.size[0] + '~' + st.size[1] + '평' : '');
    };
    bar.querySelectorAll('[data-group]').forEach(box => UI.initChips(box, () => {
      ['cate', 'rtype', 'trade', 'prem'].forEach(g => { st[g] = vals(g); });
      sum(); draw();
    }));
    const dep = UI.rangeSlider(bar.querySelector('[data-range="dep"]'), { min: 0, max: 10000, fmt: v => v + '만', onChange: (a, b, all) => { st.dep = all ? null : [a, b]; sum(); draw(); } });
    const rent = UI.rangeSlider(bar.querySelector('[data-range="rent"]'), { min: 0, max: 500, fmt: v => v + '만', onChange: (a, b, all) => { st.rent = all ? null : [a, b]; sum(); draw(); } });
    const size = UI.rangeSlider(bar.querySelector('[data-range="size"]'), { min: 0, max: 100, fmt: v => v + '평', note: (a, b) => '약 ' + UI.m2(a) + '㎡ ~ ' + UI.m2(b) + '㎡ (1평 = 3.3058㎡)',
      onChange: (a, b, all) => { st.size = all ? null : [a, b]; sum(); draw(); } });

    /* 지역 */
    const sido = document.getElementById('ms_sido'), guSel = document.getElementById('ms_gu'), dongSel = document.getElementById('ms_dong');
    const region = UI.bindRegion(sido, guSel, dongSel, () => {
      st.sido = sido.value; st.gu = guSel.value; st.dong = dongSel.value;
      UI.setSummary(bar.querySelector('[data-sum="region"]'), '지역', st.dong || st.gu || st.sido);
      const g = GU[st.gu] || (st.gu && CITY[{ 구미시: 'gumi', 경산시: 'gyeongsan', 칠곡군: 'chilgok' }[st.gu]] ? CITY[{ 구미시: 'gumi', 경산시: 'gyeongsan', 칠곡군: 'chilgok' }[st.gu]].slice(1) : null);
      const dp = MOCK.dongPos[st.dong];
      if (dp) { const r = toRegion(dp[0], dp[1]); map.zoomTo(3.2, r[0], r[1]); }
      else if (g) map.zoomTo(2.2, g[0], g[1]);
      else if (st.sido === '대구광역시') map.zoomTo(2, 55, 68);
      draw();
    });
    /* 경상북도 · 대구 기본값 문구 (시 · 도 전체 = 두 지역) */
    sido.querySelector('option[value=""]').textContent = '대구광역시 · 경상북도';
    guSel.querySelector('option').textContent = '시 · 군 · 구 전체';

    /* 거르기 */
    const cityOf = it => it.cityKey;
    const frOk = it => {
      if (st.kind === 're') return false;
      if (st.trade.length && st.trade.indexOf('양도') < 0) return false;
      if (st.trade.indexOf('양도') >= 0 && it.kind !== 'fr') return false;
      if (st.cate.length && st.cate.indexOf(it.cateKey) < 0) return false;
      if (!st.cate.length && st.rtype.length) return false;
      if (st.prem.length && !st.prem.some(k => it.pNum >= PREM[k][0] && it.pNum <= PREM[k][1])) return false;
      if (st.size && (it.py < st.size[0] || it.py > st.size[1])) return false;
      if (st.sido === '대구광역시' && cityOf(it) !== 'daegu') return false;
      if (st.sido === '경상북도' && cityOf(it) === 'daegu') return false;
      if (st.gu && st.sido === '경상북도' && CITY_NAME[cityOf(it)].indexOf(st.gu) < 0) return false;
      if (st.city && cityOf(it) !== st.city) return false;
      if (st.brand && it.brand !== st.brand) return false;
      return true;
    };
    const reOk = it => {
      if (st.kind === 'fr' || st.city || st.brand) return false;
      const reTrades = st.trade.filter(t => t !== '양도');
      if (st.trade.length && !reTrades.length) return false;
      if (reTrades.length && reTrades.indexOf(it.trade) < 0) return false;
      if (st.rtype.length && st.rtype.indexOf(it.typeKey) < 0) return false;
      if (!st.rtype.length && st.cate.length) return false;
      if (st.dep && (it.dep < st.dep[0] || it.dep > st.dep[1])) return false;
      if (st.rent && (it.rent < st.rent[0] || it.rent > st.rent[1])) return false;
      if (st.size && (it.py < st.size[0] || it.py > st.size[1])) return false;
      if (st.sido === '대구광역시' && it.far) return false;
      if (st.sido === '경상북도' && !it.far) return false;
      if (st.gu && it.gu !== st.gu) return false;
      if (st.dong && it.dong !== st.dong) return false;
      return true;
    };

    /* 지도 */
    const mapBox = document.querySelector('[data-map]');
    const pins = mapBox.querySelector('[data-pins]');
    const note = mapBox.querySelector('[data-scale-note]');
    let near = false, frs = [], res = [];
    function drawPins() {
      let html = '';
      const byCity = {};
      frs.forEach(f => { byCity[cityOf(f)] = (byCity[cityOf(f)] || 0) + 1; });
      Object.keys(byCity).forEach(k => {
        const c = CITY[k];
        html += UI.pin(c[1], c[2], '<span>' + c[0] + '</span><b>' + byCity[k] + '</b>', 'aria-pressed="' + (st.city === k) + '" data-city="' + k + '" aria-label="' + c[0] + ' 프랜차이즈 ' + byCity[k] + '건, 목록을 이 지역으로 거르기"', 'city');
      });
      if (!near) {
        const byGu = {};
        res.forEach(r => { (byGu[r.gu] = byGu[r.gu] || []).push(r); });
        Object.keys(byGu).forEach(g => {
          const p = GU[g];
          if (p) html += UI.pin(p[0], p[1], esc(g) + ' <b>' + byGu[g].length + '</b>', 'data-gu="' + esc(g) + '" aria-label="' + esc(g) + ' 부동산 ' + byGu[g].length + '건, 눌러서 확대"', 'group');
        });
      } else {
        res.filter(r => r.x).forEach(r => {
          const p = toRegion(r.x, r.y);
          html += UI.pin(p[0].toFixed(2), p[1].toFixed(2), esc(UI.reShort(r)), 'href="' + UI.url('detail', { kind: 're', id: r.id }) + '" data-pin="' + r.id + '" aria-label="' + esc(r.title) + ' 상세 보기"');
        });
      }
      pins.innerHTML = html;
      UI.placePins(pins);
      note.textContent = near ? '동 단위 · 축소하면 대구 · 경북 전체' : '대구 · 경북 전체 · 확대하면 동 단위';
    }
    const map = UI.initMap(mapBox, { max: 4, start: 1, onZoom: z => { const n = z >= 1.6; if (n !== near) { near = n; drawPins(); } } });
    pins.addEventListener('click', e => {
      const c = e.target.closest('[data-city]');
      if (c) {
        st.city = st.city === c.dataset.city ? '' : c.dataset.city;
        draw();
        if (st.city && window.matchMedia('(max-width: 768px)').matches) setView('list');
        return;
      }
      const g = e.target.closest('[data-gu]');
      if (g) { const p = GU[g.dataset.gu]; map.zoomTo(2.4, p[0], p[1]); }
    });

    /* 목록 */
    const ul = document.querySelector('[data-list]');
    const list = UI.initList({
      list: ul, count: document.querySelector('[data-count]'), more: document.querySelector('[data-more]'), per: 20,
      render: it => it.type ? UI.reCard(it, { row: true, kind: true }) : UI.frCard(it, { row: true, kind: true }),
      emptyText: '조건에 맞는 매물이 없습니다. 조건을 줄이거나 초기화해 보세요.',
      after: drawPins
    });
    const SORT = {
      price: (a, b) => (a.type ? a.dep : a.pNum) - (b.type ? b.dep : b.pNum),
      rent: (a, b) => (a.rent || 0) - (b.rent || 0),
      size: (a, b) => (b.py || 0) - (a.py || 0)
    };
    const cityOn = document.querySelector('[data-city-on]');
    function draw() {
      frs = MOCK.frAll.filter(frOk);
      res = MOCK.reAll.filter(reOk);
      /* 등록 순서대로 섞기: 번갈아 */
      let mixed = [];
      for (let i = 0; i < Math.max(frs.length, res.length); i++) { if (frs[i]) mixed.push(frs[i]); if (res[i]) mixed.push(res[i]); }
      if (SORT[st.sort]) mixed = mixed.slice().sort(SORT[st.sort]);
      cityOn.hidden = !st.city && !st.brand;
      document.querySelector('[data-city-txt]').textContent = st.brand ? st.brand + ' 프랜차이즈만 보는 중' : (st.city ? CITY[st.city][0] + ' 프랜차이즈만 보는 중' : '');
      list.set(mixed);
    }
    document.querySelector('[data-city-off]').addEventListener('click', () => { st.city = ''; st.brand = ''; draw(); });
    document.getElementById('ms_sort').addEventListener('change', e => { st.sort = e.target.value; draw(); });

    /* 종류 탭: 지도 · 목록 · 필터 항목이 함께 바뀜 */
    Kit.initTabs(document.querySelector('.ms_tabs'), tab => {
      st.kind = tab.dataset.kind;
      document.getElementById('ms_main').setAttribute('aria-labelledby', tab.id);
      document.getElementById('ms_main').hidden = false;
      bar.querySelectorAll('[data-for]').forEach(el => { el.hidden = st.kind !== 'all' && el.dataset.for !== st.kind; });
      draw();
    });

    /* 상단 검색: 역 · 동 → 지도 이동, 브랜드 → 그 브랜드가 있는 시 · 군만 */
    const sForm = document.querySelector('[data-search]');
    sForm.addEventListener('submit', e => {
      e.preventDefault();
      const q = document.getElementById('ms_q').value.trim().replace(/역$/, '');
      if (!q) return;
      const brand = MOCK.brands.find(b => b.indexOf(q) >= 0);
      const dong = Object.keys(MOCK.dongPos).find(d => d.indexOf(q) >= 0 || q.indexOf(d.replace('동', '')) >= 0);
      if (brand) { st.brand = brand; st.city = ''; draw(); App.toast(brand + ' 매물이 있는 시 · 군만 보여요'); }
      else if (dong) { const p = MOCK.dongPos[dong]; const r = toRegion(p[0], p[1]); map.zoomTo(3.2, r[0], r[1]); App.toast(dong + ' 일대로 옮겼어요'); }
      else App.toast('‘' + q + '’에 맞는 역 · 동 · 브랜드가 없어요');
    });

    bar.querySelector('[data-reset]').addEventListener('click', () => {
      bar.querySelectorAll('.chip[aria-pressed="true"]').forEach(c => c.setAttribute('aria-pressed', 'false'));
      Object.assign(st, { cate: [], rtype: [], trade: [], prem: [], city: '', brand: '' });
      dep.reset(); rent.reset(); size.reset();
      region.set('', '');
      map.zoomTo(1, 50, 50);
      sum(); draw();
    });

    /* 닫기 ✕: 이전 화면, 기록이 없으면 메인 */
    document.querySelector('[data-close]').addEventListener('click', e => {
      if (document.referrer && document.referrer.indexOf(location.host) >= 0 && history.length > 1) { e.preventDefault(); history.back(); }
    });

    /* 지도 전체 보기 · 모바일 목록 전환 */
    const split = document.getElementById('ms_main');
    const full = mapBox.querySelector('[data-full]');
    full.addEventListener('click', () => {
      const on = full.getAttribute('aria-pressed') !== 'true';
      full.setAttribute('aria-pressed', String(on));
      full.querySelector('span').textContent = on ? '목록 함께 보기' : '지도 전체 보기';
      split.dataset.full = String(on);
      setTimeout(() => window.dispatchEvent(new Event('resize')), 350);
    });
    const tg = document.querySelector('[data-toggle-view]');
    function setView(v) {
      split.dataset.view = v;
      tg.setAttribute('aria-pressed', String(v === 'list'));
      tg.innerHTML = icon(v === 'list' ? 'bx-map' : 'bx-list-ul') + '<span>' + (v === 'list' ? '지도 보기' : '목록 보기') + '</span>';
    }
    tg.addEventListener('click', () => setView(split.dataset.view === 'list' ? 'map' : 'list'));

    /* 모바일(768 이하): 종류 탭을 필터 줄 맨 앞으로 옮김 */
    const tabsEl = document.querySelector('.ms_tabs');
    const home = tabsEl.parentNode, homeNext = tabsEl.nextElementSibling;
    const mq = window.matchMedia('(max-width: 768px)');
    const place = () => { if (mq.matches) bar.insertBefore(tabsEl, bar.firstChild); else home.insertBefore(tabsEl, homeNext); };
    mq.addEventListener('change', place);
    place();

    draw();
  });
})();

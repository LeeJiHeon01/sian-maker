/* ==========================================================
   home.js — 시안 9 메인 (프로토랩 · Protolab Blueprint)
   1. 즉시 견적 계산기: 공정 · 소재 · 크기 · 수량 · 급행 → 금액 · 개당 단가 · 출고일(영업일) 실시간
   2. 공정 비교: 막대가 차오름, "이 공정으로 계산" → 계산기로 이동
   3. 제작 사례: 분류 필터
   4. 진행 방식: 스크롤 위치에 따라 진행선 · 단계 표시
   5. 장비 스토어: 2~3대 고르면 아래에서 비교표가 올라옴 (좋은 값 강조)
   6. 도면 끌어다 놓기 → 7. 정식 견적 요청 창 (견적함 · 첨부 요약, 검증, 접수 번호)
   상태 확인용 쿼리: ?state=loading | empty | error  (제작 사례)
   ========================================================== */
(function () {
  'use strict';
  /* 공통 도구: js/common/kit.js (Kit) · js/common/core.js (App) */
  const { forcedState, reduced, pad, esc, stateMessage, countUp, whenVisible } = Kit;

  /* ======================================================
     시안 9 전용
     ====================================================== */
  const { won } = UI;
  const W = ['일', '월', '화', '수', '목', '금', '토'];
  const cart = [];   // 견적함: 계산기 결과를 담는다

  function updateCart(bump) {
    const n = cart.length;
    const badge = document.querySelector('[data-cart-count]');
    badge.textContent = n;
    badge.classList.toggle('is_on', n > 0);
    if (bump) { badge.classList.remove('is_bump'); void badge.offsetWidth; badge.classList.add('is_bump'); }
  }

  /* 1. 즉시 견적 계산기 */
  const calc = { proc: 'fdm', mat: 0, size: 12, qty: 5, rush: false, result: null };
  function compute() {
    const p = MOCK.processes.find(x => x.id === calc.proc);
    const m = p.materials[calc.mat] || p.materials[0];
    const one = p.base + Math.pow(calc.size, 2) * p.rate * m.mul;
    const disc = calc.qty >= 50 ? 0.7 : calc.qty >= 20 ? 0.8 : calc.qty >= 10 ? 0.9 : 1;
    let unit = one * disc * (calc.rush ? 1.3 : 1);
    unit = Math.round(unit / 100) * 100;
    const total = unit * calc.qty;
    let days = p.days + Math.floor(calc.qty / 25) - (calc.rush ? 1 : 0);
    days = Math.max(1, days);
    const ship = new Date(); let added = 0;
    while (added < days) { ship.setDate(ship.getDate() + 1); if (ship.getDay() !== 0 && ship.getDay() !== 6) added++; }
    calc.result = { p, m, unit, total, ship, days };
    return calc.result;
  }
  function animateNumber(el, to) {
    const from = Number(el.textContent.replace(/\D/g, '')) || 0;
    if (reduced || from === to) { el.textContent = won(to); return; }
    const start = performance.now();
    const step = now => { const t = Math.min(1, (now - start) / 420); el.textContent = won(from + (to - from) * (1 - Math.pow(1 - t, 3))); if (t < 1) requestAnimationFrame(step); };
    requestAnimationFrame(step);
  }
  function initCalc() {
    const seg = document.querySelector('[data-proc-seg]');
    const mat = document.querySelector('[data-mat]');
    const size = document.querySelector('[data-size]');
    const qty = document.querySelector('[data-qty-input]');
    const cube = document.querySelector('[data-cube]');
    seg.innerHTML = MOCK.processes.map(p => '<label><input type="radio" name="proc" value="' + p.id + '"' + (p.id === calc.proc ? ' checked' : '') + '><span>' + esc(p.name) + '</span></label>').join('');
    function fillMats() {
      const p = MOCK.processes.find(x => x.id === calc.proc);
      mat.innerHTML = p.materials.map((m, i) => '<option value="' + i + '">' + esc(m.name) + '</option>').join('');
      calc.mat = 0;
    }
    function render() {
      const r = compute();
      animateNumber(document.querySelector('[data-total]'), r.total);
      document.querySelector('[data-unit]').textContent = won(r.unit);
      document.querySelector('[data-ship]').textContent = (r.ship.getMonth() + 1) + '/' + r.ship.getDate() + '(' + W[r.ship.getDay()] + ')';
      document.querySelector('[data-size-out]').textContent = calc.size + ' cm';
      size.style.setProperty('--fill', ((calc.size - 2) / 38 * 100) + '%');
      cube.style.transform = 'scale(' + (0.45 + calc.size / 40 * 0.6).toFixed(2) + ')';
      const t = document.querySelector('[data-total]'); t.classList.remove('is_tick'); void t.offsetWidth; t.classList.add('is_tick');
    }
    seg.addEventListener('change', e => { calc.proc = e.target.value; fillMats(); render(); });
    mat.addEventListener('change', () => { calc.mat = Number(mat.value); render(); });
    size.addEventListener('input', () => { calc.size = Number(size.value); render(); });
    const setQty = v => { calc.qty = Math.min(500, Math.max(1, Math.round(v) || 1)); qty.value = calc.qty; render(); };
    document.querySelectorAll('[data-qty]').forEach(b => b.addEventListener('click', () => setQty(calc.qty + Number(b.dataset.qty))));
    qty.addEventListener('change', () => setQty(Number(qty.value)));
    document.querySelector('[data-rush]').addEventListener('change', e => { calc.rush = e.target.checked; render(); });
    document.querySelector('[data-add-calc]').addEventListener('click', () => {
      const r = calc.result;
      cart.push({ label: r.p.name + ' · ' + r.m.name + ' · ' + calc.size + 'cm × ' + calc.qty + '개' + (calc.rush ? ' · 급행' : ''), total: r.total });
      updateCart(true);
      App.toast('견적함에 담았어요 (' + won(r.total) + '원)');
    });
    window.setProcess = id => {   // 공정 비교 카드에서 호출
      calc.proc = id;
      seg.querySelector('input[value="' + id + '"]').checked = true;
      fillMats(); render();
      document.getElementById('quote').scrollIntoView({ behavior: reduced ? 'auto' : 'smooth' });
      setTimeout(() => seg.querySelector('input:checked').focus({ preventScroll: true }), 600);
    };
    fillMats(); render();
    // 히어로 숫자
    whenVisible(document.querySelector('.hero_stat'), () => document.querySelectorAll('[data-count]').forEach(el => countUp(el, Number(el.dataset.count), 1400)));
  }

  /* 2. 공정 비교 */
  function initProcs() {
    const list = document.querySelector('[data-procs]');
    list.setAttribute('data-reveal', '');
    list.innerHTML = MOCK.processes.map(UI.procCard).join('');
    UI.fillBars(list);
    App.reveal(list.parentNode);
    list.addEventListener('click', e => { const b = e.target.closest('[data-try]'); if (b) window.setProcess(b.dataset.try); });
  }

  /* 3. 제작 사례 */
  function initCases() {
    const grid = document.querySelector('[data-cases]');
    const filter = document.querySelector('[data-case-filter]');
    const cats = ['전체', ...new Set(MOCK.cases.map(c => c.cat))];
    filter.innerHTML = cats.map((c, i) => '<button type="button" data-cat="' + esc(c) + '" aria-pressed="' + (i === 0) + '">' + esc(c) + '</button>').join('');
    let data = [], cur = '전체';
    function render() {
      const view = cur === '전체' ? data : data.filter(c => c.cat === cur);
      grid.classList.remove('is_shown');
      grid.innerHTML = view.length ? view.map(UI.caseCard).join('') : '<li class="case_st">' + stateMessage(false, '해당 분야 사례가 없습니다.') + '</li>';
      requestAnimationFrame(() => grid.classList.add('is_shown'));
    }
    function load() {
      grid.setAttribute('aria-busy', 'true');
      grid.innerHTML = '<li class="skel skel_case" aria-hidden="true"></li>'.repeat(3);
      if (forcedState === 'loading') return;
      App.fakeFetch(MOCK.cases, 500).then(items => {
        grid.setAttribute('aria-busy', 'false');
        if (forcedState === 'error') { grid.innerHTML = '<li class="case_st">' + stateMessage(true) + '</li>'; return; }
        data = forcedState === 'empty' ? [] : items;
        render();
      });
    }
    filter.addEventListener('click', e => {
      const b = e.target.closest('[data-cat]'); if (!b) return;
      cur = b.dataset.cat;
      filter.querySelectorAll('[data-cat]').forEach(x => x.setAttribute('aria-pressed', String(x === b)));
      render();
    });
    grid.addEventListener('click', e => { if (e.target.closest('[data-retry]')) load(); });
    load();
  }

  /* 4. 진행 방식: 스크롤 위치에 따라 진행선이 채워지고 단계가 켜짐 */
  function initFlow() {
    const list = document.querySelector('[data-flow]');
    const fill = document.querySelector('[data-flow-fill]');
    list.innerHTML = MOCK.flow.map(UI.flowStep).join('');
    const steps = [...list.children];
    const track = list.parentNode;
    let ticking = false;
    function update() {
      ticking = false;
      const r = track.getBoundingClientRect();
      const mid = window.innerHeight * 0.55;
      const p = Math.min(1, Math.max(0, (mid - r.top) / r.height));
      fill.style.height = (p * 100) + '%';
      let current = -1;
      steps.forEach((s, i) => { const sr = s.getBoundingClientRect(); if (sr.top < mid) current = i; });
      steps.forEach((s, i) => { s.classList.toggle('is_done', i <= current); s.classList.toggle('is_cur', i === current); });
    }
    window.addEventListener('scroll', () => { if (!ticking) { ticking = true; requestAnimationFrame(update); } }, { passive: true });
    window.addEventListener('resize', update);
    update();
  }

  /* 5. 장비 스토어 + 비교 서랍 */
  function initStore() {
    const grid = document.querySelector('[data-store]');
    const drawer = document.querySelector('[data-compare]');
    const table = document.querySelector('[data-compare-table]');
    const picked = new Set();
    grid.innerHTML = MOCK.store.map(UI.storeItem).join('');
    App.reveal(grid);
    function renderDrawer() {
      const items = MOCK.store.filter(s => picked.has(s.id));
      const open = items.length >= 2;
      drawer.classList.toggle('is_open', open);
      drawer.hidden = !open && !drawer.classList.contains('is_open');
      document.body.classList.toggle('has_cmp', open);
      if (!open) { setTimeout(() => { if (!drawer.classList.contains('is_open')) drawer.hidden = true; }, 500); return; }
      drawer.hidden = false;
      const minPrice = Math.min(...items.map(i => i.price));
      const prec = s => parseFloat(s.precision.replace(/[^\d.]/g, ''));
      const bestPrec = Math.min(...items.map(prec));
      const vol = s => s.size.split('×').map(v => parseFloat(v)).reduce((a, b) => a * b, 1);
      const bestVol = Math.max(...items.map(vol));
      table.innerHTML = '<table><caption>장비 비교 · ' + items.length + '대</caption><thead><tr><th scope="col"><span class="blind">항목</span></th>' + items.map(i => '<th scope="col">' + esc(i.name) + '</th>').join('') + '</tr></thead><tbody>' +
        '<tr><th scope="row">방식</th>' + items.map(i => '<td>' + esc(i.type) + '</td>').join('') + '</tr>' +
        '<tr><th scope="row">출력 크기</th>' + items.map(i => '<td' + (vol(i) === bestVol ? ' class="is_best"' : '') + '>' + esc(i.size) + '</td>').join('') + '</tr>' +
        '<tr><th scope="row">정밀도</th>' + items.map(i => '<td' + (prec(i) === bestPrec ? ' class="is_best"' : '') + '>' + esc(i.precision) + '</td>').join('') + '</tr>' +
        '<tr><th scope="row">가격</th>' + items.map(i => '<td' + (i.price === minPrice ? ' class="is_best"' : '') + '>' + won(i.price) + '원</td>').join('') + '</tr>' +
        '</tbody></table>';
    }
    grid.addEventListener('change', e => {
      const cb = e.target.closest('[data-pick]'); if (!cb) return;
      const id = Number(cb.dataset.pick);
      if (cb.checked) {
        if (picked.size >= 3) { cb.checked = false; App.toast('비교는 3대까지 할 수 있어요'); return; }
        picked.add(id);
      } else picked.delete(id);
      cb.closest('.item').classList.toggle('is_pick', cb.checked);
      if (picked.size === 1 && cb.checked) App.toast('한 대 더 고르면 비교표가 열려요');
      renderDrawer();
    });
    document.querySelector('[data-compare-clear]').addEventListener('click', () => {
      picked.clear();
      grid.querySelectorAll('[data-pick]').forEach(c => { c.checked = false; c.closest('.item').classList.remove('is_pick'); });
      renderDrawer();
    });
  }

  /* 6. 도면 올리기 (끌어다 놓기 · 파일 선택) → 견적 요청 창 */
  let uploadedFile = '';
  function initUpload() {
    const box = document.querySelector('[data-drop]');
    const input = document.querySelector('[data-upload]');
    const out = document.querySelector('[data-upload-name]');
    const OK = /\.(stl|step|stp|obj|dxf|pdf)$/i;
    function take(file) {
      if (!file) return;
      if (!OK.test(file.name)) { App.toast('STL · STEP · OBJ · DXF · PDF 파일만 올릴 수 있어요'); return; }
      if (file.size > 50 * 1024 * 1024) { App.toast('50MB 이하 파일만 올릴 수 있어요'); return; }
      uploadedFile = file.name + ' (' + (file.size / 1024 / 1024).toFixed(1) + 'MB)';
      out.textContent = '✓ ' + uploadedFile;
      openQuote();
    }
    ['dragenter', 'dragover'].forEach(ev => box.addEventListener(ev, e => { e.preventDefault(); box.classList.add('is_over'); }));
    ['dragleave', 'drop'].forEach(ev => box.addEventListener(ev, e => { e.preventDefault(); box.classList.remove('is_over'); }));
    box.addEventListener('drop', e => take(e.dataTransfer.files[0]));
    input.addEventListener('change', () => take(input.files[0]));
  }

  /* 7. 정식 견적 요청 창 */
  let openQuote = () => {};
  function initQuote() {
    const modal = document.getElementById('quote-modal');
    const form = document.getElementById('quote-form');
    const done = modal.querySelector('.qt_done');
    const summary = modal.querySelector('[data-quote-summary]');
    openQuote = () => {
      if (document.querySelector('.nav.is_open')) document.querySelector('.hd_menu').click();
      const r = calc.result;
      const rows = cart.length ? cart : [{ label: r.p.name + ' · ' + r.m.name + ' · ' + calc.size + 'cm × ' + calc.qty + '개' + (calc.rush ? ' · 급행' : ''), total: r.total }];
      const sum = rows.reduce((a, b) => a + b.total, 0);
      // 견적 내역은 항목 · 금액 표 (table)
      const title = cart.length ? 'CART · ' + cart.length + '건' : 'CURRENT QUOTE';
      summary.innerHTML = '<table class="qt_tbl"><caption>' + title + '<span class="blind"> 견적 내역: 항목, 금액</span></caption>' +
        '<thead class="blind"><tr><th scope="col">항목</th><th scope="col">금액</th></tr></thead><tbody>' +
        rows.map(x => '<tr><th scope="row">' + esc(x.label) + '</th><td>' + won(x.total) + '원</td></tr>').join('') +
        (uploadedFile ? '<tr><th scope="row">첨부 도면</th><td>' + esc(uploadedFile) + '</td></tr>' : '') +
        '</tbody><tfoot><tr class="is_total"><th scope="row">예상 합계 (VAT 별도)</th><td>' + won(sum) + '원</td></tr></tfoot></table>';
      form.hidden = false; done.hidden = true;
      form.querySelectorAll('.is_err').forEach(f => f.classList.remove('is_err'));
      form.querySelectorAll('.fld_err').forEach(p => { p.hidden = true; });
      App.openModal('quote-modal');
    };
    document.addEventListener('click', e => {
      if (!e.target.closest('[data-open-quote]')) return;
      e.preventDefault(); openQuote();
    });
    const rules = {
      name: v => v.trim() ? '' : '이름 또는 회사를 입력해 주세요.',
      phone: v => /^0\d{1,2}-?\d{3,4}-?\d{4}$/.test(v.trim()) ? '' : '연락처를 010-0000-0000 형식으로 입력해 주세요.',
      email: v => /^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(v.trim()) ? '' : '견적서를 받을 이메일 주소를 확인해 주세요.'
    };
    const setErr = (k, msg) => {
      form.querySelector('[data-field="' + k + '"]').classList.toggle('is_err', !!msg);
      form.elements[k].setAttribute('aria-invalid', msg ? 'true' : 'false');
      const err = document.getElementById('q-' + k + '-err'); err.hidden = !msg; err.textContent = msg;
    };
    form.elements.phone.addEventListener('input', e => {
      const d = e.target.value.replace(/\D/g, '').slice(0, 11);
      e.target.value = d.length > 7 ? d.slice(0, 3) + '-' + d.slice(3, d.length - 4) + '-' + d.slice(-4) : d.length > 3 ? d.slice(0, 3) + '-' + d.slice(3) : d;
    });
    Object.keys(rules).forEach(k => form.elements[k].addEventListener('input', () => {
      if (form.elements[k].getAttribute('aria-invalid') === 'true' && !rules[k](form.elements[k].value)) setErr(k, '');
    }));
    form.addEventListener('submit', e => {
      e.preventDefault();
      let first = null;
      Object.keys(rules).forEach(k => { const m = rules[k](form.elements[k].value); setErr(k, m); if (m && !first) first = form.elements[k]; });
      if (first) { first.focus(); return; }
      const btn = form.querySelector('[type="submit"]');
      btn.disabled = true; btn.textContent = '보내는 중…';
      App.fakeFetch(true, 700).then(() => {
        btn.disabled = false; btn.textContent = '견적서 받기';
        const d = new Date();
        modal.querySelector('[data-quote-no]').textContent = 'PL-' + String(d.getFullYear()).slice(2) + pad(d.getMonth() + 1) + pad(d.getDate()) + '-' + (Math.floor(Math.random() * 9000) + 1000);
        modal.querySelector('[data-quote-mail]').textContent = form.elements.email.value.trim() + ' 로 견적서를 2시간 안에 보내 드려요.';
        form.hidden = true; done.hidden = false; form.reset();
        cart.length = 0; updateCart(false); uploadedFile = '';
        document.querySelector('[data-upload-name]').textContent = '';
        done.querySelector('button').focus();
      });
    });
  }

  document.addEventListener('DOMContentLoaded', () => {
    initCalc();
    initProcs();
    initCases();
    initFlow();
    initStore();
    initQuote();
    initUpload();
  });
})();

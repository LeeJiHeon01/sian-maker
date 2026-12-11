/* ==========================================================
   home.js — 시안 8 메인 (새봄창업타운 · Saebom Village)
   1. 층별 안내: 건물 그림의 층 · 탭(← →)을 누르면 층이 튀어나오고 내용이 바뀜
   2. 입주 요금: 월 / 1년 약정 전환 시 가격이 부드럽게 바뀜, 요금별 상담 버튼
   3. 혜택 · 4. 모임(참가 신청 → 남은 좌석 갱신, 브라우저에 기억) · 5. FAQ 아코디언
   6. 입주 상담 창(검증 · 완료) · 7. 푸터 소식 받기
   상태 확인용 쿼리: ?state=loading | empty | error  (모임 목록)
   ========================================================== */
(function () {
  'use strict';
  /* 공통 도구: js/common/kit.js (Kit) · js/common/core.js (App) */
  const { forcedState, reduced, stateMessage } = Kit;

  /* ======================================================
     시안 8 전용
     ====================================================== */
  const { won } = UI;

  /* 1. 층별 안내: 건물 층 ↔ 탭 ↔ 내용 */
  function initFloors() {
    const panel = document.querySelector('[data-floor-panel]');
    const tabs = [...document.querySelectorAll('[data-floor-tab]')];
    const slabs = [...document.querySelectorAll('.bld_floor')];
    MOCK.floors.forEach(f => { const el = document.querySelector('[data-floor-name="' + f.no + '"]'); if (el) el.textContent = f.name; });
    let current = 3;
    function show(no, focusTab) {
      current = no;
      const f = MOCK.floors.find(x => x.no === no);
      tabs.forEach(t => { const on = Number(t.dataset.floorTab) === no; t.setAttribute('aria-selected', String(on)); t.tabIndex = on ? 0 : -1; if (on && focusTab) t.focus(); });
      slabs.forEach(s => s.classList.toggle('is_act', Number(s.dataset.floor) === no));
      panel.setAttribute('aria-labelledby', 'ftab-' + no);
      panel.classList.remove('is_swap'); void panel.offsetWidth; panel.classList.add('is_swap');
      panel.innerHTML = UI.floorPanel(f);
    }
    tabs.forEach((t, i) => {
      t.addEventListener('click', () => show(Number(t.dataset.floorTab)));
      t.addEventListener('keydown', e => {
        const dir = { ArrowRight: 1, ArrowLeft: -1 }[e.key];
        if (dir) { e.preventDefault(); show(Number(tabs[(i + dir + tabs.length) % tabs.length].dataset.floorTab), true); }
      });
    });
    slabs.forEach(s => s.addEventListener('click', () => show(Number(s.dataset.floor))));
    show(current);
  }

  /* 2. 입주 요금 */
  function initPlans() {
    const grid = document.querySelector('[data-plans]');
    let billing = 'month';
    function price(p) { return billing === 'year' ? Math.round(p.monthly * 0.85 / 1000) * 1000 : p.monthly; }
    function render(first) {
      grid.innerHTML = MOCK.plans.map((p, i) => UI.planCard(p, i, billing === 'year', price(p))).join('');
      if (first) App.reveal(grid); else grid.querySelectorAll('[data-reveal]').forEach(el => el.classList.add('is_vis'));
    }
    document.querySelectorAll('[data-billing]').forEach(b => b.addEventListener('click', () => {
      if (billing === b.dataset.billing) return;
      billing = b.dataset.billing;
      document.querySelectorAll('[data-billing]').forEach(x => x.setAttribute('aria-pressed', String(x === b)));
      // 숫자만 부드럽게 바꾸기
      MOCK.plans.forEach(p => {
        const el = grid.querySelector('[data-price="' + p.id + '"]');
        const from = Number(el.textContent.replace(/\D/g, '')), to = price(p);
        const start = performance.now();
        const step = now => { const t = Math.min(1, (now - start) / 500); el.textContent = won(Math.round((from + (to - from) * (1 - Math.pow(1 - t, 3))) / 100) * 100); if (t < 1) requestAnimationFrame(step); else el.textContent = won(to); };
        reduced ? (el.textContent = won(to)) : requestAnimationFrame(step);
        el.closest('.plan').querySelector('.plan_was').textContent = billing === 'year' ? '월 ' + won(p.monthly) + '원' : '';
      });
    }));
    render(true);
  }

  /* 3. 혜택 */
  function initPerks() {
    const grid = document.querySelector('[data-perks]');
    grid.innerHTML = MOCK.perks.map(UI.perkItem).join('');
    App.reveal(grid);
  }

  /* 4. 모임 (참가 신청 → 좌석 줄어듦, 브라우저에 기억) */
  function initEvents() {
    const list = document.querySelector('[data-events]');
    const joined = new Set(App.store.get('sb-joined', []));
    const card = ev => UI.eventCard(ev, joined.has(ev.id));
    function render() {
      list.innerHTML = MOCK.events.map(card).join('');
      requestAnimationFrame(() => requestAnimationFrame(() => list.querySelectorAll('[data-fill]').forEach(b => b.style.setProperty('--fill', b.dataset.fill + '%'))));
    }
    function load() {
      list.setAttribute('aria-busy', 'true');
      list.classList.remove('is_shown');
      list.innerHTML = '<li class="skel skel_ev" aria-hidden="true"></li>'.repeat(3);
      if (forcedState === 'loading') return;
      App.fakeFetch(MOCK.events, 500).then(items => {
        list.setAttribute('aria-busy', 'false');
        if (forcedState === 'error' || forcedState === 'empty' || !items.length) {
          list.innerHTML = '<li class="evs_st">' + stateMessage(forcedState === 'error', '이번 달 예정된 모임이 없습니다.') + '</li>';
          return;
        }
        render();
        requestAnimationFrame(() => list.classList.add('is_shown'));
      });
    }
    list.addEventListener('click', e => {
      if (e.target.closest('[data-retry]')) { load(); return; }
      const btn = e.target.closest('[data-join]');
      if (!btn || btn.disabled) return;
      const id = Number(btn.dataset.join);
      const ev = MOCK.events.find(x => x.id === id);
      if (joined.has(id)) { joined.delete(id); App.toast('"' + ev.title + '" 신청을 취소했어요'); }
      else { joined.add(id); App.toast('"' + ev.title + '" 참가 신청 완료!'); }
      App.store.set('sb-joined', [...joined]);
      const li = btn.closest('li');
      li.outerHTML = card(ev);
      const fresh = list.querySelector('[data-join="' + id + '"]');
      requestAnimationFrame(() => fresh.closest('.ev').querySelector('[data-fill]').style.setProperty('--fill', fresh.closest('.ev').querySelector('[data-fill]').dataset.fill + '%'));
      fresh.focus();
    });
    load();
  }

  /* 5. FAQ 아코디언 (높이가 부드럽게 열림) */
  function initFaq() {
    const box = document.querySelector('[data-faq]');
    box.innerHTML = MOCK.faq.map(UI.faqItem).join('');
    UI.initAccordion(box);
  }

  document.addEventListener('DOMContentLoaded', () => {
    initFloors();
    initPlans();
    initPerks();
    initEvents();
    initFaq();
  });
})();

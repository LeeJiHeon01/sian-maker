/* ==========================================================
   home.js — 시안 7 메인 (한빛AX혁신센터 · Hanbit Bento)
   1. 벤토: 접수 중 개수 + 가장 빠른 마감 실시간 카운트다운, 데이터 추이 선이 그려짐,
      정확도 링 · 참여기업 점이 차오름, 흐르는 산업 띠(정지 버튼)
   2. 맞춤 사업 찾기: 단계(라디오) 고르면 해당 지원사업만 표시, ← → 키 이동
   3. 사업공고: 마감 임박순 / 최신순 정렬 + 상태 필터, 목록형
   4. 데이터셋: 산업 필터 + 다운로드 추이 미니 그래프
   5. 도입 기업 이야기: 한 장씩 슬라이드
   상태 확인용 쿼리: ?state=loading | empty | error
   ========================================================== */
(function () {
  'use strict';
  /* 공통 도구: js/common/kit.js (Kit) · js/common/core.js (App) */
  const { forcedState, reduced, pad, esc, stateMessage, initSliders, countUp, whenVisible } = Kit;

  /* ======================================================
     시안 7 전용
     ====================================================== */
  const { parse, sparkPath } = UI;

  /* 1. 벤토 */
  function initBento() {
    const m = MOCK.metrics;
    // 접수 중 개수 + 가장 빠른 마감 카운트다운
    const live = MOCK.notices.filter(n => n.status !== 'closed').sort((a, b) => parse(a.end) - parse(b.end));
    document.querySelector('[data-open-count]').textContent = live.length;
    const clock = document.querySelector('[data-countdown]');
    if (live.length) {
      const first = live[0];
      document.querySelector('[data-next-title]').textContent = first.title;
      const end = parse(first.end); end.setHours(18, 0, 0, 0);   // 마감일 18시
      const tick = () => {
        let s = Math.max(0, Math.floor((end - new Date()) / 1000));
        const d = Math.floor(s / 86400); s -= d * 86400;
        const hh = Math.floor(s / 3600); s -= hh * 3600;
        const mm = Math.floor(s / 60); s -= mm * 60;
        clock.textContent = 'D-' + d + ' ' + pad(hh) + ':' + pad(mm) + ':' + pad(s);
      };
      tick(); setInterval(tick, 1000);
    }
    // 스파크라인
    const line = sparkPath(m.trend, 220, 70, 4);
    document.querySelector('[data-spark-line]').setAttribute('d', line);
    document.querySelector('[data-spark-area]').setAttribute('d', line + ' L216 70 L4 70 Z');
    // 숫자 · 링 · 점
    const tiles = document.querySelector('.bento');
    whenVisible(tiles, () => {
      document.querySelectorAll('[data-metric]').forEach(el => countUp(el, m[el.dataset.metric], 1400));
      const ring = document.querySelector('[data-ring]');
      ring.style.setProperty('--p', m.accuracy);
      countUp(document.querySelector('[data-ring-value]'), m.accuracy, 1500);
      const dots = [...document.querySelectorAll('.dots i')];
      const on = Math.round(dots.length * 0.82);
      dots.forEach((d, i) => setTimeout(() => d.classList.add(i < on ? 'is_on' : 'x'), reduced ? 0 : 400 + i * 18));
      setTimeout(() => { for (let k = 0; k < 4; k++) dots[Math.floor(Math.random() * on)].classList.add('is_hot'); }, reduced ? 0 : 1800);
    });
    // 흐르는 산업 띠: 끊김 없이 이어지도록 한 벌 복제, 정지 버튼
    const track = document.querySelector('[data-flow]');
    track.insertAdjacentHTML('beforeend', track.innerHTML.replace(/<li>/g, '<li aria-hidden="true">'));
    const flowTile = document.querySelector('.tile_flow');
    const toggle = document.querySelector('[data-flow-toggle]');
    const setFlow = paused => {
      flowTile.classList.toggle('is_pause', paused);
      toggle.setAttribute('aria-label', paused ? '흐르는 산업 목록 재생' : '흐르는 산업 목록 멈춤');
    };
    toggle.addEventListener('click', () => setFlow(!flowTile.classList.contains('is_pause')));
    setFlow(reduced);
    // 검색
    const form = document.getElementById('hero-search');
    form.addEventListener('submit', e => {
      e.preventDefault();
      const q = form.querySelector('input').value.trim();
      if (!q) { App.toast('검색어를 입력해 주세요'); form.querySelector('input').focus(); return; }
      App.toast('"' + q + '" 검색 결과 화면은 준비 중이에요');
    });
  }

  /* 2. 맞춤 사업 찾기 */
  function initFinder() {
    const stages = [...document.querySelectorAll('[data-stage]')];
    const list = document.querySelector('[data-programs]');
    const count = document.querySelector('[data-program-count]');
    const rail = document.querySelector('[data-stage-rail]');
    function render(stage) {
      const items = MOCK.programs.filter(p => p.stage.includes(stage));
      count.textContent = items.length;
      list.classList.remove('is_shown');
      list.innerHTML = items.map(UI.programCard).join('');
      requestAnimationFrame(() => list.classList.add('is_shown'));
    }
    function select(btn, focus) {
      stages.forEach((b, i) => {
        const on = b === btn;
        b.setAttribute('aria-checked', String(on)); b.tabIndex = on ? 0 : -1;
        if (on) rail.style.width = ((i + 1) / stages.length * 100) + '%';
      });
      if (focus) btn.focus();
      render(btn.dataset.stage);
    }
    stages.forEach((b, i) => {
      b.addEventListener('click', () => select(b));
      b.addEventListener('keydown', e => {
        const dir = { ArrowRight: 1, ArrowDown: 1, ArrowLeft: -1, ArrowUp: -1 }[e.key];
        if (dir) { e.preventDefault(); select(stages[(i + dir + stages.length) % stages.length], true); }
      });
    });
    select(stages.find(b => b.getAttribute('aria-checked') === 'true') || stages[0]);
  }

  /* 3. 사업공고 목록 */
  function initNotices() {
    const list = document.querySelector('[data-notices]');
    let items = [], sort = 'deadline', filter = 'all';
    function render() {
      let view = filter === 'all' ? items.slice() : items.filter(n => n.status === filter);
      view.sort((a, b) => sort === 'deadline'
        ? (a.status === 'closed') - (b.status === 'closed') || parse(a.end) - parse(b.end)
        : parse(b.start) - parse(a.start));
      list.classList.remove('is_shown');
      list.innerHTML = view.length ? view.map(UI.noticeRow).join('') : UI.noticeState(stateMessage(false, '해당하는 공고가 없습니다.'));
      requestAnimationFrame(() => list.classList.add('is_shown'));
    }
    function load() {
      list.setAttribute('aria-busy', 'true');
      list.innerHTML = UI.noticeSkeleton(4);
      if (forcedState === 'loading') return;
      App.fakeFetch(MOCK.notices, 500).then(data => {
        list.setAttribute('aria-busy', 'false');
        if (forcedState === 'error') { list.innerHTML = UI.noticeState(stateMessage(true)); return; }
        items = forcedState === 'empty' ? [] : data;
        render();
      });
    }
    document.querySelectorAll('[data-sort]').forEach(b => b.addEventListener('click', () => {
      sort = b.dataset.sort;
      document.querySelectorAll('[data-sort]').forEach(x => x.setAttribute('aria-pressed', String(x === b)));
      render();
    }));
    document.querySelectorAll('.ntc [data-filter]').forEach(b => b.addEventListener('click', () => {
      filter = b.dataset.filter;
      document.querySelectorAll('.ntc [data-filter]').forEach(x => x.setAttribute('aria-pressed', String(x === b)));
      render();
    }));
    list.addEventListener('click', e => { if (e.target.closest('[data-retry]')) load(); });
    load();
  }

  /* 4. 데이터셋 카탈로그 */
  function initDatasets() {
    const grid = document.querySelector('[data-datasets]');
    const chipsBox = document.querySelector('[data-industries]');
    const industries = ['전체', ...new Set(MOCK.datasets.map(d => d.industry))];
    chipsBox.innerHTML = industries.map((name, i) => {
      const n = i ? MOCK.datasets.filter(d => d.industry === name).length : MOCK.datasets.length;
      return '<button type="button" data-ind="' + esc(name) + '" aria-pressed="' + (i === 0) + '">' + esc(name) + '<small>' + n + '</small></button>';
    }).join('');
    let current = '전체', data = [];
    function render() {
      const view = current === '전체' ? data : data.filter(d => d.industry === current);
      grid.classList.remove('is_shown');
      grid.innerHTML = view.length ? view.map(UI.datasetCard).join('') : '<li class="dg_st">' + stateMessage(false, '해당 분야 데이터셋이 없습니다.') + '</li>';
      requestAnimationFrame(() => grid.classList.add('is_shown'));
    }
    function load() {
      grid.setAttribute('aria-busy', 'true');
      grid.innerHTML = '<li class="skel skel_dg" aria-hidden="true"></li>'.repeat(4);
      if (forcedState === 'loading') return;
      App.fakeFetch(MOCK.datasets, 500).then(items => {
        grid.setAttribute('aria-busy', 'false');
        if (forcedState === 'error') { grid.innerHTML = '<li class="dg_st">' + stateMessage(true) + '</li>'; return; }
        data = forcedState === 'empty' ? [] : items;
        render();
      });
    }
    chipsBox.addEventListener('click', e => {
      const b = e.target.closest('[data-ind]');
      if (!b) return;
      current = b.dataset.ind;
      chipsBox.querySelectorAll('[data-ind]').forEach(x => x.setAttribute('aria-pressed', String(x === b)));
      render();
    });
    grid.addEventListener('click', e => { if (e.target.closest('[data-retry]')) load(); });
    load();
  }

  document.addEventListener('DOMContentLoaded', () => {
    initBento();
    initFinder();
    initNotices();
    initDatasets();
    initSliders(UI.LISTS);
  });
})();

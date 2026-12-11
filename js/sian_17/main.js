/* 시안 17 상권닥터 메인 조립 — 어떤 데이터를 어디에 그릴지, 검색 대상 탭 · 최신 매물 탭 상태 */
(function () {
  'use strict';
  const { esc } = Kit;

  /* ---------- 통합 검색: 탭에 따라 예시 · 결과 화면이 바뀜 (S-01 2번) ---------- */
  const SCOPE = {
    all: { ex: ['달빛커피', '카페', 'A9', '범어동 상가'] },
    fr: { ex: ['달빛커피', '카페', 'A9'] },
    re: { ex: ['범어동 상가', '사무실', '오피스텔'] }
  };
  function initSearch() {
    const form = document.getElementById('mv_search');
    const input = document.getElementById('mv_q');
    const err = document.getElementById('mv_err');
    const exBox = form.querySelector('[data-ex]');
    const panel = document.getElementById('mv_field');
    let scope = 'all';
    const setError = msg => {
      err.hidden = !msg;
      err.textContent = msg || '';
      input.setAttribute('aria-invalid', String(!!msg));
    };
    const drawEx = () => {
      exBox.innerHTML = SCOPE[scope].ex.map(w => '<li><button type="button" data-word="' + esc(w) + '">' + esc(w) + '</button></li>').join('');
    };
    Kit.initTabs(form.querySelector('[role="tablist"]'), tab => {
      scope = tab.dataset.scope;
      panel.setAttribute('aria-labelledby', tab.id);
      panel.hidden = false;
      drawEx();
    });
    drawEx();
    exBox.addEventListener('click', e => {
      const b = e.target.closest('[data-word]');
      if (!b) return;
      input.value = b.dataset.word;
      setError('');
      input.focus();
    });
    input.addEventListener('input', () => { if (input.value.trim()) setError(''); });
    form.addEventListener('submit', e => {
      e.preventDefault();
      const q = input.value.trim();
      if (!q) { setError('검색어를 입력해 주세요. (1~50자)'); input.focus(); return; }
      setError('');
      location.href = UI.searchGo(scope, q);
    });
  }

  /* ---------- 매물 바로가기: 768 이하에서만 탭으로 동작 ---------- */
  function initQuickCate() {
    document.querySelectorAll('[data-cate]').forEach(ul => {
      const target = ul.dataset.cate;
      const list = target === 'franchise' ? MOCK.frCate : MOCK.reType;
      ul.innerHTML = list.map(item => UI.cateTile(item, target)).join('');
    });
    const tablist = document.querySelector('.quick_tabs');
    const panels = [...document.querySelectorAll('.quick_box')];
    const tabs = Kit.initTabs(tablist);
    const mq = window.matchMedia('(max-width: 768px)');
    const apply = () => {
      if (mq.matches) {
        const sel = tablist.querySelector('[aria-selected="true"]');
        tabs.select(sel);
      } else {
        panels.forEach(p => { p.hidden = false; });
      }
    };
    mq.addEventListener('change', apply);
    apply();
  }

  /* ---------- 카드 목록 (불러오는 중 → 순서대로 나타남) ---------- */
  function skeleton(n) {
    return Array.from({ length: n }, () => '<li class="skel_box" aria-hidden="true"><span class="skel_img"></span><span class="skel_line"></span><span class="skel_line sm"></span></li>').join('');
  }
  function fill(ul, items, render, emptyText) {
    ul.setAttribute('aria-busy', 'true');
    ul.innerHTML = skeleton(4);
    if (Kit.forcedState === 'loading') return;
    App.fakeFetch(items, 400 + Math.random() * 400).then(data => {
      ul.setAttribute('aria-busy', 'false');
      if (Kit.forcedState === 'error' || Kit.forcedState === 'empty' || !data.length) {
        ul.innerHTML = '<li class="state_li">' + Kit.stateMessage(Kit.forcedState === 'error', emptyText) + '</li>';
        return;
      }
      ul.innerHTML = data.map((it, i) => '<li data-reveal data-reveal-delay="' + Math.min(i, 3) + '">' + render(it, i) + '</li>').join('');
      App.reveal(ul);
    });
  }
  function initRec() {
    fill(document.querySelector('[data-list="frRec"]'), MOCK.frRec, it => UI.frCard(it), '지금 추천할 프랜차이즈 매물이 없습니다.');
    fill(document.querySelector('[data-list="reRec"]'), MOCK.reRec, it => UI.reCard(it), '지금 추천할 부동산 매물이 없습니다.');
  }

  /* ---------- 최신 매물: 전체는 프랜차이즈 · 부동산 번갈아, 프랜차이즈 먼저 ---------- */
  function latest(kind) {
    if (kind === 'fr') return MOCK.latestFr.slice(0, 4);
    if (kind === 're') return MOCK.latestRe.slice(0, 4);
    const out = [];
    for (let i = 0; out.length < 4; i++) out.push(MOCK.latestFr[i], MOCK.latestRe[i]);
    return out.slice(0, 4);
  }
  function initLatest() {
    const ul = document.querySelector('.new_list');
    const more = document.querySelector('.new_more');
    const panel = document.getElementById('new_panel');
    const draw = kind => fill(ul, latest(kind), (it, i) => UI.anyCard(it, { kind: kind === 'all', row: i > 0 }), '새로 등록된 매물이 없습니다.');
    Kit.initTabs(document.querySelector('.new_tabs'), tab => {
      const kind = tab.dataset.kind;
      panel.hidden = false;
      panel.setAttribute('aria-labelledby', tab.id);
      /* 전체 보기: 프랜차이즈 탭 → S-03, 전체 · 부동산 → S-02 */
      more.setAttribute('href', UI.url(kind === 'fr' ? 'franchise' : 'realestate'));
      draw(kind);
    });
    draw('all');
  }

  /* ---------- 창업후기 슬라이드 (메인의 유일한 카드 슬라이드) ---------- */
  function initReview() {
    const box = document.getElementById('rv_slide');
    box.querySelector('.swiper-wrapper').innerHTML = MOCK.review.map(UI.reviewCard).join('');
    Kit.initSlider(box, { view: { 0: 1, 426: 2, 769: 3, 1025: 4 }, group: true, delay: 5000 });
  }

  /* Retry on the error state: reload without the forced ?state */
  document.addEventListener('click', e => {
    if (!e.target.closest('[data-retry]')) return;
    const u = new URL(location.href);
    u.searchParams.delete('state');
    location.href = u.toString();
  });

  document.addEventListener('DOMContentLoaded', () => {
    initSearch();
    UI.initRank(document.querySelector('.rank_bar'));
    initQuickCate();
    initRec();
    initLatest();
    initReview();
  });
})();

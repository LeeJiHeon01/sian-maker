/* ==========================================================
   home.js — 시안 10 메인
   1. 상권 지도 + 가게 찾기 (핀 선택 ↔ 상권 분석 탭 연결)
   2. 골목별 상권 분석 탭
   3. 지원사업 표 + 구분 거르기
   4. 축제 · 장터 슬라이드 (Kit.initSliders)
   5. 동네 쿠폰 받기 (App.store에 저장)
   6. 공지 · 자료실 탭
   상태 확인용 쿼리: ?state=loading | empty | error
   ========================================================== */
(function () {
  'use strict';
  const { forcedState, stateMessage, initSliders, initTabs, reduced } = Kit;

  /* 목록을 불러오는 흉내: 스켈레톤 → 데이터 / 빈 목록 / 오류 */
  function load(el, data, skeleton, render, emptyText, after) {
    el.setAttribute('aria-busy', 'true');
    el.innerHTML = skeleton;
    if (forcedState === 'loading') return;
    App.fakeFetch(data, 350 + Math.random() * 300).then(items => {
      el.setAttribute('aria-busy', 'false');
      if (forcedState === 'error' || forcedState === 'empty' || !items.length) {
        el.innerHTML = el.tagName === 'TBODY'
          ? '<tr role="row"><td role="cell" colspan="5">' + stateMessage(forcedState === 'error', emptyText) + '</td></tr>'
          : '<li class="st_li">' + stateMessage(forcedState === 'error', emptyText) + '</li>';
        return;
      }
      el.innerHTML = render(items);
      if (after) after();
    });
  }
  const retry = (el, fn) => el.addEventListener('click', e => { if (e.target.closest('[data-retry]')) fn(); });

  /* 지원사업 */
  function initPrograms() {
    const body = document.querySelector('[data-prg]');
    const filter = document.querySelector('[data-prg-filter]');
    if (!body) return;
    let type = '';
    const rows = items => {
      const list = UI.sortPrograms(items.filter(p => !type || p.type === type));
      return list.length ? list.map(UI.programRow).join('')
        : '<tr role="row"><td role="cell" colspan="5"><div class="empty_st"><p>' + type + ' 분야에 접수 중인 사업이 없습니다.</p></div></td></tr>';
    };
    const skel = '<tr role="row" aria-hidden="true"><td role="cell" colspan="5"><div class="skel skel_row"></div></td></tr>'.repeat(4);
    const run = () => load(body, MOCK.programs, skel, rows, '등록된 지원사업이 없습니다.');
    retry(body, run);
    run();
    filter.addEventListener('click', e => {
      const b = e.target.closest('[data-type]');
      if (!b) return;
      filter.querySelectorAll('[data-type]').forEach(x => x.setAttribute('aria-pressed', String(x === b)));
      type = b.dataset.type;
      if (body.getAttribute('aria-busy') === 'false') body.innerHTML = rows(MOCK.programs);
    });
  }

  /* 쿠폰 */
  function initCouponList() {
    const list = document.querySelector('[data-cpn]');
    if (!list) return;
    const sync = UI.initCoupons(list, document.querySelector('[data-cpn-count]'));
    const skel = '<li class="cpn cpn_skel" aria-hidden="true"><div class="skel"></div></li>'.repeat(6);
    const run = () => load(list, MOCK.coupons, skel, items => items.map(UI.couponCard).join(''), '이번 주 발행된 쿠폰이 없습니다.',
      () => requestAnimationFrame(() => requestAnimationFrame(sync)));
    retry(list, run);
    run();
    sync();
  }

  /* 공지 · 자료실 */
  function initBoards() {
    document.querySelectorAll('[data-board]').forEach(list => {
      const key = list.dataset.board;
      const skel = '<li aria-hidden="true"><div class="skel skel_line"></div></li>'.repeat(4);
      const run = () => load(list, MOCK[key], skel, items => items.map(UI.postItem).join(''), key === 'notices' ? '등록된 공지사항이 없습니다.' : '등록된 자료가 없습니다.');
      retry(list, run);
      run();
    });
    const tabs = document.querySelector('.brd [role="tablist"]');
    if (tabs) initTabs(tabs);
  }

  document.addEventListener('DOMContentLoaded', () => {
    const ana = UI.initAnalysis(document.querySelector('.dist_tabs'), document.querySelector('[data-ana]'));
    const map = UI.initMap(document.querySelector('.mapbox'));
    UI.initFinder(document.getElementById('find-form'), document.getElementById('find-res'), map);

    // 지도 요약의 "상권 분석" → 같은 골목 탭을 고르고 이동
    document.addEventListener('click', e => {
      const a = e.target.closest('[data-ana-go]');
      if (!a || !ana) return;
      e.preventDefault();
      ana.select(a.dataset.anaGo);
      document.getElementById('analysis').scrollIntoView({ behavior: reduced ? 'auto' : 'smooth' });
      const tab = document.getElementById('atab-' + a.dataset.anaGo);
      if (tab) tab.focus({ preventScroll: true });
    });

    // 가게 수 합계
    const sum = document.querySelector('[data-sum-stores]');
    if (sum) sum.textContent = MOCK.districts.reduce((t, d) => t + d.stores, 0).toLocaleString('ko-KR');

    initPrograms();
    initSliders(UI.LISTS);
    initCouponList();
    initBoards();
  });
})();

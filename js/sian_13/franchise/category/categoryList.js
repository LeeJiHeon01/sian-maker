/* S-03 업종으로 찾기 — 업종 아이콘을 누르면 같은 화면 목록이 그 업종으로 (다시 누르면 전체), 조건 · 검색 · 더 보기 */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const root = document.querySelector('.sub_con');
    const cates = MOCK.frCate.filter(c => c.key !== 'all');
    const row = root.querySelector('[data-cate-pick]');
    const nameEl = root.querySelector('[data-cate-name]');
    let cate = App.getParam('cate') || '';

    row.innerHTML = cates.map(c => '<li><button class="cate_tile" type="button" aria-pressed="' + (c.key === cate) + '" data-key="' + c.key + '">' +
      '<span class="cate_ic">' + Kit.icon(c.ic) + '</span><span class="cate_name">' + c.name + '</span></button></li>').join('');

    const list = UI.initList({
      list: root.querySelector('[data-list]'),
      count: root.querySelector('[data-count]'),
      more: root.querySelector('[data-more]'),
      per: 8,
      render: it => UI.frCard(it, { rec: true }),
      emptyText: '조건에 맞는 프랜차이즈 매물이 없습니다. 조건을 줄이거나 초기화해 보세요.'
    });
    const draw = st => {
      const c = cates.find(x => x.key === cate);
      nameEl.textContent = '프랜차이즈 매물 ' + (c ? c.name : '전체 업종');
      list.set(UI.frSort(MOCK.frAll.filter(it => (!cate || it.cateKey === cate) && UI.frMatch(it, st))));
    };
    const st = UI.initFrFilters(root, draw);

    row.addEventListener('click', e => {
      const b = e.target.closest('[data-key]');
      if (!b) return;
      cate = cate === b.dataset.key ? '' : b.dataset.key;
      row.querySelectorAll('[data-key]').forEach(x => x.setAttribute('aria-pressed', String(x.dataset.key === cate)));
      const u = new URL(location.href);
      if (cate) u.searchParams.set('cate', cate); else u.searchParams.delete('cate');
      history.replaceState(null, '', u);
      draw(st);
    });

    UI.initRank(document.querySelector('.rank_bar'));
    draw(st);
  });
})();

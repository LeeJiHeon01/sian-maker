/* S-13 통합 검색 결과 — 검색어로 프랜차이즈 · 부동산을 묶음별로(앞 4건), 0건 묶음도 빈 안내로 남김. 탭 = 걸러 보기, 다시 검색은 메인과 같은 규칙 */
(function () {
  'use strict';
  const { esc } = Kit;
  const hit = (q, parts) => parts.join(' ').toLowerCase().indexOf(q.toLowerCase()) >= 0;

  function emptyBox(q, kind) {
    const re = kind === 're';
    return '<li class="state_li"><div class="sr_empty">' +
      '<p class="sr_empty_tit">‘' + esc(q) + '’에 맞는 ' + (re ? '부동산' : '프랜차이즈') + ' 매물이 없습니다.</p>' +
      (re ? '<p>지역(범어동) · 매물 유형(상가 · 사무실)으로 다시 찾거나, 원하는 조건을 남겨 주시면 담당자가 맞는 매물을 찾아 연락드립니다.</p>' : '<p>업종(카페) · 브랜드(달빛커피)로 다시 찾거나, 원하는 조건을 남겨 주시면 담당자가 맞는 매물을 찾아 연락드립니다.</p>') +
      '<div class="btn_wrap">' +
        '<a class="btn btn-line-dark" href="' + UI.url(re ? 'realestate' : 'franchise') + '">' + (re ? '부동산' : '프랜차이즈') + ' 목록 전체 보기 →</a>' +
        '<a class="btn btn-line-dark" href="' + UI.url('map') + '">' + Kit.icon('bx-map-alt') + '지도에서 찾기</a>' +
        '<a class="btn btn-primary" href="' + UI.url('consult', { type: 'buy' }) + '">조건 등록 · 양수 희망 상담</a>' +
      '</div></div></li>';
  }

  document.addEventListener('DOMContentLoaded', () => {
    const q = (App.getParam('q') || '달빛커피').trim();
    const form = document.getElementById('sr_form');
    const input = document.getElementById('sr_q');
    input.value = q;
    document.title = '‘' + q + '’ 통합 검색 결과 | 상권닥터';

    const fr = UI.frSort(MOCK.frAll.filter(i => hit(q, [i.title, i.brand, i.cate, i.city, i.id])));
    const re = MOCK.reAll.filter(i => hit(q, [i.title, i.area, i.type, i.trade, i.id]));
    document.querySelector('[data-sum]').innerHTML = '<b>‘' + esc(q) + '’</b> 검색 결과 · 프랜차이즈 <b class="txt_num">' + fr.length + '</b>건 · 부동산 <b class="txt_num">' + re.length + '</b>건';
    const draw = (kind, list, render) => {
      document.querySelector('[data-cnt-' + kind + ']').textContent = list.length;
      const more = document.querySelector('[data-more-' + kind + ']');
      more.hidden = !list.length;
      const brand = MOCK.brands.find(b => b.indexOf(q) >= 0);
      more.href = kind === 'fr' ? (brand ? UI.url('brand', { brand }) : UI.url('franchise', { q })) : UI.url('realestate', { q });
      document.querySelector('[data-list-' + kind + ']').innerHTML = list.length ? list.slice(0, 4).map(i => '<li>' + render(i) + '</li>').join('') : emptyBox(q, kind);
    };
    draw('fr', fr, i => UI.frCard(i, { rec: true }));
    draw('re', re, i => UI.reCard(i));

    let scope = 'all';
    Kit.initTabs(form.querySelector('[role="tablist"]'), tab => {
      scope = tab.dataset.scope;
      const panel = document.getElementById('sr_result');
      panel.hidden = false;
      panel.setAttribute('aria-labelledby', tab.id);
      document.querySelectorAll('[data-group]').forEach(g => { g.hidden = scope !== 'all' && g.dataset.group !== scope; });
    });
    form.addEventListener('submit', e => {
      e.preventDefault();
      const v = input.value.trim();
      if (!v) { UI.setError(input, '검색어를 입력해 주세요. (1~50자)'); input.focus(); return; }
      location.href = UI.searchGo(scope, v);
    });
  });
})();

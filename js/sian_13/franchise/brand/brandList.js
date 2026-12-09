/* S-04 브랜드로 찾기 — 원형에서 브랜드를 고르면(다시 누르면 전체) 요약 카드와 그 브랜드 매물. 검색어는 브랜드 이름으로도 고른다 */
(function () {
  'use strict';
  const { esc } = Kit;

  function summary(brand, items) {
    if (!brand) return '';
    const prem = items.filter(i => i.pNum > 0).map(i => i.pNum);
    const fmt = n => UI.won(n).replace('원', '');
    const range = prem.length ? fmt(Math.min.apply(null, prem)) + ' ~ ' + fmt(Math.max.apply(null, prem)) : '무권리';
    const avg = prem.length ? fmt(Math.round(prem.reduce((a, b) => a + b, 0) / prem.length / 100) * 100) : '—';
    return '<div class="bs_card"><span class="bs_logo" aria-hidden="true">' + esc(brand.slice(0, 2)) + '</span>' +
      '<div class="bs_txt"><p class="bs_name">' + esc(brand) + '</p>' +
      '<dl class="bs_dl"><div><dt>매물</dt><dd class="txt_num">' + items.length + '건</dd></div>' +
      '<div><dt>권리금</dt><dd class="txt_num">' + range + '</dd></div>' +
      '<div><dt>평균 권리금</dt><dd class="txt_num">' + avg + '</dd></div></dl></div></div>';
  }

  document.addEventListener('DOMContentLoaded', () => {
    const root = document.querySelector('.sub_con');
    const wrap = root.querySelector('[data-brands]');
    const sumBox = root.querySelector('[data-brand-sum]');
    const nameEl = root.querySelector('[data-brand-name]');
    const count = b => MOCK.frAll.filter(i => i.brand === b).length;
    let brand = App.getParam('brand') || '';

    wrap.innerHTML = MOCK.brands.map(b => '<div class="swiper-slide"><button class="brand_btn" type="button" aria-pressed="' + (b === brand) + '" data-brand="' + esc(b) + '">' +
      '<span class="brand_logo" aria-hidden="true">' + esc(b.slice(0, 2)) + '</span><span class="brand_name">' + esc(b) + '</span>' +
      '<span class="brand_cnt txt_num">' + count(b) + '건</span></button></div>').join('');
    const sw = new Swiper(root.querySelector('.brand_slide'), {
      slidesPerView: 'auto', spaceBetween: 8, speed: Kit.reduced ? 0 : 500, watchOverflow: true,
      navigation: { prevEl: '[data-brand-prev]', nextEl: '[data-brand-next]' },
      a11y: { prevSlideMessage: '이전 브랜드', nextSlideMessage: '다음 브랜드' }
    });

    const list = UI.initList({
      list: root.querySelector('[data-list]'),
      count: root.querySelector('[data-count]'),
      more: root.querySelector('[data-more]'),
      per: 8,
      render: it => UI.frCard(it, { rec: true }),
      emptyText: '조건에 맞는 매물이 없습니다. 다른 브랜드를 고르거나 조건을 초기화해 보세요.'
    });
    const draw = st => {
      /* A brand-name search picks that brand */
      const hit = st.q && MOCK.brands.find(b => b.indexOf(st.q) >= 0);
      if (hit) { brand = hit; st.q = ''; }
      wrap.querySelectorAll('[data-brand]').forEach(x => x.setAttribute('aria-pressed', String(x.dataset.brand === brand)));
      const idx = MOCK.brands.indexOf(brand);
      if (idx >= 0) sw.slideTo(Math.max(0, idx - 1));
      const items = UI.frSort(MOCK.frAll.filter(it => (!brand || it.brand === brand) && UI.frMatch(it, st)));
      nameEl.textContent = brand || '전체 브랜드';
      sumBox.innerHTML = summary(brand, MOCK.frAll.filter(i => i.brand === brand));
      list.set(items);
    };
    const st = UI.initFrFilters(root, draw);
    wrap.addEventListener('click', e => {
      const b = e.target.closest('[data-brand]');
      if (!b) return;
      brand = brand === b.dataset.brand ? '' : b.dataset.brand;
      draw(st);
    });

    UI.initRank(document.querySelector('.rank_bar'));
    draw(st);
  });
})();

/* S-12 소개 · FAQ · 제휴 · 약관 — 오시는 길 지도, FAQ 분야 탭 · 주제 칩 · 아코디언, 제휴 문의 검사 · 접수, 바로가기 현재 위치 */
(function () {
  'use strict';
  const { esc, icon } = Kit;
  document.addEventListener('DOMContentLoaded', () => {
    /* 오시는 길 */
    const mapBox = document.querySelector('[data-map]');
    const p = MOCK.dongPos['동성로'];
    const pins = mapBox.querySelector('[data-pins]');
    pins.innerHTML = UI.pin(p[0], p[1], icon('bx-map-pin') + '상권닥터', 'tabindex="-1" aria-hidden="true"', 'here');
    UI.placePins(pins);
    UI.initMap(mapBox, { max: 4, start: 2, cx: p[0], cy: p[1] });

    /* FAQ */
    let area = 'fr', topic = 'all';
    const ul = document.querySelector('[data-faq]');
    const draw = () => {
      const list = MOCK.faq.filter(f => f.area === area && (topic === 'all' || f.topic === topic));
      ul.innerHTML = list.length ? list.map((f, i) => '<li><h3><button class="faq_q" type="button" aria-expanded="false" aria-controls="faq_a' + i + '" id="faq_q' + i + '">' + esc(f.q) + icon('bx-chevron-down') + '</button></h3>' +
        '<div class="faq_a" id="faq_a' + i + '" role="region" aria-labelledby="faq_q' + i + '" inert><p>' + esc(f.a) + '</p></div></li>').join('')
        : '<li class="state_li">' + Kit.stateMessage(false, '이 주제의 질문이 아직 없습니다.') + '</li>';
    };
    ul.addEventListener('click', e => {
      const b = e.target.closest('.faq_q');
      if (!b) return;
      const open = b.getAttribute('aria-expanded') !== 'true';
      b.setAttribute('aria-expanded', String(open));
      Kit.slidePanel(document.getElementById(b.getAttribute('aria-controls')), open);
    });
    Kit.initTabs(document.querySelector('#faq [role="tablist"]'), tab => {
      area = tab.dataset.area;
      const panel = document.getElementById('faq_panel');
      panel.hidden = false;
      panel.setAttribute('aria-labelledby', tab.id);
      draw();
    });
    UI.initChips(document.querySelector('[data-topic]'), vals => { topic = vals[0] || 'all'; draw(); }, true);
    draw();

    /* 제휴 · 광고 문의 */
    const form = document.getElementById('pt_form');
    UI.bindHelpers(form);
    UI.liveCheck(form);
    form.addEventListener('submit', e => {
      e.preventDefault();
      if (!UI.checkForm(form)) return;
      const done = form.nextElementSibling;
      form.hidden = true; done.hidden = false; done.focus();
    });

    /* 바로가기: 보고 있는 구역 표시 */
    const links = [...document.querySelectorAll('.anchor_menu a')];
    const io = new IntersectionObserver(entries => {
      entries.forEach(en => {
        if (!en.isIntersecting) return;
        links.forEach(a => { if (a.getAttribute('href') === '#' + en.target.id) a.setAttribute('aria-current', 'true'); else a.removeAttribute('aria-current'); });
      });
    }, { rootMargin: '-40% 0px -55% 0px' });
    links.forEach(a => { const t = document.querySelector(a.getAttribute('href')); if (t) io.observe(t); });
  });
})();

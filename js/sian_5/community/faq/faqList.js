/* faqList.js — FAQ: 분류 칩 · 검색(찾은 말 강조) → 아코디언 (UI.faqItem · UI.initAcc) */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const all = MOCK.faq;
    const listEl = document.querySelector('[data-list]'), count = document.querySelector('[data-count]');
    const chips = document.querySelector('[data-cat-chips]');
    const cats = ['전체'].concat([...new Set(all.map(f => f.cat))]);
    chips.innerHTML = cats.map((c, i) => '<button class="chip" type="button" aria-pressed="' + (i === 0) + '" data-cat="' + (i ? c : '') + '">' + c + '</button>').join('');
    let cat = '', q = '';
    function draw() {
      const items = all.filter(f => (!cat || f.cat === cat) && (!q || f.q.includes(q) || f.a.includes(q)));
      count.innerHTML = (q ? '"' + Kit.esc(q) + '" 검색 결과 ' : '') + '<b>' + items.length + '</b>개';
      listEl.innerHTML = items.length ? items.map((f, i) => UI.faqItem(Object.assign({}, f, { hl: q }), i)).join('')
        : '<li class="st_li"><div class="empty_st"><p>찾는 질문이 없습니다. <a href="' + UI.url('qnaList') + '">Q&amp;A에 질문을 남겨 주세요.</a></p></div></li>';
    }
    UI.initAcc(listEl);
    chips.addEventListener('click', e => {
      const b = e.target.closest('[data-cat]');
      if (!b) return;
      chips.querySelectorAll('[data-cat]').forEach(x => x.setAttribute('aria-pressed', String(x === b)));
      cat = b.dataset.cat; draw();
    });
    document.querySelector('[data-faq-srch]').addEventListener('submit', e => {
      e.preventDefault();
      q = document.getElementById('faq-q').value.trim(); draw();
    });
    draw();
  });
})();

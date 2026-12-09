/* faqList.js — 자주 묻는 질문: 검색(찾은 말 강조) · 분류 칩 → 아코디언 (UI.faqItem · UI.initAccordion) */
document.addEventListener('DOMContentLoaded', () => {
  const $ = s => document.querySelector(s);
  const box = $('[data-faq]');
  let cat = 'all', q = '';
  UI.initAccordion(box);
  function run() {
    const items = MOCK.faqs.filter(f => (cat === 'all' || f.cat === cat) && (!q || (f.q + f.a).includes(q)));
    $('[data-count]').innerHTML = '<b>' + items.length + '</b>건';
    box.innerHTML = items.length ? items.map(f => UI.faqItem(f).replace(Kit.esc(f.q), UI.mark(Kit.esc(f.q), q)).replace('<p>' + Kit.esc(f.a), '<p>' + UI.mark(Kit.esc(f.a), q))).join('')
      : '<div class="empty_st"><p>"' + Kit.esc(q) + '"에 맞는 질문이 없어요. 다른 말로 찾아보거나 Q&amp;A에 남겨 주세요.</p></div>';
    box.querySelectorAll('.acc_panel').forEach(p => { p.inert = true; });
  }
  ['신청 · 선정', '수강', '수료', '교육장 · 시설'].forEach(k => { document.querySelector('[data-cnt="' + k + '"]').textContent = MOCK.faqs.filter(f => f.cat === k).length; });
  document.querySelector('[data-cnt="all"]').textContent = MOCK.faqs.length;
  UI.bindChips($('[data-chips="cat"]'), v => { cat = v; run(); });
  UI.bindSearch($('[data-srch]'), (f, qq) => { q = qq; run(); });
  run();
});

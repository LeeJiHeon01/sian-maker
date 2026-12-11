/* reviewList.js — 수료생 후기: 만족도 요약 · 대상별 칩 → 후기 카드 + 쪽 번호 */
document.addEventListener('DOMContentLoaded', () => {
  const $ = s => document.querySelector(s);
  const all = MOCK.reviews.slice().sort((a, b) => b.date.localeCompare(a.date));
  const avg = (all.reduce((s, r) => s + r.star, 0) / all.length).toFixed(1);
  $('[data-rv-sum]').innerHTML = '<p class="rv_avg"><b class="txt_num">' + avg + '</b><span>/ 5</span></p>' + UI.stars(Math.round(avg)) +
    '<p class="rv_note">올해 수료생 <b class="txt_num">1,284</b>명이 설문에 답했고, 그중 직접 후기를 남긴 ' + all.length + '편을 실었어요.</p>';
  const target = r => (UI.courseById(r.course) || {}).target;
  const lst = UI.initList({ list: $('[data-list]'), per: 6, count: $('[data-count]'), pager: $('[data-pager]'), focus: $('[data-count]'),
    render: UI.reviewItem, empty: '이 대상의 후기가 아직 없어요.', skel: '<li aria-hidden="true"><div class="skel skel_rv"></div></li>'.repeat(2) });
  ['60세 이상', '직장인', '중학생', '소상공인', '성인 누구나'].forEach(k => { document.querySelector('[data-cnt="' + k + '"]').textContent = all.filter(r => target(r) === k).length; });
  document.querySelector('[data-cnt="all"]').textContent = all.length;
  UI.bindChips($('[data-chips="who"]'), v => lst.set(v === 'all' ? all : all.filter(r => target(r) === v)));
  lst.set(all);
});

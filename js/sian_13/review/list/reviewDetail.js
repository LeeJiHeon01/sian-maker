/* S-09 후기 · 리포트 상세 — ?id= 로 MOCK.review / MOCK.reports 에서 찾고(없으면 첫 글), 고민 · 진단 · 결과, 이전 · 다음 글, 비슷한 매물 */
(function () {
  'use strict';
  const { esc, icon, imgPath } = Kit;
  const STEP_ICON = ['bx-help-circle', 'bx-pulse', 'bx-trending-up'];

  function story(it) {
    if (it.story) return it.story;
    return [['고민 · 인수 전', it.cate + ' 매장의 권리금과 실제 수익이 맞는지 걱정'], ['진단 · 상권닥터', '주변 유동인구 · 경쟁 매장 · 매출 자료 확인'], ['결과 · 인수 후', it.sum]];
  }
  function bodyText(it) {
    if (it.type === 'report') {
      return '<p>' + esc(it.sum) + '.</p><p>상권닥터 전문가가 해당 상권의 유동인구, 업종 구성, 매출 추이를 정리한 리포트입니다. 수치는 공개 자료와 현장 조사를 함께 보고 정리했으며, 매물별 상세 진단은 상담 후 제공합니다.</p>' +
        '<ul class="list_st_dot"><li>조사 범위: 반경 500m · 최근 12개월</li><li>자료: 상권 공개 자료 · 카드 매출 추이 · 현장 조사</li><li>리포트 본문 — 관리자가 제목 · 업종 · 내용 · 사진으로 등록</li></ul>';
    }
    const c = it.who.charCodeAt(it.who.length - 1) - 0xac00;
    return '<p>' + esc(it.who) + (c >= 0 && c % 28 ? '은' : '는') + ' 인수 전 가장 크게 걱정한 것이 권리금 대비 수익이었습니다. 상권닥터 담당자와 함께 주변 상권 자료와 기존 매출 자료를 확인한 뒤 계약했습니다.</p>' +
      '<p>' + esc(it.sum) + '. 인수 후에도 같은 담당자가 운영 상황을 확인하고 있습니다.</p>';
  }

  document.addEventListener('DOMContentLoaded', () => {
    const all = MOCK.review.concat(MOCK.reports);
    const id = Number(App.getParam('id'));
    const it = all.find(x => x.id === id) || all[0];
    const rep = it.type === 'report';
    document.title = it.title + ' | ' + (rep ? '전문가 진단' : '창업후기') + ' | 상권닥터';
    const $ = s => document.querySelector(s);
    $('[data-crumb]').textContent = rep ? '전문가 진단' : '후기 상세';
    $('[data-cate]').textContent = it.cate + ' · ' + (rep ? '전문가 진단' : '창업후기');
    $('[data-title]').textContent = it.title;
    $('[data-sum]').textContent = it.sum;
    const ph = $('[data-photo]');
    ph.src = imgPath(it.img);
    ph.alt = rep ? it.title + ' 상권 사진' : it.title + ' 매장 사진';
    $('[data-review-only]').hidden = rep;
    $('[data-steps]').innerHTML = story(it).map((s, i) => '<li><span class="step_ic">' + icon(STEP_ICON[i]) + '</span><b>' + esc(s[0]) + '</b><p>' + esc(s[1]) + '</p></li>').join('');
    $('[data-body]').innerHTML = bodyText(it);

    /* 이전 · 다음 글 (같은 분류 안에서) */
    const same = rep ? MOCK.reports : MOCK.review;
    const k = same.indexOf(it);
    const link = x => x ? '<a ' + UI.href('reviewDetail', { id: x.id }) + '>' + esc(x.title) + '</a>' : '<span>글이 없습니다</span>';
    $('[data-paging]').innerHTML = '<div class="prev_btn"><dt>' + icon('bx-chevron-up') + '이전 글</dt><dd>' + link(same[k - 1]) + '</dd></div>' +
      '<div class="next_btn"><dt>' + icon('bx-chevron-down') + '다음 글</dt><dd>' + link(same[k + 1]) + '</dd></div>';

    /* 비슷한 매물: 같은 업종 프랜차이즈 → 부족하면 다른 매물 */
    const cate = MOCK.frCate.find(c => c.name === it.cate);
    const sim = MOCK.frAll.filter(f => f.cate === it.cate);
    const rel = sim.concat(MOCK.frAll.filter(f => sim.indexOf(f) < 0)).slice(0, 4);
    $('[data-rel]').innerHTML = rel.map(f => '<li>' + UI.frCard(f) + '</li>').join('');
    $('[data-rel-more]').href = UI.url('franchise', cate ? { cate: cate.key } : null);
  });
})();

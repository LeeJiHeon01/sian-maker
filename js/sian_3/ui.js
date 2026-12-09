/* ==========================================================
   js/sian_3/ui.js — 시안 3(한빛AX혁신센터) 재사용 화면 조각 (window.UI)
   메인 말고 다른 페이지(사업공고 목록, 데이터 상세 등)에서도 그대로 불러 쓴다.
   스타일은 css/sian_3/components.css 의 같은 이름 블록.

   UI.programCard(p)   지원사업 카드  .prog      → <ul class="prog_box">에 넣기
   UI.noticeRow(n)     공고 표 한 줄 <tr class="nrow"> → <table class="nl"><tbody>에 넣기
   UI.noticeState(html) · UI.noticeSkeleton(개수)   표 안의 상태 줄
   UI.datasetCard(d)   데이터셋 카드  .dc     → <ul class="dg">에 넣기
   UI.storyCard(s)     사진 + 인용 슬라이드 .story → Kit.initSliders(UI.LISTS)
   UI.LISTS            슬라이드 설정 (data-list="stories")
   UI.sparkPath(값[], 너비, 높이, 여백)   미니 그래프 SVG path
   UI.parse('2026-11-22') · UI.dday(공고)
   ========================================================== */
(function () {
  'use strict';
  const { imgPath, esc, formatDate, ICON } = Kit;

  const today = new Date(); today.setHours(0, 0, 0, 0);
  const parse = s => { const [y, m, d] = s.split('-').map(Number); return new Date(y, m - 1, d); };

  function sparkPath(values, w, h, pad) {
    const max = Math.max(...values), min = Math.min(...values);
    const step = (w - pad * 2) / (values.length - 1);
    return values.map((v, i) => {
      const x = pad + i * step;
      const y = h - pad - ((v - min) / (max - min || 1)) * (h - pad * 2);
      return (i ? 'L' : 'M') + x.toFixed(1) + ' ' + y.toFixed(1);
    }).join(' ');
  }

  /* 지원사업 카드 */
  function programCard(p) {
    return '<li><a class="prog" href="#ntc">' +
      '<span class="prog_tag">' + esc(p.tag) + '</span>' +
      '<h3 class="prog_name">' + esc(p.name) + '</h3>' +
      '<p class="prog_sup">' + esc(p.support) + '</p>' +
      '<div class="prog_meta"><div><p class="prog_lmt">' + esc(p.limit) + '</p><p class="prog_per">지원 기간 ' + esc(p.period) + '</p></div>' +
      '<span class="prog_go" aria-hidden="true">' + ICON.arrow16 + '</span></div>' +
      '</a></div>';
  }

  /* 공고 한 줄 (상태 · 제목 · 기관 · 기간 · D-day) */
  const NROW_CLASS = { open: 'open', closing: 'soon', closed: 'end' };   // 상태값 → 클래스 nrow_open · nrow_soon · nrow_end
  const NOTICE_LABEL = { open: '접수중', closing: '마감임박', closed: '마감' };
  function dday(n) {
    const left = Math.round((parse(n.end) - today) / 86400000);
    return n.status === 'closed' || left < 0 ? '종료' : (left === 0 ? 'D-DAY' : 'D-' + left);
  }
  function noticeRow(n) {
    return '<tr class="nrow nrow_' + NROW_CLASS[n.status] + '" role="row">' +
      '<td role="cell"><span class="nrow_st">' + NOTICE_LABEL[n.status] + '</span></td>' +
      '<th class="nrow_tit" scope="row" role="rowheader"><a href="#" data-soon>' + esc(n.title) + '</a></th>' +
      '<td class="nrow_org" role="cell">' + esc(n.org) + '</td>' +
      '<td class="nrow_date txt_mono" role="cell">' + formatDate(n.start).slice(2) + ' ~ ' + formatDate(n.end).slice(2) + '</td>' +
      '<td class="nrow_dday" role="cell">' + dday(n) + '</td></tr>';
  }
  /* 공고 표의 상태 줄 (불러오는 중 · 없음 · 오류) */
  const noticeState = html => '<tr role="row"><td class="nl_st" colspan="5" role="cell">' + html + '</td></tr>';
  const noticeSkeleton = n => '<tr class="skel_nl" aria-hidden="true"><td colspan="5"><span class="skel"></span></td></tr>'.repeat(n);

  /* 데이터셋 카드 (형식 · 미니 그래프 · 다운로드 수) */
  function datasetCard(d) {
    return '<li><a class="dc" href="#" data-soon>' +
      '<p class="dc_top"><span class="dc_ind">' + esc(d.industry) + '</span><span class="dc_fmt">' + d.format.map(f => '<span>' + esc(f) + '</span>').join('') + '</span></p>' +
      '<h3 class="dc_name">' + esc(d.name) + '</h3>' +
      '<svg class="dc_spark" viewBox="0 0 200 36" preserveAspectRatio="none" aria-hidden="true"><path d="' + sparkPath(d.trend, 200, 36, 3) + '"/></svg>' +
      '<p class="dc_meta"><span>' + esc(d.size) + '</span><span>↓ ' + d.downloads.toLocaleString('ko-KR') + '</span></p>' +
      '</a></div>';
  }

  /* 사진 + 인용 슬라이드 (도입 기업 이야기) */
  function storyCard(s) {
    return '<div class="swiper-slide"><article class="story">' +
      '<div class="story_img"><img src="' + imgPath(s.img) + '" alt="" loading="lazy" width="800" height="600"></div>' +
      '<div><p class="story_qt">' + esc(s.quote) + '</p>' +
      '<p class="story_who"><b>' + esc(s.company) + '</b>' + esc(s.who) + '</p>' +
      '<p class="story_met"><span>' + esc(s.metric) + '</span><b>' + esc(s.value) + '</b></p></div>' +
      '</article></div>';
  }

  const LISTS = {
    stories: { render: storyCard, empty: '등록된 이야기가 없습니다.', view: { 0: 1 } }
  };

  window.UI = { today, parse, dday, sparkPath, programCard, noticeRow, noticeState, noticeSkeleton, datasetCard, storyCard, LISTS };
})();

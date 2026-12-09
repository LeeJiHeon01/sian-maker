/* ==========================================================
   js/sian_5/ui.js — 시안 5(프로토랩) 재사용 화면 조각 (window.UI)
   메인 말고 다른 페이지(공정 안내, 제작 사례 목록, 장비 스토어 등)에서도 그대로 불러 쓴다.
   스타일은 css/sian_5/components.css 의 같은 이름 블록.

   UI.procCard(공정)      막대 비교 카드 .proc   (막대 채우기: UI.fillBars(감싼요소))
   UI.caseCard(사례)      그림 + 규격 카드 .case (그림: UI.SHAPE)
   UI.flowStep(단계, 순서) 진행 단계 .fstp
   UI.storeItem(장비, 순서) 장비 카드 .item + 비교 체크 (그림: UI.ART)
   UI.won(금액)
   ========================================================== */
(function () {
  'use strict';
  const { esc, pad } = Kit;
  const won = n => Math.round(n).toLocaleString('ko-KR');

  /* 그림 (SVG) */
  function printerArt(body, accent, resin) {
    return '<svg viewBox="0 0 200 200" aria-hidden="true"><ellipse cx="100" cy="186" rx="70" ry="6" fill="#000" opacity=".08"/>' +
      '<rect x="34" y="22" width="132" height="158" rx="12" fill="' + body + '" stroke="#16181b" stroke-width="2.5"/>' +
      (resin ? '<rect x="50" y="36" width="100" height="92" rx="8" fill="#ffb27f" opacity=".6" stroke="#16181b" stroke-width="2"/><rect x="64" y="116" width="72" height="8" fill="#16181b"/>'
             : '<rect x="46" y="36" width="108" height="104" rx="6" fill="#fff" stroke="#16181b" stroke-width="2"/><path d="M52 54h96" stroke="#16181b" stroke-width="3"/><rect x="88" y="46" width="22" height="16" rx="3" fill="' + accent + '" stroke="#16181b" stroke-width="2"/><path d="M62 128h76" stroke="#16181b" stroke-width="3"/><path d="M86 128v-20c0-7 6-11 14-11s14 4 14 11v20z" fill="' + accent + '" opacity=".7"/>') +
      '<rect x="66" y="152" width="68" height="14" rx="4" fill="#fff" stroke="#16181b" stroke-width="2"/><rect x="72" y="156" width="20" height="6" rx="1" fill="#3a63ff"/></svg>';
  }
  const ART = {
    'printer-dark': () => printerArt('#33373e', '#ff6a13'),
    'printer-light': () => printerArt('#f4f5f7', '#3a63ff'),
    'printer-resin': () => printerArt('#e4e6ea', '#ff6a13', true),
    'printer-mini': () => printerArt('#ffb27f', '#16181b')
  };
  const SHAPE = {
    case: '<rect x="20" y="40" width="80" height="50" rx="10" fill="#fff" stroke="#16181b" stroke-width="2.5"/><path d="M20 58h80" stroke="#16181b" stroke-width="2"/><circle cx="36" cy="74" r="5" fill="#3a63ff"/><rect x="52" y="70" width="34" height="8" rx="2" fill="#16181b" opacity=".2"/>',
    gear: '<path d="M60 20l7 2 3 9 9-3 7 6-3 9 9 4 1 7-1 7-9 4 3 9-7 6-9-3-3 9-7 2-7-2-3-9-9 3-7-6 3-9-9-4-1-7 1-7 9-4-3-9 7-6 9 3 3-9z" fill="#fff" stroke="#16181b" stroke-width="2.5" stroke-linejoin="round"/><circle cx="60" cy="58" r="12" fill="#ff6a13" stroke="#16181b" stroke-width="2.5"/>',
    figure: '<circle cx="60" cy="34" r="14" fill="#fff" stroke="#16181b" stroke-width="2.5"/><path d="M40 98l6-40h28l6 40z" fill="#fff" stroke="#16181b" stroke-width="2.5" stroke-linejoin="round"/><path d="M46 62l-14 16M74 62l14 16" stroke="#16181b" stroke-width="2.5" stroke-linecap="round"/><path d="M46 30l-6-10M74 30l6-10" stroke="#8b5cf6" stroke-width="4" stroke-linecap="round"/>',
    building: '<path d="M24 96V50l22-10v56M46 96V30l30-12v78M76 96V44l22 8v44" fill="#fff" stroke="#16181b" stroke-width="2.5" stroke-linejoin="round"/><path d="M16 96h90" stroke="#16181b" stroke-width="2.5"/><g fill="#22a06b"><rect x="54" y="36" width="6" height="6"/><rect x="64" y="36" width="6" height="6"/><rect x="54" y="52" width="6" height="6"/><rect x="64" y="52" width="6" height="6"/><rect x="54" y="68" width="6" height="6"/></g>',
    drone: '<path d="M60 52l-26-18M60 52l26-18M60 52l-26 18M60 52l26 18" stroke="#16181b" stroke-width="4" stroke-linecap="round"/><rect x="48" y="44" width="24" height="16" rx="5" fill="#fff" stroke="#16181b" stroke-width="2.5"/><g fill="none" stroke="#16181b" stroke-width="2"><ellipse cx="32" cy="32" rx="14" ry="4"/><ellipse cx="88" cy="32" rx="14" ry="4"/><ellipse cx="32" cy="72" rx="14" ry="4"/><ellipse cx="88" cy="72" rx="14" ry="4"/></g>',
    bottle: '<rect x="48" y="16" width="24" height="12" rx="3" fill="#16181b"/><path d="M44 28h32v8c8 4 10 12 10 20v34a8 8 0 01-8 8H42a8 8 0 01-8-8V56c0-8 2-16 10-20z" fill="#e2f3fb" stroke="#16181b" stroke-width="2.5" stroke-linejoin="round"/><path d="M42 62h36M42 72h36M42 82h36" stroke="#16181b" stroke-width="1.5" opacity=".35"/>'
  };

  /* 공정 비교 카드 */
  function procCard(p) {
    return '<li><article class="proc">' +
      '<h3 class="proc_name"><b>' + esc(p.name) + '</b><span>' + esc(p.full) + '</span></h3>' +
      '<div class="proc_bars">' + Object.keys(p.bars).map(k => '<div class="bar"><span>' + k + '</span><span class="bar_track" role="img" aria-label="' + k + ' ' + p.bars[k] + '점"><span data-w="' + p.bars[k] + '"></span></span></div>').join('') + '</div>' +
      '<ul class="proc_uses">' + p.uses.map(u => '<li>' + esc(u) + '</li>').join('') + '</ul>' +
      '<p class="proc_try"><button type="button" data-try="' + p.id + '">' + esc(p.name) + '로 계산해 보기</button></p>' +
      '</article></li>';
  }
  /* 막대 길이 적용 (data-w → --w). 등장할 때 차오르는 건 CSS */
  function fillBars(root) {
    root.querySelectorAll('[data-w]').forEach(s => s.style.setProperty('--w', s.dataset.w + '%'));
  }

  /* 제작 사례 카드 */
  function caseCard(c) {
    return '<li><a class="case tn_' + c.tone + '" href="#" data-soon>' +
      '<div class="case_art"><span class="case_cat">' + esc(c.cat) + '</span><svg viewBox="0 0 120 120" aria-hidden="true">' + SHAPE[c.shape] + '</svg></div>' +
      '<div class="case_body"><h3 class="case_tit">' + esc(c.title) + '</h3>' +
      '<dl class="case_spec"><div><dt>공정</dt><dd>' + esc(c.process) + '</dd></div><div><dt>소재</dt><dd>' + esc(c.material) + '</dd></div><div><dt>수량</dt><dd>' + c.qty + '개</dd></div><div><dt>납기</dt><dd>' + c.days + '일</dd></div></dl></div>' +
      '</a></li>';
  }

  /* 진행 단계 */
  function flowStep(f, i) {
    return '<li class="fstp" data-no="' + pad(i + 1) + '"><span class="fstp_time">' + esc(f.time) + '</span><h3 class="fstp_tit">' + esc(f.title) + '</h3><p class="fstp_desc">' + esc(f.desc) + '</p></li>';
  }

  /* 장비 카드 */
  function storeItem(s, i) {
    return '<li data-reveal data-reveal-delay="' + i + '"><article class="item" data-item="' + s.id + '">' +
      '<div class="item_art">' + ART[s.art]() + '</div>' +
      '<div class="item_body"><p class="item_type">' + esc(s.type) + '</p><h3 class="item_name">' + esc(s.name) + '</h3>' +
      '<p class="item_spec">' + esc(s.size) + '<br>정밀도 ' + esc(s.precision) + '</p>' +
      '<div class="item_foot"><p class="item_amt">' + won(s.price) + '<small>원</small></p>' +
      '<label class="pick"><input type="checkbox" data-pick="' + s.id + '">비교</label></div></div>' +
      '</article></li>';
  }

  window.UI = { won, ART, SHAPE, printerArt, procCard, fillBars, caseCard, flowStep, storeItem };
})();

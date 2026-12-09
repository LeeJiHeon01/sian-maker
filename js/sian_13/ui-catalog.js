/* 시안 13 컴포넌트 모음(ui.jsp) — 조각을 UI.* 함수로 그려 본다 */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const draw = (key, html) => { const el = document.querySelector('[data-ui="' + key + '"]'); if (el) el.innerHTML = html; };
    draw('cate', MOCK.frCate.map(c => UI.cateTile(c, 'franchise')).join(''));
    draw('fr', MOCK.frRec.map(it => '<li>' + UI.frCard(it) + '</li>').join(''));
    draw('re', MOCK.reRec.map(it => '<li>' + UI.reCard(it, { kind: true }) + '</li>').join(''));
    draw('row', [MOCK.latestFr[0], MOCK.latestRe[0]].map(it => '<li>' + UI.anyCard(it, { row: true, kind: true }) + '</li>').join(''));
    draw('empty', Kit.stateMessage(false, '새로 등록된 매물이 없습니다.'));
    draw('error', Kit.stateMessage(true));
    UI.initRank(document.querySelector('.rank_bar'));
    Kit.initTabs(document.querySelector('.uic_sec .tab_list'));
    draw('story', [MOCK.review[0], MOCK.reports[0], MOCK.review[1]].map(it => '<li>' + UI.storyCard(it) + '</li>').join(''));
    UI.initFilters(document.querySelector('[data-filter]'));
    UI.initChips(document.querySelector('[data-group="cate"]'));
    UI.rangeSlider(document.querySelector('[data-range="size"]'), { min: 0, max: 100, from: 10, to: 20, fmt: v => v + '평', note: (a, b) => '약 ' + UI.m2(a) + '㎡ ~ ' + UI.m2(b) + '㎡' });
    const map = document.querySelector('[data-map]');
    const pins = map.querySelector('[data-pins]');
    pins.innerHTML = UI.pin(61, 53, '상가 <b>3,000/150</b>', 'href="#" data-soon') + UI.pin(70, 49, '만촌동 <b>매물 3</b>', 'aria-label="만촌동 매물 3건"', 'group') + UI.pin(55, 66, '<span>대구</span><b>12</b>', 'aria-label="대구 프랜차이즈 12건"', 'city');
    UI.placePins(pins);
    UI.initMap(map, { start: 1.3, cx: 60, cy: 55 });
    const form = document.querySelector('.uic_form');
    UI.bindHelpers(form);
    UI.liveCheck(form);
    form.addEventListener('submit', e => { e.preventDefault(); if (UI.checkForm(form)) App.toast('검사를 통과했어요'); });
  });
})();

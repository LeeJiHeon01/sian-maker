/* S-09 창업후기 목록 — 분류 탭(?tab=review|report 기억) · 카드 · 더 보기 */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const panel = document.getElementById('story_panel');
    const list = UI.initList({
      list: document.querySelector('[data-list]'),
      count: document.querySelector('[data-count]'),
      more: document.querySelector('[data-more]'),
      per: 9,
      render: UI.storyCard,
      emptyText: '등록된 글이 없습니다.'
    });
    /* 전체: 후기와 리포트를 섞어 최신순 (리포트를 3개마다 하나씩) */
    const mixed = () => {
      const out = [], r = MOCK.reports.slice();
      MOCK.review.forEach((v, i) => { out.push(v); if (i % 3 === 2 && r.length) out.push(r.shift()); });
      return out.concat(r);
    };
    const data = { all: mixed, review: () => MOCK.review, report: () => MOCK.reports };
    const tablist = document.querySelector('.story_tabs');
    const tabs = Kit.initTabs(tablist, tab => {
      panel.hidden = false;
      panel.setAttribute('aria-labelledby', tab.id);
      const u = new URL(location.href);
      if (tab.dataset.tab === 'all') u.searchParams.delete('tab'); else u.searchParams.set('tab', tab.dataset.tab);
      history.replaceState(null, '', u);
      list.set(data[tab.dataset.tab]());
    });
    const start = tablist.querySelector('[data-tab="' + (App.getParam('tab') || 'all') + '"]') || tablist.querySelector('[data-tab="all"]');
    tabs.select(start);
  });
})();

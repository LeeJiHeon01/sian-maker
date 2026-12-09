/* policy.js — 정책 문서 탭 (?tab=privacy|terms|email) */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const tabs = document.querySelector('[role="tablist"]');
    Kit.initTabs(tabs, t => history.replaceState(null, '', '?tab=' + t.dataset.tab));
    const want = App.getParam('tab');
    const t = want && document.getElementById('ptab-' + want);
    if (t) t.click();
    document.querySelectorAll('[data-soon-sel]').forEach(s => s.addEventListener('change', () => App.toast('이전 방침 보기는 실제 사이트에서 열려요')));
  });
})();

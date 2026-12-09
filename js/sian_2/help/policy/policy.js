/* policy.js — 정책 문서 탭 (?tab=privacy|terms|cctv) */
document.addEventListener('DOMContentLoaded', () => {
  Kit.initTabs(document.querySelector('[role="tablist"]'));
  const t = App.getParam('tab');
  const b = t && document.getElementById('ptab-' + t);
  if (b) b.click();
});

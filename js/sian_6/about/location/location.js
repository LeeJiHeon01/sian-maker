/* location.js — 교육장 · 오시는 길: 주소 복사 */
document.addEventListener('DOMContentLoaded', () => {
  document.querySelector('[data-copy-addr]').addEventListener('click', () => {
    const t = document.querySelector('[data-addr]').textContent;
    const done = () => App.toast('주소를 복사했어요');
    if (navigator.clipboard) navigator.clipboard.writeText(t).then(done, done); else done();
  });
});

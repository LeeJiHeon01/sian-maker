/* location.js — 오시는 길: 주소 복사 */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const b = document.querySelector('[data-copy-addr]');
    if (!b) return;
    b.addEventListener('click', () => {
      const done = () => App.toast('주소를 복사했어요: ' + b.dataset.copyAddr);
      if (navigator.clipboard) navigator.clipboard.writeText(b.dataset.copyAddr).then(done, done); else done();
    });
  });
})();

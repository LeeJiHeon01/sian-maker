/* about.js — 기관 소개: 연혁 · 조직 표를 MOCK에서 그림 */
(function () {
  'use strict';
  const { esc } = Kit;
  document.addEventListener('DOMContentLoaded', () => {
    document.querySelector('[data-hist]').innerHTML = MOCK.history.map(h =>
      '<li><p class="hist_y txt_num">' + h.year + '</p><ul>' + h.items.map(i => '<li><b class="txt_num">' + i[0] + '월</b><span>' + esc(i[1]) + '</span></li>').join('') + '</ul></li>').join('');
    document.querySelector('[data-org]').innerHTML = MOCK.org.map(o =>
      '<tr><th scope="row">' + esc(o[0]) + '</th><td>' + esc(o[1]) + '</td><td class="ta_left">' + esc(o[2]) + '</td><td class="txt_num"><a href="tel:' + o[3] + '">' + o[3] + '</a></td></tr>').join('');
  });
})();

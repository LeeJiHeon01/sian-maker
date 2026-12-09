/* videoList.js — 영상 목록: 분류 칩 · 쪽 번호, 누르면 큰 보기 창 (UI.initLightbox) */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const all = MOCK.videos, lb = UI.initLightbox();
    const chips = document.querySelector('[data-cat-chips]');
    const cats = ['전체'].concat([...new Set(all.map(v => v.cat))]);
    chips.innerHTML = cats.map((c, i) => '<button class="chip" type="button" aria-pressed="' + (i === 0) + '" data-cat="' + (i ? c : '') + '">' + c + '</button>').join('');
    const listEl = document.querySelector('[data-list]');
    const list = UI.initList({
      list: listEl, per: 6, count: document.querySelector('[data-count]'), pager: document.querySelector('[data-pager]'), focus: document.querySelector('[data-count]'),
      render: UI.videoCard, empty: '등록된 영상이 없습니다.'
    });
    chips.addEventListener('click', e => {
      const b = e.target.closest('[data-cat]');
      if (!b) return;
      chips.querySelectorAll('[data-cat]').forEach(x => x.setAttribute('aria-pressed', String(x === b)));
      list.set(all.filter(v => !b.dataset.cat || v.cat === b.dataset.cat));
    });
    listEl.addEventListener('click', e => {
      const b = e.target.closest('[data-vid]');
      if (b) lb.video(all.find(v => String(v.id) === b.dataset.vid));
    });
    list.set(all);
  });
})();

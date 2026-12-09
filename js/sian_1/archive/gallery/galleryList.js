/* galleryList.js — 사진 묶음 목록: 누르면 큰 보기 창에서 넘겨 보기 (UI.initLightbox) */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const all = MOCK.albums, lb = UI.initLightbox();
    const listEl = document.querySelector('[data-list]');
    const list = UI.initList({
      list: listEl, per: 6, count: document.querySelector('[data-count]'), pager: document.querySelector('[data-pager]'), focus: document.querySelector('[data-count]'),
      render: UI.albumCard, empty: '등록된 사진이 없습니다.'
    });
    listEl.addEventListener('click', e => {
      const b = e.target.closest('[data-album]');
      if (b) lb.photos(all.find(a => String(a.id) === b.dataset.album));
    });
    list.set(all);
  });
})();

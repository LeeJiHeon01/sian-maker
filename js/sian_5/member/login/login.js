/* login.js — 로그인: 필수 검사 · 아이디 저장(App.store) · Caps Lock 알림 → 시안: 마이페이지로 이동 */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('lg-form');
    const id = document.getElementById('lg-id'), pw = document.getElementById('lg-pw'), save = document.getElementById('lg-save');
    const saved = App.store.get('s1.saveId', '');
    if (saved) { id.value = saved; save.checked = true; }
    UI.liveCheck(form);
    const caps = form.querySelector('[data-caps]');
    pw.addEventListener('keyup', e => { if (e.getModifierState) caps.hidden = !e.getModifierState('CapsLock'); });
    form.addEventListener('submit', e => {
      e.preventDefault();
      if (!UI.checkForm(form)) return;
      App.store.set('s1.saveId', save.checked ? id.value.trim() : '');
      App.toast(id.value.trim() + ' 님, 반가워요');
      setTimeout(() => { location.href = UI.url('myFacilityList'); }, 900);
    });
  });
})();

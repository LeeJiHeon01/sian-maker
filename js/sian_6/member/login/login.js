/* login.js — 로그인: 필수 검사 · 아이디 저장(App.store) · Caps Lock 알림 → 시안: 내 강의실로 이동 */
document.addEventListener('DOMContentLoaded', () => {
  const form = document.getElementById('lg-form'), id = document.getElementById('lg-id'), save = document.getElementById('lg-save'), caps = document.querySelector('[data-caps]');
  const KEY = 'sian6.savedId';
  const saved = App.store.get(KEY, '');
  if (saved) { id.value = saved; save.checked = true; }
  document.getElementById('lg-pw').addEventListener('keyup', e => { caps.hidden = !(e.getModifierState && e.getModifierState('CapsLock')); });
  UI.liveCheck(form);
  form.addEventListener('submit', e => {
    e.preventDefault();
    if (!UI.checkForm(form)) return;
    App.store.set(KEY, save.checked ? id.value.trim() : '');
    App.toast('로그인했어요 (시안: 가상 회원 윤서진)');
    setTimeout(() => { location.href = UI.url('myCourseList'); }, 900);
  });
});

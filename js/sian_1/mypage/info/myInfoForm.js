/* myInfoForm.js — 내 정보 수정: 비밀번호 재확인 → 정보 폼(UI.checkForm) · 되돌리기 · 탈퇴 확인 */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const me = MOCK.me;
    const lock = document.getElementById('lock-form'), edit = document.querySelector('[data-edit]');
    document.querySelector('[data-me-id]').textContent = me.id;
    UI.liveCheck(lock);
    lock.addEventListener('submit', e => {
      e.preventDefault();
      if (!UI.checkForm(lock)) return;
      document.querySelector('[data-lock]').hidden = true;
      edit.hidden = false;
      document.getElementById('edit-tit').focus();
    });
    const form = document.getElementById('me-form');
    const fill = () => {
      document.getElementById('me-id').value = me.id;
      document.getElementById('me-name').value = me.name;
      document.getElementById('me-phone').value = '010-1234-5821';
      document.getElementById('me-mail').value = me.email;
      document.getElementById('me-pw').value = document.getElementById('me-pw2').value = '';
      form.querySelectorAll('[aria-invalid]').forEach(el => UI.setError(el, ''));
    };
    fill();
    UI.liveCheck(form);
    document.querySelector('[data-reset]').addEventListener('click', () => { fill(); App.toast('처음 값으로 되돌렸어요'); });
    form.addEventListener('submit', e => {
      e.preventDefault();
      const pw2 = document.getElementById('me-pw2');
      pw2.required = !!document.getElementById('me-pw').value;
      if (!UI.checkForm(form)) return;
      App.toast('회원 정보를 저장했어요');
    });
    document.querySelector('[data-leave]').addEventListener('click', () => {
      UI.confirm('탈퇴하면 예약 내역과 받은 알림이 모두 지워지고, 같은 아이디로 다시 가입할 수 없습니다. 진행 중인 예약이 있으면 먼저 취소해 주세요.', '탈퇴 신청', true).then(ok => {
        if (ok) App.toast('시안 화면이라 실제로 탈퇴되지 않아요');
      });
    });
  });
})();

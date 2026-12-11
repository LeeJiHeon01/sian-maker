/* myInfoForm.js — 내 정보 수정: 비밀번호 재확인 → 정보 폼(UI.checkForm) · 되돌리기 · 탈퇴(빨간 확인 창) */
document.addEventListener('DOMContentLoaded', () => {
  const $ = s => document.querySelector(s);
  const lock = $('#lock-form'), edit = $('[data-edit]'), me = MOCK.me;
  UI.liveCheck(lock);
  function fill() {
    $('#me-id').value = me.id; $('#me-name').value = me.name; $('#me-phone').value = '010-5521-3317'; $('#me-mail').value = me.email;
    const r = document.querySelector('[name="me-res"][value="거주"]'); r.checked = true;
    $('#me-pw').value = $('#me-pw2').value = '';
  }
  lock.addEventListener('submit', e => {
    e.preventDefault();
    if (!UI.checkForm(lock)) return;
    $('[data-lock]').hidden = true; edit.hidden = false; fill();
    $('#edit-tit').focus();
  });
  const form = $('#me-form');
  UI.liveCheck(form);
  form.addEventListener('submit', e => {
    e.preventDefault();
    $('#me-pw2').required = !!$('#me-pw').value;
    if (!UI.checkForm(form)) return;
    App.toast('회원 정보를 저장했어요');
  });
  $('[data-reset]').addEventListener('click', () => { fill(); form.querySelectorAll('.is_err').forEach(r => r.classList.remove('is_err')); form.querySelectorAll('.frm_err').forEach(p => { p.textContent = ''; }); App.toast('처음 값으로 되돌렸어요'); });
  $('[data-leave]').addEventListener('click', () => {
    UI.confirm('탈퇴하면 수강 기록과 수료증 재발급 정보가 지워지고, 진행 중인 신청(2건)도 모두 취소됩니다. 되돌릴 수 없어요.', '탈퇴하기', true).then(ok => {
      if (ok) App.toast('시안 화면이라 실제로 탈퇴되지 않아요');
    });
  });
});

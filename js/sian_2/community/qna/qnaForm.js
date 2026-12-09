/* qnaForm.js — 질문하기: 글자 수 · 필수 검사(UI.checkForm) → 등록 알림 후 목록으로 */
document.addEventListener('DOMContentLoaded', () => {
  const form = document.getElementById('w-form'), body = document.getElementById('w-body'), cnt = document.querySelector('[data-cnt-txt]');
  body.addEventListener('input', () => { cnt.textContent = body.value.length + ' / 1000자'; });
  UI.liveCheck(form);
  form.addEventListener('submit', e => {
    e.preventDefault();
    if (!UI.checkForm(form)) return;
    App.toast('질문을 등록했어요. 답변이 오면 문자로 알려 드릴게요');
    setTimeout(() => { location.href = UI.url('qnaList'); }, 1400);
  });
});

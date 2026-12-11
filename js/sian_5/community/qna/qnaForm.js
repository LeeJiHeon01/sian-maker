/* qnaForm.js — 질문하기: 글자 수 · 필수 검사 (UI.checkForm) → 등록 알림 후 목록으로 */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('w-form');
    const body = document.getElementById('w-body');
    UI.liveCheck(form);
    body.addEventListener('input', () => { form.querySelector('[data-len]').textContent = body.value.length.toLocaleString('ko-KR'); });
    form.addEventListener('submit', e => {
      e.preventDefault();
      if (!UI.checkForm(form)) return;
      App.toast('질문을 등록했어요. 답이 달리면 문자로 알려 드릴게요');
      setTimeout(() => { location.href = UI.url('qnaList'); }, 1400);
    });
  });
})();

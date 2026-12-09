/* find.js — 아이디 · 비밀번호 찾기: 탭(?tab=pw) · 필수 검사 → 결과 안내 (시안: 가린 아이디 보여 줌) */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const tabs = document.querySelector('[role="tablist"]');
    Kit.initTabs(tabs);
    if (App.getParam('tab') === 'pw') document.getElementById('tab-pw').click();
    document.querySelectorAll('[data-find]').forEach(form => {
      UI.liveCheck(form);
      form.addEventListener('submit', e => {
        e.preventDefault();
        if (!UI.checkForm(form)) return;
        const res = form.querySelector('[data-find-res]');
        res.hidden = false;
        res.innerHTML = form.dataset.find === 'id'
          ? '<p>가입한 아이디는 <b>hangye****_kim</b> 입니다. (2025. 3. 14. 가입) <a href="' + UI.url('login') + '">로그인하기</a></p>'
          : '<p>입력한 휴대폰 번호로 <b>임시 비밀번호</b>를 보냈어요. 로그인한 뒤 내 정보 수정에서 꼭 바꿔 주세요.</p>';
      });
    });
  });
})();

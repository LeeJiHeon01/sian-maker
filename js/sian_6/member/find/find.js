/* find.js — 아이디 · 비밀번호 찾기: 탭(?tab=pw, Kit.initTabs) · 필수 검사 → 결과 안내 (시안: 가린 아이디) */
document.addEventListener('DOMContentLoaded', () => {
  const tabs = document.querySelector('[role="tablist"]');
  Kit.initTabs(tabs);
  if (App.getParam('tab') === 'pw') document.getElementById('tab-pw').click();
  const bind = (id, out, msg) => {
    const f = document.getElementById(id);
    UI.liveCheck(f);
    f.addEventListener('submit', e => {
      e.preventDefault();
      if (!UI.checkForm(f)) return;
      const o = document.querySelector(out);
      o.hidden = false; o.innerHTML = msg();
    });
  };
  bind('fi-form', '[data-fi-res]', () => '가입한 아이디는 <b>seo***_yoon</b> 입니다. (2025.08.02 가입) <a href="' + UI.url('login') + '">로그인하기</a>');
  bind('fp-form', '[data-fp-res]', () => '임시 비밀번호를 <b class="txt_num">' + Kit.esc(document.getElementById('fp-phone').value) + '</b>로 보냈어요. 로그인한 뒤 꼭 바꿔 주세요.');
});

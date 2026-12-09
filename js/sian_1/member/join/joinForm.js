/* joinForm.js — 회원가입 3단계: 약관 동의(UI.initAgree) → 정보 입력(중복 확인 · 비밀번호 세기 · UI.checkForm) → 완료 */
(function () {
  'use strict';
  const TAKEN = ['admin', 'hangyeol', 'hangyeol_kim', 'test01'];
  document.addEventListener('DOMContentLoaded', () => {
    const steps = [...document.querySelectorAll('[data-steps] .step')], panels = [...document.querySelectorAll('[data-step]')];
    function show(n) {
      panels.forEach((p, i) => { p.hidden = i !== n - 1; });
      steps.forEach((s, i) => { s.classList.toggle('is_done', i < n - 1); if (i === n - 1) s.setAttribute('aria-current', 'step'); else s.removeAttribute('aria-current'); });
      const h = panels[n - 1].querySelector('h2'); h.setAttribute('tabindex', '-1'); h.focus();
    }
    const f1 = document.getElementById('j1-form');
    UI.initAgree(f1.querySelector('[data-agree-box]'));
    UI.liveCheck(f1);
    f1.addEventListener('submit', e => { e.preventDefault(); if (UI.checkForm(f1)) show(2); });

    const f2 = document.getElementById('j2-form');
    UI.liveCheck(f2);
    document.querySelector('[data-prev]').addEventListener('click', () => show(1));
    f2.addEventListener('change', e => { if (e.target.name === 'jtype') f2.querySelector('[data-org-row]').hidden = e.target.value !== 'org'; });
    // 아이디 중복 확인
    const id = document.getElementById('j-id'), dupOk = f2.querySelector('[data-dup-ok]');
    let checked = '';
    id.addEventListener('input', () => { checked = ''; dupOk.textContent = ''; });
    f2.querySelector('[data-dup]').addEventListener('click', () => {
      const v = id.value.trim();
      UI.setError(id, '');
      if (!v || !/^[a-z][a-z0-9_]{4,15}$/.test(v)) { UI.setError(id, '영문 소문자로 시작하는 5–16자로 입력한 뒤 확인해 주세요.'); id.focus(); return; }
      if (TAKEN.includes(v)) { UI.setError(id, '이미 쓰고 있는 아이디입니다. 다른 아이디를 입력해 주세요.'); id.focus(); return; }
      checked = v; dupOk.textContent = '쓸 수 있는 아이디입니다.';
    });
    // 비밀번호 세기
    const pw = document.getElementById('j-pw'), meter = f2.querySelector('[data-meter]'), mtxt = f2.querySelector('[data-meter-txt]');
    pw.addEventListener('input', () => {
      const v = pw.value;
      const score = [v.length >= 9, /[a-zA-Z]/.test(v) && /\d/.test(v), /[^a-zA-Z0-9]/.test(v)].filter(Boolean).length;
      meter.dataset.lv = v ? Math.max(1, score) : 0;
      mtxt.textContent = v ? '안전도: ' + ['', '약함', '보통', '강함'][Math.max(1, score)] : '';
    });
    f2.addEventListener('submit', e => {
      e.preventDefault();
      if (!UI.checkForm(f2)) return;
      if (checked !== id.value.trim()) { UI.setError(id, '아이디 중복 확인을 눌러 주세요.'); id.focus(); return; }
      document.querySelector('[data-j-done]').textContent = document.getElementById('j-name').value.trim() + ' 님, 아이디 ' + checked + '로 가입했어요. 이제 시설과 장비를 예약할 수 있어요.';
      show(3);
    });
  });
})();

/* joinForm.js — 회원가입 3단계: 약관(UI.initAgree) → 정보(중복 확인 · 비밀번호 세기 · UI.checkForm) → 완료 */
document.addEventListener('DOMContentLoaded', () => {
  const { esc } = Kit;
  const $ = s => document.querySelector(s);
  const root = $('[data-step-root]');
  UI.initAgree($('[data-agree-box]'));
  const f1 = $('#j1-form'), f2 = $('#j2-form');
  UI.liveCheck(f1); UI.liveCheck(f2);
  f1.addEventListener('submit', e => { e.preventDefault(); if (UI.checkForm(f1)) UI.goStep(root, 2); });
  $('[data-prev]').addEventListener('click', () => UI.goStep(root, 1));
  let dupOk = '';
  $('[data-dup]').addEventListener('click', () => {
    const v = $('#j-id').value.trim(), msg = $('[data-dup-msg]');
    if (!v) { UI.setError($('#j-id'), '아이디를 입력해 주세요.'); return; }
    const taken = ['seojin_yoon', 'admin', 'hangyeol'].includes(v);
    dupOk = taken ? '' : v;
    msg.textContent = taken ? '이미 쓰는 아이디예요. 다른 아이디를 넣어 주세요.' : '쓸 수 있는 아이디예요.';
    msg.className = 'frm_help ' + (taken ? 'txt_err' : 'txt_ok');
  });
  const meter = $('[data-meter]');
  $('#j-pw').addEventListener('input', e => {
    const v = e.target.value; let s = 0;
    if (v.length >= 9) s++; if (/[a-zA-Z]/.test(v) && /\d/.test(v)) s++; if (/[^a-zA-Z0-9]/.test(v) && v.length >= 12) s++;
    meter.dataset.lv = s;
    meter.querySelector('b').textContent = v ? ['약함', '보통', '안전', '아주 안전'][s] : '비밀번호 세기';
  });
  f2.addEventListener('submit', e => {
    e.preventDefault();
    if (!UI.checkForm(f2)) return;
    if (dupOk !== $('#j-id').value.trim()) { UI.setError($('#j-id'), '아이디 중복 확인을 해 주세요.'); $('#j-id').focus(); return; }
    $('[data-j-done]').innerHTML = '<b>' + esc($('#j-name').value) + '</b> 님, 아이디 <b>' + esc($('#j-id').value) + '</b>로 가입했어요. 이제 신청할 때 정보를 다시 쓰지 않아도 돼요.';
    UI.goStep(root, 3);
  });
});

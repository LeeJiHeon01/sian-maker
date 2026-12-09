/* visitForm.js — 찾아가는 교육: 프로그램 카드 → 단체 신청서 검사(UI.checkForm) → 접수 완료 */
document.addEventListener('DOMContentLoaded', () => {
  const { esc, imgPath } = Kit;
  const $ = s => document.querySelector(s);
  $('[data-vpg]').innerHTML = MOCK.visitPrograms.map(p => '<li><article class="vpg_card"><img src="' + imgPath(p.img) + '" alt="" loading="lazy" width="400" height="260">' +
    '<div><h3>' + esc(p.name) + '</h3><dl class="kv"><div><dt>대상</dt><dd>' + esc(p.target) + '</dd></div><div><dt>시간</dt><dd>' + esc(p.time) + '</dd></div><div><dt>내용</dt><dd>' + esc(p.desc) + '</dd></div></dl>' +
    '<button class="btn btn_sm btn_line" type="button" data-pick-prog="' + p.id + '">이 프로그램으로 신청</button></div></article></li>').join('');
  $('[data-vpg]').addEventListener('click', e => {
    const b = e.target.closest('[data-pick-prog]');
    if (!b) return;
    const r = document.querySelector('[name="v-prog"][value="' + b.dataset.pickProg + '"]');
    r.checked = true; r.dispatchEvent(new Event('change', { bubbles: true }));
    $('#v-org').focus();
  });
  // 희망 날짜: 3주 뒤부터
  const min = new Date(); min.setDate(min.getDate() + 21);
  $('#v-date').min = min.getFullYear() + '-' + Kit.pad(min.getMonth() + 1) + '-' + Kit.pad(min.getDate());
  const form = $('#v-form');
  UI.liveCheck(form);
  form.addEventListener('submit', e => {
    e.preventDefault();
    if (!UI.checkForm(form)) return;
    const prog = MOCK.visitPrograms.find(p => p.id === form.querySelector('[name="v-prog"]:checked').value);
    $('[data-v-done]').innerHTML = '<b>' + esc($('#v-org').value) + '</b> · ' + esc(prog.name) + ' 프로그램, ' + esc($('#v-num').value) + '명. 담당자가 2일(근무일) 안에 <b class="txt_num">' + esc($('#v-phone').value) + '</b>로 전화드려요.';
    UI.goStep(document.querySelector('[data-step-root]'), 2);
  });
});

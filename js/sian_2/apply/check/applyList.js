/* applyList.js — 신청 확인 · 취소: 이름 · 휴대전화 조회(UI.checkForm) → 신청 표 → 취소(빨간 확인 창) */
document.addEventListener('DOMContentLoaded', () => {
  const { esc } = Kit;
  const $ = s => document.querySelector(s);
  const form = $('#lk-form');
  UI.liveCheck(form);
  // 가상 내역 = 이 브라우저에서 낸 신청 + 내 강의실 진행 중 내역
  const rows = () => UI.applications().map(a => ({ no: a.no, cid: a.courseId, status: a.waitNo ? 'wait' : 'pick', waitNo: a.waitNo }))
    .concat(MOCK.myCourses.filter(m => ['pick', 'wait', 'study', 'cancel'].includes(m.status)));
  let canceled = [];
  function draw() {
    $('[data-lk-rows]').innerHTML = rows().map(r => {
      const c = UI.courseById(r.cid), st = canceled.includes(r.no) ? 'cancel' : r.status, b = UI.MY_ST[st];
      const can = ['pick', 'wait'].includes(st);
      return '<tr><td class="txt_num">' + r.no + '</td><td class="ta_left"><a href="' + UI.url('courseDetail', { id: c.id }) + '">' + esc(c.title) + '</a></td><td class="txt_num">' + c.period + '</td>' +
        '<td><span class="bdg ' + b[0] + '">' + b[1] + (st === 'wait' && r.waitNo ? ' ' + r.waitNo + '번' : '') + '</span></td>' +
        '<td>' + (can ? '<button class="btn btn_sm btn_dngl" type="button" data-cancel="' + r.no + '">신청 취소<span class="blind">: ' + esc(c.title) + '</span></button>' : '<span class="txt_mute">-</span>') + '</td></tr>';
    }).join('');
  }
  form.addEventListener('submit', e => {
    e.preventDefault();
    if (!UI.checkForm(form)) return;
    draw();
    $('[data-lk-result]').hidden = false;
    $('#lr-tit').focus();
  });
  $('[data-lk-rows]').addEventListener('click', e => {
    const b = e.target.closest('[data-cancel]');
    if (!b) return;
    UI.confirm('신청번호 ' + b.dataset.cancel + ' 신청을 취소할까요? 취소하면 대기 순번도 함께 사라지고 되돌릴 수 없습니다.', '신청 취소', true).then(ok => {
      if (!ok) return;
      canceled.push(b.dataset.cancel); draw();
      App.toast('신청을 취소했어요');
    });
  });
});

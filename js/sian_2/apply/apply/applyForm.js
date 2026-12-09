/* applyForm.js — 온라인 수강 신청 3단계(?id=과정): 과정 고르기 → 신청서(UI.checkForm) → 완료. 신청 내역은 App.store(UI.KEY_APPLIED) */
document.addEventListener('DOMContentLoaded', () => {
  const { esc, imgPath, formatDate } = Kit;
  const $ = s => document.querySelector(s);
  const root = $('[data-step-root]');
  const open = MOCK.courses.filter(c => UI.courseState(c) === 'open');
  let pick = UI.courseById(App.getParam('id'));
  if (pick && UI.courseState(pick) !== 'open') pick = null;
  function drawPick() {
    $('[data-pick-list]').innerHTML = open.map(c => {
      const s = UI.seatInfo(c), done = UI.appliedTo(c.id);
      return '<li><label class="pick_item' + (done ? ' is_done' : '') + '"><input type="radio" name="pick" value="' + c.id + '"' + (pick && pick.id === c.id ? ' checked' : '') + (done ? ' disabled' : '') + '>' +
        '<span class="pick_body"><span class="pick_top"><span class="tag">' + UI.LEVEL_LABEL[c.level] + '</span><span class="pick_tgt">' + esc(c.target) + '</span><span class="pick_dd">' + UI.dday(c.deadline) + '</span></span>' +
        '<b class="pick_tit">' + esc(c.title) + '</b><span class="pick_meta">' + c.period + ' (' + c.days + ') ' + c.time + '</span>' +
        '<span class="pick_seat ' + s.cls + '">' + (done ? '이미 신청한 과정' : s.text) + '</span></span></label></li>';
    }).join('');
  }
  function drawSum() {
    const a = $('[data-asum]');
    if (!pick) { a.innerHTML = '<p class="asum_none">왼쪽에서 과정을 골라 주세요.</p>'; return; }
    a.innerHTML = '<img src="' + imgPath(pick.img) + '" alt="" width="400" height="250"><div class="asum_body"><p class="asum_lbl">고른 과정</p><h3>' + esc(pick.title) + '</h3>' +
      '<dl class="kv"><div><dt>기간</dt><dd>' + pick.period + ' (' + pick.days + ')</dd></div><div><dt>시간</dt><dd>' + pick.time + '</dd></div><div><dt>장소</dt><dd>' + esc(pick.place) + '</dd></div><div><dt>마감</dt><dd>' + formatDate(pick.deadline) + '</dd></div></dl>' +
      (pick.applied >= pick.capacity ? '<p class="asum_warn">정원이 차서 <b>대기 접수</b>돼요.</p>' : '') + '</div>';
  }
  drawPick(); drawSum();
  $('[data-pick-list]').addEventListener('change', e => { pick = UI.courseById(e.target.value); $('[data-pick-err]').textContent = ''; drawSum(); });
  $('[data-next]').addEventListener('click', () => {
    if (!pick) { $('[data-pick-err]').textContent = '신청할 과정을 골라 주세요.'; $('[name="pick"]').focus(); return; }
    UI.goStep(root, 2);
  });
  document.querySelector('[data-prev]').addEventListener('click', () => UI.goStep(root, 1));
  UI.initAgree(document.querySelector('[data-agree-box]'));
  const form = $('#ap-form');
  UI.liveCheck(form);
  form.addEventListener('submit', e => {
    e.preventDefault();
    if (!UI.checkForm(form)) return;
    const list = UI.applications();
    const wait = pick.applied >= pick.capacity;
    const app = { courseId: pick.id, name: $('#ap-name').value.trim(), phone: $('#ap-phone').value.trim(), resident: form.querySelector('[name="ap-res"]:checked').value,
      waitNo: wait ? 3 + list.filter(a => a.waitNo).length : 0, no: 'AI-2612-' + String(pick.id).padStart(2, '0') + String(4100 + list.length * 7 + pick.applied).slice(-4) };
    App.store.set(UI.KEY_APPLIED, list.concat(app));
    $('[data-done-tit]').textContent = wait ? '대기 ' + app.waitNo + '번으로 접수됐어요' : '신청이 접수됐어요';
    $('[data-done-desc]').innerHTML = '개강 5일 전까지 <b class="txt_num">' + esc(app.phone) + '</b>로 선정 결과를 문자로 보내 드려요.';
    $('[data-done-kv]').innerHTML = '<div><dt>신청번호</dt><dd class="txt_num">' + app.no + '</dd></div><div><dt>과정</dt><dd>' + esc(pick.title) + '</dd></div><div><dt>신청자</dt><dd>' + esc(app.name) + ' · ' + esc(app.resident) + '</dd></div>';
    UI.goStep(root, 3);
  });
  $('[data-again]').addEventListener('click', () => { pick = null; form.reset(); drawPick(); drawSum(); UI.goStep(root, 1); });
  if (pick) $('[data-next]').focus({ preventScroll: true });
});

/* laptopForm.js — 노트북 대여: 기종별 남은 대수 → 대여 신청서(UI.checkForm) → 완료 */
document.addEventListener('DOMContentLoaded', () => {
  const { esc } = Kit;
  const $ = s => document.querySelector(s);
  $('[data-lap]').innerHTML = MOCK.laptops.map(l => {
    const pct = Math.round(l.left / l.total * 100);
    return '<li class="lap_item' + (l.left ? '' : ' is_out') + '"><h3>' + esc(l.name) + '</h3><p class="lap_spec">' + esc(l.spec) + '</p>' +
      '<p class="lap_left"><b class="txt_num">' + l.left + '</b>대 남음 <span class="txt_num">/ ' + l.total + '대</span></p><div class="seat_bar" aria-hidden="true"><span data-fill="' + pct + '"></span></div></li>';
  }).join('');
  document.querySelectorAll('[data-lap] [data-fill]').forEach(s => s.style.setProperty('--fill', s.dataset.fill + '%'));
  $('[data-lp-kinds]').innerHTML = MOCK.laptops.map((l, i) => '<label class="chk chk_radio"><input type="radio" name="lp-kind" value="' + l.id + '"' + (i === 0 ? ' required data-name="기종"' : '') + (l.left ? '' : ' disabled') + '><span class="chk_box"></span><span>' + esc(l.name) + (l.left ? '' : ' (모두 대여 중)') + '</span></label>').join('');
  const mine = MOCK.myCourses.filter(m => m.status === 'study' || m.status === 'pick');
  $('#lp-course').insertAdjacentHTML('beforeend', mine.map(m => '<option value="' + m.cid + '">' + esc(UI.courseById(m.cid).title) + '</option>').join(''));
  const form = $('#lp-form');
  UI.liveCheck(form);
  form.addEventListener('submit', e => {
    e.preventDefault();
    if (!UI.checkForm(form)) return;
    const m = mine.find(x => String(x.cid) === $('#lp-course').value), c = UI.courseById(m.cid);
    const kind = MOCK.laptops.find(l => String(l.id) === form.querySelector('[name="lp-kind"]:checked').value);
    $('[data-lp-done]').innerHTML = '<b>' + esc(kind.name) + '</b>를 ' + (m.next ? '<b class="txt_num">' + UI.dayLabel(m.next) + '</b> 수업 날' : '첫 수업 날') + ' 받을 수 있어요. 「' + esc(c.title) + '」 마지막 수업 날 반납해 주세요.';
    UI.goStep(document.querySelector('[data-step-root]'), 2);
  });
});

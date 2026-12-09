/* courseDetail.js — 과정 상세(?id=): 사진 · 일정 · 좌석 · 신청 버튼 / 소개 · 회차 · 강사 · 유의 사항 */
document.addEventListener('DOMContentLoaded', () => {
  const { esc, imgPath, formatDate } = Kit;
  const $ = s => document.querySelector(s);
  const c = UI.courseById(App.getParam('id')) || MOCK.courses[0];
  const info = MOCK.courseInfo[c.id], t = UI.teacherOf(c.id), seat = UI.seatInfo(c), stt = UI.courseState(c);
  document.title = c.title + ' | 한결 AI 교육센터';
  $('[data-c-img]').src = imgPath(c.img);
  $('[data-c-lv]').textContent = UI.LEVEL_LABEL[c.level];
  $('[data-c-tgt]').innerHTML = '<span class="tag">' + esc(c.target) + '</span><span class="crs_dday' + (stt !== 'open' ? ' is_off' : '') + '">' + (stt === 'soon' ? '접수 예정' : stt === 'end' ? '모집 종료' : UI.dday(c.deadline)) + '</span>';
  $('[data-c-tit]').textContent = c.title;
  const kv = (k, v) => '<div><dt>' + k + '</dt><dd>' + v + '</dd></div>';
  $('[data-c-spec]').innerHTML = kv('기간', c.period + ' (' + c.days + ')') + kv('시간', c.time + ' · 총 ' + c.sessions + '회') + kv('장소', esc(c.place)) +
    kv('접수', (c.open ? formatDate(c.open) + ' – ' : '~ ') + formatDate(c.deadline)) + kv('수강료', '무료 <small class="txt_mute">(한결시민 · 재직 · 재학)</small>');
  const fill = Math.min(100, Math.round(c.applied / c.capacity * 100));
  const box = $('[data-c-seat]');
  box.className = 'seat ' + seat.cls;
  box.innerHTML = '<p class="seat_text"><span>' + seat.text + '</span><span><b>' + c.applied + '</b> / ' + c.capacity + '명</span></p><div class="seat_bar" aria-hidden="true"><span></span></div>';
  box.querySelector('.seat_bar span').style.setProperty('--fill', fill + '%');
  const saved = App.store.get(UI.KEY_SAVED, []).includes(c.id);
  const act = stt === 'open'
    ? (UI.appliedTo(c.id) ? '<span class="apb apb_done">신청 완료</span>' : '<a class="btn btn_pri" href="' + UI.url('applyForm', { id: c.id }) + '">' + (c.applied >= c.capacity ? '대기 신청하기' : '이 과정 신청하기') + Kit.ICON.arrow + '</a>')
    : '<span class="apb apb_off">' + (stt === 'soon' ? formatDate(c.open) + ' 9시 접수 시작' : '모집이 끝난 과정이에요') + '</span>';
  $('[data-c-act]').innerHTML = act + '<button class="save_btn" type="button" aria-pressed="' + saved + '" data-save aria-label="이 과정 찜하기">' + UI.HEART + '</button>';
  $('[data-save]').addEventListener('click', e => {
    const b = e.currentTarget, list = App.store.get(UI.KEY_SAVED, []), on = !list.includes(c.id);
    App.store.set(UI.KEY_SAVED, on ? list.concat(c.id) : list.filter(x => x !== c.id));
    b.setAttribute('aria-pressed', String(on));
    App.toast(on ? '찜한 과정에 담았어요' : '찜을 뺐어요');
  });
  $('[data-c-desc]').textContent = info.desc;
  $('[data-c-who]').innerHTML = info.who.map(w => '<li>' + esc(w) + '</li>').join('');
  $('[data-c-bring]').textContent = info.bring;
  $('[data-c-plan]').innerHTML = info.plan.map((p, i) => '<li><span class="plan_no txt_num">' + (i + 1) + '회</span><div><b>' + esc(p[0]) + '</b>' + (p[1] ? '<p>' + esc(p[1]) + '</p>' : '') + '</div></li>').join('');
  $('[data-c-teacher]').innerHTML = '<span class="tch_ava" aria-hidden="true">' + esc(t.name.charAt(0)) + '</span><div><p class="tch_name">' + esc(t.name) + ' <small>강사</small></p><p class="tch_field">' + esc(t.field) + '</p><p class="tch_bio">' + esc(t.career) + '</p></div>';
  $('[data-cdt]').setAttribute('aria-busy', 'false');
});

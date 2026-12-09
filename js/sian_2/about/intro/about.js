/* about.js — 센터 소개: 강사진 카드 · 걸어온 길을 MOCK에서 그림 */
document.addEventListener('DOMContentLoaded', () => {
  const { esc } = Kit;
  document.querySelector('[data-tchs]').innerHTML = MOCK.instructors.map(t => '<li class="tchs_item"><span class="tch_ava" aria-hidden="true">' + esc(t.name.charAt(0)) + '</span>' +
    '<h3 class="tch_name">' + esc(t.name) + '</h3><p class="tch_field">' + esc(t.field) + '</p><p class="tch_bio">' + esc(t.career) + '</p>' +
    '<p class="tch_crs">' + t.courses.filter(id => UI.courseState(UI.courseById(id)) !== 'end').map(id => '<a href="' + UI.url('courseDetail', { id }) + '">' + esc(UI.courseById(id).title.split(' — ')[0]) + '</a>').join('') + '</p></li>').join('');
  document.querySelector('[data-hist]').innerHTML = MOCK.history.map(h => '<li><b class="hist_y txt_num">' + h[0] + '</b><ul>' + h[1].map(x => '<li>' + esc(x) + '</li>').join('') + '</ul></li>').join('');
});

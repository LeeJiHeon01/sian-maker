/* reviewDetail.js — 후기 읽기(?id=): 별점 · 인용 · 본문 · 들은 과정 · 이전/다음 후기 */
document.addEventListener('DOMContentLoaded', () => {
  const { esc, formatDate } = Kit;
  const $ = s => document.querySelector(s);
  const all = MOCK.reviews.slice().sort((a, b) => b.date.localeCompare(a.date));
  const i = Math.max(0, all.findIndex(r => r.id === Number(App.getParam('id'))));
  const r = all[i], c = UI.courseById(r.course);
  $('[data-r-stars]').innerHTML = UI.stars(r.star);
  $('[data-r-quote]').textContent = r.quote;
  $('[data-r-who]').innerHTML = '<span class="rv_ava" aria-hidden="true">' + esc(r.name.charAt(0)) + '</span><span><b>' + esc(r.name) + ' 님</b><br><span class="rv_meta">' + esc(r.meta) + ' · ' + formatDate(r.date) + '</span></span>';
  $('[data-r-body]').innerHTML = MOCK.reviewBody.map(p => '<p>' + esc(p) + '</p>').join('');
  const a = $('[data-r-course]');
  a.href = UI.url('courseDetail', { id: c.id });
  a.innerHTML = '<span class="rvd_lbl">들은 과정</span><b>' + esc(c.title) + '</b><span class="rvd_go">과정 보기 ' + UI.IC.arrow + '</span>';
  const nav = (lbl, x) => '<div><dt>' + lbl + '</dt><dd>' + (x ? '<a href="' + UI.url('reviewDetail', { id: x.id }) + '">' + esc(x.name) + ' 님 — ' + esc(x.quote.slice(0, 40)) + '…</a>' : '<span class="txt_mute">' + lbl + '가 없습니다.</span>') + '</dd></div>';
  $('[data-v-nav]').innerHTML = nav('이전 후기', all[i + 1]) + nav('다음 후기', all[i - 1]);
  $('[data-view]').setAttribute('aria-busy', 'false');
});

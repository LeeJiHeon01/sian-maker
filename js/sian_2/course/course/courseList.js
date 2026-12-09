/* courseList.js — 전체 과정: 접수 상태 칩(?st=open|soon|end|all) · 수준 · 대상 · 찜만 · 검색 → 카드 그리드 + 쪽 번호 (UI.initList) */
document.addEventListener('DOMContentLoaded', () => {
  const $ = s => document.querySelector(s);
  const st = { state: ['open', 'soon', 'end', 'all'].includes(App.getParam('st')) ? App.getParam('st') : 'open', level: '', target: '', saved: false, q: '' };
  const all = MOCK.courses;
  // 칩 옆 개수
  ['open', 'soon', 'end'].forEach(k => { $('[data-cnt="' + k + '"]').textContent = all.filter(c => UI.courseState(c) === k).length; });
  $('[data-cnt="all"]').textContent = all.length;
  const fill = list => list.querySelectorAll('[data-fill]').forEach(s => s.style.setProperty('--fill', s.dataset.fill + '%'));
  const lst = UI.initList({
    list: $('[data-list]'), per: 9, count: $('[data-count]'), pager: $('[data-pager]'), focus: $('[data-count]'),
    render: c => '<li>' + UI.courseArticle(c) + '</li>', onDraw: fill,
    empty: '조건에 맞는 과정이 없어요. 거르기를 바꿔 보세요.',
    skel: '<li aria-hidden="true"><div class="skel skel_card"></div></li>'.repeat(3)
  });
  function apply() {
    const saved = App.store.get(UI.KEY_SAVED, []);
    lst.set(all.filter(c => (st.state === 'all' || UI.courseState(c) === st.state) && (!st.level || c.level === st.level) &&
      (!st.target || c.target === st.target) && (!st.saved || saved.includes(c.id)) && (!st.q || c.title.includes(st.q))));
  }
  UI.bindChips($('[data-chips="state"]'), v => { st.state = v; apply(); });
  if (st.state !== 'open') document.querySelectorAll('[data-chips="state"] .chip').forEach(c => c.setAttribute('aria-pressed', String(c.dataset.v === st.state)));
  $('#f-level').addEventListener('change', e => { st.level = e.target.value; apply(); });
  $('#f-target').addEventListener('change', e => { st.target = e.target.value; apply(); });
  $('#f-saved').addEventListener('change', e => { st.saved = e.target.checked; apply(); });
  UI.bindSearch($('[data-srch]'), (f, q) => { st.q = q; apply(); });
  // 찜 · 신청
  $('[data-list]').addEventListener('click', e => {
    const save = e.target.closest('[data-save]');
    if (save) {
      const id = Number(save.dataset.save), list = App.store.get(UI.KEY_SAVED, []);
      const on = !list.includes(id);
      App.store.set(UI.KEY_SAVED, on ? list.concat(id) : list.filter(x => x !== id));
      save.setAttribute('aria-pressed', String(on));
      App.toast(on ? '찜한 과정에 담았어요' : '찜을 뺐어요');
      if (st.saved) apply();
    }
    const ap = e.target.closest('[data-apply-course]');
    if (ap) location.href = UI.url('applyForm', { id: ap.dataset.applyCourse });
  });
  apply();
});

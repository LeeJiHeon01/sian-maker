/* myCourseList.js — 수강 현황: 회원 요약 · 상태 칩 → 과정 카드(출석 · 자료 · 수료증 · 신청 취소) */
document.addEventListener('DOMContentLoaded', () => {
  const { esc } = Kit;
  const $ = s => document.querySelector(s);
  const me = MOCK.me, list = MOCK.myCourses;
  const n = s => list.filter(m => s.includes(m.status)).length;
  $('[data-myh]').innerHTML = '<div class="myh_hi"><span class="rv_ava myh_ava" aria-hidden="true">' + esc(me.name.charAt(0)) + '</span><div><p class="myh_name"><b>' + esc(me.name) + '</b> 님, 오늘도 한 걸음</p><p class="myh_meta">' + esc(me.resident) + ' · 가입 ' + Kit.formatDate(me.since) + ' · <a href="' + UI.url('myInfoForm') + '">내 정보 수정</a></p></div></div>' +
    '<dl class="myh_stat"><div><dt>수강 중</dt><dd class="txt_num">' + n(['study']) + '</dd></div><div><dt>선정 · 대기</dt><dd class="txt_num">' + n(['pick', 'wait']) + '</dd></div><div><dt>수료</dt><dd class="txt_num">' + n(['done']) + '</dd></div><div><dt>찜한 과정</dt><dd class="txt_num">' + App.store.get(UI.KEY_SAVED, []).length + '</dd></div></dl>';
  const groups = { now: ['study', 'pick', 'wait'], done: ['done', 'fail', 'cancel'], all: Object.keys(UI.MY_ST) };
  let canceled = [];
  const items = g => list.map(m => canceled.includes(m.no) ? Object.assign({}, m, { status: 'cancel', waitNo: 0 }) : m).filter(m => groups[g].includes(m.status));
  let cur = 'now';
  ['now', 'done', 'all'].forEach(g => { document.querySelector('[data-cnt="' + g + '"]').textContent = items(g).length; });
  const lst = UI.initList({ list: $('[data-list]'), per: 10, count: $('[data-count]'), render: UI.myCourseCard, empty: '해당하는 과정이 없어요.',
    onDraw: l => l.querySelectorAll('[data-fill]').forEach(s => s.style.setProperty('--fill', s.dataset.fill + '%')) });
  UI.bindChips($('[data-chips="st"]'), v => { cur = v; lst.set(items(v)); });
  $('[data-list]').addEventListener('click', e => {
    const b = e.target.closest('[data-cancel]');
    if (!b) return;
    const m = list.find(x => x.no === b.dataset.cancel);
    UI.confirm('「' + UI.courseById(m.cid).title + '」 신청을 취소할까요? 취소하면 자리(또는 대기 순번)가 다음 사람에게 넘어가고 되돌릴 수 없습니다.', '신청 취소', true).then(ok => {
      if (!ok) return;
      canceled.push(m.no); lst.set(items(cur));
      ['now', 'done', 'all'].forEach(g => { document.querySelector('[data-cnt="' + g + '"]').textContent = items(g).length; });
      App.toast('신청을 취소했어요');
    });
  });
  lst.set(items('now'));
});

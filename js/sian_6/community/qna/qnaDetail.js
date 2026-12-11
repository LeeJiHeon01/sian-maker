/* qnaDetail.js — 질문 보기(?id=): 질문 · 답변(대기면 안내) · 이전/다음 글 */
document.addEventListener('DOMContentLoaded', () => {
  const { esc, formatDate } = Kit;
  const $ = s => document.querySelector(s);
  const open = MOCK.qna.filter(x => !x.lock);
  const i = Math.max(0, open.findIndex(x => x.id === Number(App.getParam('id'))));
  const x = open[i], st = UI.QNA_ST[x.status];
  $('[data-v-tags]').innerHTML = '<span class="tag">' + esc(x.cat) + '</span><span class="bdg ' + st[0] + '">' + st[1] + '</span>';
  $('[data-v-tit]').textContent = x.title;
  $('[data-v-meta]').innerHTML = '<div><dt>작성자</dt><dd>' + esc(x.writer) + '</dd></div><div><dt>등록일</dt><dd>' + formatDate(x.date) + '</dd></div><div><dt>조회</dt><dd>' + x.views + '</dd></div>';
  $('[data-q-body]').textContent = MOCK.qnaBody.q;
  $('[data-a]').innerHTML = x.status === 'done'
    ? '<span class="qa_mk" aria-hidden="true">A</span><div><p class="qa_by">' + esc(MOCK.qnaBody.by) + '</p>' + MOCK.qnaBody.a.map(p => '<p>' + esc(p) + '</p>').join('') + '</div>'
    : '<span class="qa_mk" aria-hidden="true">A</span><div><p>담당자가 확인하고 있어요. 2일(근무일) 안에 답변드릴게요.</p></div>';
  if (x.status !== 'done') $('[data-a]').classList.add('is_wait');
  const nav = (lbl, y) => '<div><dt>' + lbl + '</dt><dd>' + (y ? '<a href="' + UI.url('qnaDetail', { id: y.id }) + '">' + esc(y.title) + '</a>' : '<span class="txt_mute">' + lbl + '이 없습니다.</span>') + '</dd></div>';
  $('[data-v-nav]').innerHTML = nav('이전 글', open[i + 1]) + nav('다음 글', open[i - 1]);
  $('[data-view]').setAttribute('aria-busy', 'false');
});

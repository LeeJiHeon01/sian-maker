/* qnaDetail.js — 질문 보기(?id=): 질문 + 답변(대기면 안내) + 이전/다음 글 */
(function () {
  'use strict';
  const { esc, formatDate } = Kit;
  document.addEventListener('DOMContentLoaded', () => {
    const all = MOCK.qna.filter(q => !q.secret);
    const i = Math.max(0, all.findIndex(q => String(q.id) === (App.getParam('id') || String(all[1].id))));
    const q = all[i], s = MOCK.qnaSample;
    document.title = q.title + ' | Q&A | 한결시민지원원';
    document.querySelector('[data-v-tag]').innerHTML = '<span class="tag">' + esc(q.cat) + '</span> <span class="badge ' + (q.status === 'done' ? 'b_ok">답변 완료' : 'b_wait">답변 대기') + '</span>';
    document.querySelector('[data-v-tit]').textContent = q.title;
    document.querySelector('[data-v-meta]').innerHTML = '<div><dt>작성자</dt><dd>' + esc(q.author) + '</dd></div><div><dt>등록일</dt><dd><time datetime="' + q.date + '">' + formatDate(q.date) + '</time></dd></div><div><dt>조회</dt><dd class="txt_num">' + q.views + '</dd></div>';
    document.querySelector('[data-v-q]').textContent = s.question;
    const a = document.querySelector('[data-v-a]');
    a.innerHTML = q.status === 'done'
      ? '<h3 class="qa_lbl" id="a-lbl"><i aria-hidden="true">A</i>답변 <small>' + esc(s.answeredBy) + ' · ' + s.answeredAt + '</small></h3>' + s.answer.map(p => '<p>' + esc(p) + '</p>').join('')
      : '<h3 class="qa_lbl" id="a-lbl"><i aria-hidden="true">A</i>답변</h3><p>담당 부서에서 확인하고 있어요. 2일(근무일) 안에 답을 드립니다.</p>';
    const nav = (lbl, x) => '<div><dt>' + lbl + '</dt><dd>' + (x ? '<a href="' + UI.url('qnaDetail', { id: x.id }) + '">' + esc(x.title) + '</a>' : '<span class="txt_mute">' + lbl + ' 글이 없습니다.</span>') + '</dd></div>';
    document.querySelector('[data-v-nav]').innerHTML = nav('이전 글', all[i + 1]) + nav('다음 글', all[i - 1]);
  });
})();

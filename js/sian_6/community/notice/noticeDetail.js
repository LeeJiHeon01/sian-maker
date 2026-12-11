/* noticeDetail.js — 공지 보기(?id=): 머리 · 본문 · 첨부(내려받기 아이콘 + 파일명 + 크기) · 이전/다음 글 */
document.addEventListener('DOMContentLoaded', () => {
  const { esc, formatDate } = Kit;
  const $ = s => document.querySelector(s);
  const all = MOCK.notices;
  const i = Math.max(0, all.findIndex(n => n.id === Number(App.getParam('id'))));
  const n = all[i];
  document.title = n.title + ' | 한결 AI 교육센터';
  $('[data-v-tags]').innerHTML = '<span class="tag">' + esc(n.tag) + '</span>' + (n.pin ? '<span class="tag tag_line">고정 공지</span>' : '');
  $('[data-v-tit]').textContent = n.title;
  $('[data-v-meta]').innerHTML = '<div><dt>작성</dt><dd>교육운영팀</dd></div><div><dt>등록일</dt><dd>' + formatDate(n.date) + '</dd></div><div><dt>조회</dt><dd>' + n.views.toLocaleString() + '</dd></div>';
  $('[data-v-body]').innerHTML = '<p>' + esc(MOCK.noticeBody[0]) + '</p><h3>일정</h3><div class="tbl_wrap"><table class="tbl"><caption class="blind">주요 일정</caption><tbody>' +
    '<tr><th scope="row">접수</th><td class="ta_left">11월 16일(월) 09:00 – 11월 30일(월) 18:00</td></tr><tr><th scope="row">선정 안내</th><td class="ta_left">개강 5일 전까지 문자</td></tr><tr><th scope="row">문의</th><td class="ta_left">수강 상담 031-555-0240</td></tr></tbody></table></div>' +
    '<h3>알아 두세요</h3><p>' + esc(MOCK.noticeBody[1]) + '</p><p>' + esc(MOCK.noticeBody[2]) + '</p>';
  const files = $('[data-v-files]');
  if (n.files.length) { files.hidden = false; files.innerHTML = '<p class="files_tit">첨부 파일 ' + n.files.length + '개</p>' + n.files.map(UI.fileBtn).join(''); }
  const nav = (lbl, x) => '<div><dt>' + lbl + '</dt><dd>' + (x ? '<a href="' + UI.url('noticeDetail', { id: x.id }) + '">' + esc(x.title) + '</a>' : '<span class="txt_mute">' + lbl + '이 없습니다.</span>') + '</dd></div>';
  $('[data-v-nav]').innerHTML = nav('이전 글', all[i + 1]) + nav('다음 글', all[i - 1]);
  $('[data-view]').setAttribute('aria-busy', 'false');
});

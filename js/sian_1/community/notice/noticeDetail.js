/* noticeDetail.js — 공지 보기(?id=): 머리 · 본문 · 첨부 · 이전/다음 글 */
(function () {
  'use strict';
  const { esc, formatDate } = Kit;
  document.addEventListener('DOMContentLoaded', () => {
    const all = MOCK.notices;
    const i = Math.max(0, all.findIndex(n => String(n.id) === (App.getParam('id') || '1')));
    const n = all[i];
    document.title = n.title + ' | 공지사항 | 한결시민지원원';
    document.querySelector('[data-v-tag]').innerHTML = '<span class="tag">' + esc(n.tag) + '</span>' + (n.pin ? ' <span class="tag tag_line">고정 공지</span>' : '');
    document.querySelector('[data-v-tit]').textContent = n.title;
    document.querySelector('[data-v-meta]').innerHTML = '<div><dt>작성</dt><dd>' + esc(n.author) + '</dd></div><div><dt>등록일</dt><dd><time datetime="' + n.date + '">' + formatDate(n.date) + '</time></dd></div><div><dt>조회</dt><dd class="txt_num">' + (n.views + 1).toLocaleString('ko-KR') + '</dd></div>';
    const rows = MOCK.noticeTable.map(r => '<tr><th scope="row">' + esc(r[0]) + '</th><td class="ta_left">' + esc(r[1]) + '</td></tr>').join('');
    document.querySelector('[data-v-body]').innerHTML =
      '<p>' + esc(MOCK.noticeBody[0]) + '</p>' +
      '<h3>접수 일정</h3><div class="tbl_wrap"><table class="tbl"><caption class="blind">접수 일정 요약</caption><tbody>' + rows + '</tbody></table></div>' +
      '<h3>유의 사항</h3><p>' + esc(MOCK.noticeBody[1]) + '</p><p>' + esc(MOCK.noticeBody[2]) + '</p>';
    const files = document.querySelector('[data-v-files]');
    if (n.files.length) {
      files.hidden = false;
      files.innerHTML = '<p class="files_tit">첨부 파일 ' + n.files.length + '개</p>' + n.files.map(f =>
        '<button class="file" type="button" data-dl="' + esc(f[0]) + '"><span class="file_ic">' + UI.IC.dl + '</span><span class="file_name">' + esc(f[0]) + '</span><span class="file_size"><span class="blind">크기 </span>' + f[1] + '</span><span class="blind"> 내려받기</span></button>').join('');
    }
    const nav = (lbl, x) => '<div><dt>' + lbl + '</dt><dd>' + (x ? '<a href="' + UI.url('noticeDetail', { id: x.id }) + '">' + esc(x.title) + '</a>' : '<span class="txt_mute">' + lbl + ' 글이 없습니다.</span>') + '</dd></div>';
    document.querySelector('[data-v-nav]').innerHTML = nav('이전 글', all[i + 1]) + nav('다음 글', all[i - 1]);
    document.querySelector('[data-view]').setAttribute('aria-busy', 'false');
  });
})();

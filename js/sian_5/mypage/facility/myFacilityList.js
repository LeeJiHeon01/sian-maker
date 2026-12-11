/* myFacilityList.js — 시설 예약 내역: 회원 요약 · 상태 칩 · 표 · 예약 취소(확인 창) */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const rows = MOCK.myFacility.map(r => Object.assign({}, r));
    UI.myHead(rows, [['진행 중', r => ['wait', 'ok', 'pay'].includes(r.status)], ['결제 대기', r => r.status === 'pay', true], ['이용 완료', r => r.status === 'done']]);
    UI.myTable(rows, UI.myFacRow, 7, [['', '전체'], ['wait', '승인 대기'], ['pay', '결제 대기'], ['ok', '승인'], ['done', '이용 완료'], ['cancel', '취소']]);
  });
})();

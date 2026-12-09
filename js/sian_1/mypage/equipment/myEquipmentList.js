/* myEquipmentList.js — 장비 예약 내역: 상태 칩 · 표 · 하루 연장 · 예약 취소 */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const rows = MOCK.myEquipment.map(r => Object.assign({}, r));
    UI.myHead(rows, [['대여 중', r => r.status === 'use'], ['수령 대기', r => r.status === 'ok'], ['반납 완료', r => r.status === 'done']]);
    UI.myTable(rows, UI.myEqRow, 6, [['', '전체'], ['use', '대여 중'], ['ok', '수령 대기'], ['wait', '승인 대기'], ['done', '반납 완료'], ['cancel', '취소']]);
  });
})();

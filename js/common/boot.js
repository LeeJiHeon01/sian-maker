/* js/common/boot.js — <head>에서 defer 없이 가장 먼저 불러온다.
   JS가 켜진 경우에만 등장 애니메이션 대기 상태(.js [data-reveal])를 쓰기 위한 표시 (JS 꺼져도 내용은 보임) */
document.documentElement.classList.add('js');

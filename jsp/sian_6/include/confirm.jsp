<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 확인 창 (신청 취소 · 탈퇴 등). 쓰는 법: UI.confirm('문장', '확인 버튼 글자', 위험?).then(ok => …) --%>
<div class="modal" id="cfm" role="alertdialog" aria-modal="true" aria-labelledby="cfm-tit" aria-describedby="cfm-msg">
  <div class="mdl_card cfm">
    <h2 class="cfm_tit" id="cfm-tit">확인해 주세요</h2>
    <p class="cfm_msg" id="cfm-msg" data-cfm-msg></p>
    <div class="cfm_act">
      <button class="btn btn_line" type="button" data-cfm-no>돌아가기</button>
      <button class="btn btn_pri" type="button" data-cfm-ok>확인</button>
    </div>
  </div>
</div>

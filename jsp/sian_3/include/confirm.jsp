<%-- 시안 3 확인 창 : UI.confirm(문장, 버튼 글자, 위험) 이 쓴다 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<div class="popup_dim" id="confirm_pop" data-layer role="alertdialog" aria-modal="true" aria-labelledby="confirm_tit" aria-describedby="confirm_msg" hidden>
	<div class="popup_box">
		<div class="popup_body">
			<h2 class="popup_tit" id="confirm_tit">확인해 주세요</h2>
			<p id="confirm_msg" data-confirm-msg></p>
		</div>
		<div class="btn_wrap">
			<button type="button" class="btn btn-line-dark" data-confirm-no><span>취소</span></button>
			<button type="button" class="btn btn-primary" data-confirm-ok>확인</button>
		</div>
	</div>
</div>

<%-- 시안 1 질문 남기기 : 분류와 제목, 내용을 적어 질문을 남깁니다. (tools/build_sian_1.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_1/include/head.jsp" %>
<title>질문 남기기 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_1/community/qna/qnaForm.js"></script>
</head>
<body data-page="qna" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_1/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<nav class="location" aria-label="현재 위치">
			<div class="inner"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/notice/noticeList.jsp">알림 마당</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/qna/qnaList.jsp">묻고 답하기</a></li><li aria-current="page">질문 남기기</li></ol></div>
		</nav>
		<div class="inner sub_head">
			<div>
				<p class="sub_cate"><span>05</span>알림 마당</p>
				<h1 class="sub_tit">질문 남기기</h1>
				<p class="sub_exp">분류와 제목, 내용을 적어 질문을 남깁니다.</p>
			</div>
			<div class="sub_tools">
				<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
				<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
			</div>
		</div>
		<nav class="sub_tab_menu" aria-label="알림 마당 하위 메뉴">
			<div class="inner"><ul>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/notice/noticeList.jsp" data-menu="notice">공지사항</a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/archive/archiveList.jsp" data-menu="archive">학습 자료실</a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/faq/faq.jsp" data-menu="faq">자주 묻는 질문</a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/qna/qnaList.jsp" data-menu="qna">묻고 답하기</a></li>
			</ul></div>
		</nav>
	</div>
	<div class="sub_con">
		<div class="inner narrow">
			<form id="qna_form" novalidate>
				<div class="dl_tb_group">
					<div class="dl_tb_row"><dl class="dl_tb dl_tb_twin"><dt><label for="qa_cate">분류</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><select id="qa_cate" name="cate" class="form_select" required><option value="">고르기</option><option>수강</option><option>대관</option><option>동아리</option><option>기타</option></select></dd></dl><dl class="dl_tb dl_tb_twin"><dt>공개 여부<span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><fieldset><legend class="sr_only">공개 여부</legend><div class="radio_group"><span class="designRadio"><input type="radio" id="qs_0" name="secret" value="n" checked><label for="qs_0">공개</label></span><span class="designRadio"><input type="radio" id="qs_1" name="secret" value="y"><label for="qs_1">비공개</label></span></div></fieldset></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb"><dt><label for="qa_tit">제목</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><input type="text" id="qa_tit" name="tit" class="form_control" required maxlength="60"></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb"><dt><label for="qa_body">내용</label><span class="marking" aria-hidden="true">*</span><span class="sr_only">필수</span></dt><dd><textarea id="qa_body" name="body" class="form_control" required minlength="10" maxlength="2000" placeholder="10자 이상 적어 주세요. 주민등록번호 · 계좌번호는 적지 마세요."></textarea><p class="form_exp"><span id="qa_len">0</span> / 2,000자</p></dd></dl></div>
					<div class="dl_tb_row"><dl class="dl_tb"><dt><label for="qa_file">첨부</label></dt><dd><div class="designFile"><input type="file" id="qa_file" name="file" accept=".jpg,.jpeg,.png,.pdf,.hwp" data-max-mb="10"><label for="qa_file"><i class="icon-paperclip" aria-hidden="true"></i>파일 고르기</label><span class="file_name">선택한 파일 없음</span></div><p class="form_exp">JPG · PNG · PDF · HWP, 10MB 이하 1개</p></dd></dl></div>
				</div>
				<div class="btn_wrap"><div class="btn_left"><a href="${pageContext.request.contextPath}/jsp/sian_1/community/qna/qnaList.jsp" class="btn btn-line-dark">목록</a></div><div class="btn_right"><button type="submit" class="btn btn-primary">등록</button></div></div>
			</form>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_1/include/confirm.jsp" %>
<%@ include file="/jsp/sian_1/include/footer.jsp" %>
</body>
</html>

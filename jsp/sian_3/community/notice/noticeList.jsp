<%-- 시안 3 공지사항 : 지원사업 · 교육 · 센터 소식을 알립니다. (tools/build_sian_3.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>공지사항 | 다온시 소상공인 · 상권지원센터</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/board.css">
<script defer src="${pageContext.request.contextPath}/js/sian_3/community/notice/noticeList.js"></script>
</head>
<body data-page="notice" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<p class="sub_cate">알림 마당</p>
			<h1 class="sub_tit">공지사항</h1>
			<p class="sub_exp">지원사업 · 교육 · 센터 소식을 알립니다.</p>
			<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/community/notice/noticeList.jsp">알림 마당</a></li><li aria-current="page">공지사항</li></ol></nav>
		</div>
		<nav class="sub_tab_menu" aria-label="알림 마당 하위 메뉴"><div class="inner"><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/community/notice/noticeList.jsp" data-menu="notice">공지사항</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/community/archive/archiveList.jsp" data-menu="archive">자료실</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/community/faq/faq.jsp" data-menu="faq">자주 묻는 질문</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/community/qna/qnaList.jsp" data-menu="qna">묻고 답하기</a></li></ul>
			<div class="sub_tools"><button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button><button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button></div>
		</div></nav>
	</div>
	<div class="sub_con">
		<div class="inner">
			<form class="search_box" id="search_form" role="search">
				<div class="cate_list" id="cate_list" role="group" aria-label="분류 고르기"></div>
				<div class="inner_search">
					<label for="search_field" class="sr_only">검색 범위</label><select id="search_field" class="form_select"><option value="tit">제목</option><option value="body">내용</option></select><label for="search_q" class="sr_only">검색어</label>
					<input type="search" id="search_q" name="q" class="form_control" placeholder="제목으로 찾기">
					<button type="submit" class="btn btn-dark"><i class="icon-search" aria-hidden="true"></i>검색</button>
				</div>
			</form>
			<div class="bbs_top" id="list_top">
				<p class="total">전체 <strong id="list_count">0</strong>건</p>
			</div>
			<div class="tb_wrap">
				<table class="bbsList">
					<caption class="sr_only">공지사항 목록: 번호, 분류, 제목, 작성, 등록일, 조회</caption>
					<colgroup>
						<col class="width10">
						<col class="width10">
						<col>
						<col class="width15">
						<col class="width15">
						<col class="width10">
					</colgroup>
					<thead>
						<tr>
							<th scope="col" class="m_hide">번호</th>
							<th scope="col" class="pc_col">분류</th>
							<th scope="col">제목</th>
							<th scope="col" class="pc_col">작성</th>
							<th scope="col">등록일</th>
							<th scope="col" class="m_hide">조회</th>
						</tr>
					</thead>
					<tbody id="list" aria-live="polite"></tbody>
				</table>
			</div>
			<nav class="pagination" id="pager" aria-label="쪽 번호"></nav>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_3/include/confirm.jsp" %>
<%@ include file="/jsp/sian_3/include/footer.jsp" %>
</body>
</html>

<%-- 시안 3 컴포넌트 모음 : main.css 없이 공통 부품(직각 버튼 · 꼬리표 배지 · 섹션 머리 · 더보기 · 빈 상태 · 불러오는 중 · 토스트)을 확인한다 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>컴포넌트 모음 | 다온시 소상공인 · 상권지원센터</title>
</head>
<body data-page="ui" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con" class="ui_page">
	<div class="inner">
		<div class="sec_head">
			<div>
				<p class="sec_eyebrow">시안 3</p>
				<h1 class="main_tit">컴포넌트 모음</h1>
				<p class="main_exp">시안 3에서 여러 화면이 같이 쓰는 부품입니다.</p>
			</div>
			<a href="#" class="link_more" data-soon>더보기<i class="icon-arrow-right" aria-hidden="true"></i></a>
		</div>
		<section class="ui_sec" aria-labelledby="ui_btn">
			<h2 id="ui_btn">버튼</h2>
			<div class="ui_row">
				<button type="button" class="btn btn-primary"><span>상담 예약하기</span><span class="btn_arw"><i class="icon-arrow-right" aria-hidden="true"></i></span></button>
				<button type="button" class="btn btn-dark"><span>지원사업 보기</span><span class="btn_arw"><i class="icon-arrow-right" aria-hidden="true"></i></span></button>
				<button type="button" class="btn btn-line-dark"><span>공고 모두 보기</span></button>
				<button type="button" class="btn btn-primary sm"><span>신청</span><span class="btn_arw"><i class="icon-arrow-right" aria-hidden="true"></i></span></button>
				<button type="button" class="btn btn-icon" aria-label="더보기"><i class="icon-plus" aria-hidden="true"></i></button>
			</div>
		</section>
		<section class="ui_sec" aria-labelledby="ui_badge">
			<h2 id="ui_badge">꼬리표 배지 · 분류</h2>
			<div class="ui_row">
				<span class="badge state ing">접수 중</span>
				<span class="badge state soon">마감 임박</span>
				<span class="badge state wait">대기</span>
				<span class="badge state end">마감</span>
				<span class="badge">경영 개선</span>
				<span class="badge md state ing">잔여 6석</span>
				<span class="cate">음식 · 카페</span>
			</div>
		</section>
		<section class="ui_sec" aria-labelledby="ui_state">
			<h2 id="ui_state">빈 상태 · 불러오는 중 · 알림</h2>
			<div class="ui_row">
				<div class="ui_box"><div class="no_list" role="status"><i class="icon-inbox" aria-hidden="true"></i><p>조건에 맞는 공고가 없습니다.</p></div></div>
				<div class="ui_box p15"><div class="skel_box" aria-hidden="true"><span class="skel_line"></span><span class="skel_line"></span><span class="skel_line"></span></div></div>
				<button type="button" class="btn btn-line-dark sm" data-soon><span>토스트 띄우기</span></button>
			</div>
		</section>
	</div>
</main>
<%@ include file="/jsp/sian_3/include/footer.jsp" %>
</body>
</html>

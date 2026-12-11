<%-- 시안 3 사이트맵 : 누리집의 모든 화면입니다. (tools/build_sian_3.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_3/include/head.jsp" %>
<title>사이트맵 | 다온시 소상공인 · 상권지원센터</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/board.css">
</head>
<body data-page="sitemap" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_3/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<p class="sub_cate">이용 도움</p>
			<h1 class="sub_tit">사이트맵</h1>
			<p class="sub_exp">누리집의 모든 화면입니다.</p>
			<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/search/search.jsp">이용 도움</a></li><li aria-current="page">사이트맵</li></ol></nav>
		</div>
		<nav class="sub_tab_menu" aria-label="이용 도움 하위 메뉴"><div class="inner"><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/search/search.jsp" data-menu="search">통합검색</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/sitemap/sitemap.jsp" data-menu="sitemap">사이트맵</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/policy/policy.jsp" data-menu="policy">개인정보처리방침</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/terms/terms.jsp" data-menu="terms">이용약관</a></li></ul>
			<div class="sub_tools"><button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button><button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button></div>
		</div></nav>
	</div>
	<div class="sub_con">
		<div class="inner">
			<div class="sitemap_list">
				<section aria-labelledby="sm_about">
					<h2 id="sm_about">센터 소개</h2>
					<ul>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/about/greeting/greeting.jsp">인사말<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/about/work/work.jsp">하는 일<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/about/location/location.jsp">오시는 길<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
					</ul>
				</section>
				<section aria-labelledby="sm_support">
					<h2 id="sm_support">지원사업</h2>
					<ul>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/biz/bizList.jsp">지원사업 공고<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/fund/fund.jsp">정책자금 안내<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/finder/finder.jsp">맞춤 지원 찾기<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
					</ul>
				</section>
				<section aria-labelledby="sm_market">
					<h2 id="sm_market">상권 정보</h2>
					<ul>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/market/map/shopMap.jsp">가게 찾기 지도<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/market/analysis/analysis.jsp">상권 분석<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/market/alley/alley.jsp">골목상권 소개<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
					</ul>
				</section>
				<section aria-labelledby="sm_edu">
					<h2 id="sm_edu">교육 · 컨설팅</h2>
					<ul>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/edu/edu/eduList.jsp">경영 교육<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/edu/consult/consultForm.jsp">1:1 컨설팅 예약<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/edu/guide/guide.jsp">교육 신청 안내<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
					</ul>
				</section>
				<section aria-labelledby="sm_community">
					<h2 id="sm_community">알림 마당</h2>
					<ul>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/community/notice/noticeList.jsp">공지사항<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/community/archive/archiveList.jsp">자료실<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/community/faq/faq.jsp">자주 묻는 질문<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/community/qna/qnaList.jsp">묻고 답하기<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
					</ul>
				</section>
				<section aria-labelledby="sm_mypage">
					<h2 id="sm_mypage">마이페이지</h2>
					<ul>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/mypage/apply/myApply.jsp">신청 내역<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/mypage/consult/myConsult.jsp">상담 예약 내역<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/mypage/info/myInfo.jsp">회원정보 수정<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
					</ul>
				</section>
				<section aria-labelledby="sm_member">
					<h2 id="sm_member">회원</h2>
					<ul>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/member/login/login.jsp">로그인<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/member/join/join.jsp">회원가입<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/member/find/find.jsp">아이디 · 비밀번호 찾기<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
					</ul>
				</section>
				<section aria-labelledby="sm_help">
					<h2 id="sm_help">이용 도움</h2>
					<ul>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/search/search.jsp">통합검색<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/sitemap/sitemap.jsp">사이트맵<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/policy/policy.jsp">개인정보처리방침<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/terms/terms.jsp">이용약관<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
					</ul>
				</section>
			</div>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_3/include/confirm.jsp" %>
<%@ include file="/jsp/sian_3/include/footer.jsp" %>
</body>
</html>

<%-- 시안 2 사이트맵 : 누리집의 모든 화면입니다. (tools/build_sian_2.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_2/include/head.jsp" %>
<title>사이트맵 | 가람시 평생학습관</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/board.css">
</head>
<body data-page="sitemap" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_2/include/header.jsp" %>
<main id="main_con">
	<div class="sub_top">
		<div class="inner sub_head">
			<div class="sub_head_txt">
				<nav class="location" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><i class="icon-house" aria-hidden="true"></i><span class="sr_only">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/search/search.jsp">이용 도움</a></li><li aria-current="page">사이트맵</li></ol></nav>
				<p class="sub_cate">이용 도움</p>
				<h1 class="sub_tit">사이트맵</h1>
				<p class="sub_exp">누리집의 모든 화면입니다.</p>
			</div>
			
		</div>
		<div class="inner">
			<nav class="sub_bar" aria-label="이용 도움 메뉴 이동">
				<a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp" class="sub_home" aria-label="홈으로"><i class="icon-house" aria-hidden="true"></i></a>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_g">이용 도움<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_g" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp">학습관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">강좌 신청</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp">학습 공간</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp">학습 동아리</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">알림 마당</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp">마이페이지</a></li></ul></div>
				<div class="sub_drop"><button type="button" class="sub_drop_btn" aria-expanded="false" aria-controls="drop_s">사이트맵<i class="icon-chevron-down" aria-hidden="true"></i></button><ul class="sub_drop_list" id="drop_s" hidden><li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/search/search.jsp" data-menu="search">통합검색</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/sitemap/sitemap.jsp" data-menu="sitemap">사이트맵</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/policy/policy.jsp" data-menu="policy">개인정보처리방침</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/terms/terms.jsp" data-menu="terms">이용약관</a></li></ul></div>
				<div class="sub_tools">
					<button type="button" class="btn btn-icon" data-print aria-label="이 화면 인쇄"><i class="icon-printer" aria-hidden="true"></i></button>
					<button type="button" class="btn btn-icon" data-copy-url aria-label="이 화면 주소 복사"><i class="icon-link" aria-hidden="true"></i></button>
				</div>
			</nav>
		</div>
	</div>
	<div class="sub_con">
		<div class="inner">
			<div class="sitemap_list">
				<section aria-labelledby="sm_about">
					<h2 id="sm_about">학습관 소개</h2>
					<ul>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/greeting/greeting.jsp">인사말<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/history/history.jsp">연혁<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/facility/facility.jsp">시설 안내<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/location/location.jsp">오시는 길<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
					</ul>
				</section>
				<section aria-labelledby="sm_course">
					<h2 id="sm_course">강좌 신청</h2>
					<ul>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/regular/regularList.jsp">정규 강좌<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/oneday/onedayList.jsp">원데이 특강<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/online/onlineList.jsp">온라인 강좌<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/guide/guide.jsp">수강 신청 안내<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
					</ul>
				</section>
				<section aria-labelledby="sm_space">
					<h2 id="sm_space">학습 공간</h2>
					<ul>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/space/space.jsp">공간 안내<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/rental/rentalForm.jsp">대관 신청<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/space/status/rentalStatus.jsp">대관 현황<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
					</ul>
				</section>
				<section aria-labelledby="sm_club">
					<h2 id="sm_club">학습 동아리</h2>
					<ul>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/club/clubList.jsp">동아리 찾기<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/register/clubForm.jsp">동아리 등록<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/club/news/clubNewsList.jsp">활동 소식<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
					</ul>
				</section>
				<section aria-labelledby="sm_community">
					<h2 id="sm_community">알림 마당</h2>
					<ul>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">공지사항<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/archive/archiveList.jsp">학습 자료실<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/faq/faq.jsp">자주 묻는 질문<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/qna/qnaList.jsp">묻고 답하기<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
					</ul>
				</section>
				<section aria-labelledby="sm_mypage">
					<h2 id="sm_mypage">마이페이지</h2>
					<ul>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourse.jsp">수강 내역<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/rental/myRental.jsp">대관 내역<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/info/myInfo.jsp">회원정보 수정<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
					</ul>
				</section>
				<section aria-labelledby="sm_member">
					<h2 id="sm_member">회원</h2>
					<ul>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/member/login/login.jsp">로그인<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/member/join/join.jsp">회원가입<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/member/find/find.jsp">아이디 · 비밀번호 찾기<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
					</ul>
				</section>
				<section aria-labelledby="sm_help">
					<h2 id="sm_help">이용 도움</h2>
					<ul>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/search/search.jsp">통합검색<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/sitemap/sitemap.jsp">사이트맵<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/policy/policy.jsp">개인정보처리방침<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/terms/terms.jsp">이용약관<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
					</ul>
				</section>
			</div>
		</div>
	</div>
</main>
<%@ include file="/jsp/sian_2/include/confirm.jsp" %>
<%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>

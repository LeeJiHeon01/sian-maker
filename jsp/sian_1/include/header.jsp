<%-- 시안 1 머리 : 본문 바로가기 · 헤더(로고 · 주 메뉴 + 하위 메뉴 띠 · 로그인 · 검색 · 전체 메뉴 버튼) · 전체 메뉴 시트 (tools/build_sian_1.py 가 만든다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<a class="skip_link" href="#main_con">본문 바로가기</a>
<header class="header_wrap" id="page_top">
	<div class="inner">
		<a class="logo" href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp">
			<img src="${pageContext.request.contextPath}/img/sian_1/logo_mark.svg" alt="" width="36" height="36">
			<span class="logo_txt"><strong>가람시 평생학습관</strong><span lang="en">Garam Lifelong Learning Center</span></span>
		</a>
		<nav class="gnb_nav" aria-label="주 메뉴" data-gnb>
			<ul>
				<li>
					<button type="button" class="gnb_btn" data-gnb-btn data-group="about" aria-expanded="false" aria-controls="sub_menu_1">학습관 소개</button>
					<div class="sub_menu" id="sub_menu_1" hidden>
						<div class="inner">
							<div class="sub_menu_head"><strong>학습관 소개</strong><p>운영 목적과 층별 시설, 찾아오는 길을 안내합니다.</p></div>
							<ul class="sub_menu_list">
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/about/greeting/greeting.jsp" data-menu="greeting">인사말<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/about/history/history.jsp" data-menu="history">연혁<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/about/facility/facility.jsp" data-menu="facility">시설 안내<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/about/location/location.jsp" data-menu="location">오시는 길<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
							</ul>
						</div>
					</div>
				</li>
				<li>
					<button type="button" class="gnb_btn" data-gnb-btn data-group="course" aria-expanded="false" aria-controls="sub_menu_2">강좌 신청</button>
					<div class="sub_menu" id="sub_menu_2" hidden>
						<div class="inner">
							<div class="sub_menu_head"><strong>강좌 신청</strong><p>학기별 정규 강좌와 특강을 찾아 신청합니다.</p></div>
							<ul class="sub_menu_list">
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/course/regular/regularList.jsp" data-menu="regular">정규 강좌<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/course/oneday/onedayList.jsp" data-menu="oneday">원데이 특강<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/course/online/onlineList.jsp" data-menu="online">온라인 강좌<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/course/guide/guide.jsp" data-menu="guide">수강 신청 안내<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
							</ul>
						</div>
					</div>
				</li>
				<li>
					<button type="button" class="gnb_btn" data-gnb-btn data-group="space" aria-expanded="false" aria-controls="sub_menu_3">학습 공간</button>
					<div class="sub_menu" id="sub_menu_3" hidden>
						<div class="inner">
							<div class="sub_menu_head"><strong>학습 공간</strong><p>세미나실 · 공작실 · 조리실습실 대관을 신청합니다.</p></div>
							<ul class="sub_menu_list">
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/space/space/space.jsp" data-menu="space">공간 안내<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/space/rental/rentalForm.jsp" data-menu="rental">대관 신청<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/space/status/rentalStatus.jsp" data-menu="rentalStatus">대관 현황<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
							</ul>
						</div>
					</div>
				</li>
				<li>
					<button type="button" class="gnb_btn" data-gnb-btn data-group="club" aria-expanded="false" aria-controls="sub_menu_4">학습 동아리</button>
					<div class="sub_menu" id="sub_menu_4" hidden>
						<div class="inner">
							<div class="sub_menu_head"><strong>학습 동아리</strong><p>수강생이 꾸리는 동아리를 찾고 등록합니다.</p></div>
							<ul class="sub_menu_list">
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/club/club/clubList.jsp" data-menu="club">동아리 찾기<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/club/register/clubForm.jsp" data-menu="clubForm">동아리 등록<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/club/news/clubNewsList.jsp" data-menu="clubNews">활동 소식<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
							</ul>
						</div>
					</div>
				</li>
				<li>
					<button type="button" class="gnb_btn" data-gnb-btn data-group="community" aria-expanded="false" aria-controls="sub_menu_5">알림 마당</button>
					<div class="sub_menu" id="sub_menu_5" hidden>
						<div class="inner">
							<div class="sub_menu_head"><strong>알림 마당</strong><p>공지와 학습 자료, 자주 묻는 질문을 모았습니다.</p></div>
							<ul class="sub_menu_list">
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/notice/noticeList.jsp" data-menu="notice">공지사항<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/archive/archiveList.jsp" data-menu="archive">학습 자료실<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/faq/faq.jsp" data-menu="faq">자주 묻는 질문<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/qna/qnaList.jsp" data-menu="qna">묻고 답하기<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
							</ul>
						</div>
					</div>
				</li>
				<li>
					<button type="button" class="gnb_btn" data-gnb-btn data-group="mypage" aria-expanded="false" aria-controls="sub_menu_6">마이페이지</button>
					<div class="sub_menu" id="sub_menu_6" hidden>
						<div class="inner">
							<div class="sub_menu_head"><strong>마이페이지</strong><p>수강 · 대관 내역과 회원 정보를 확인합니다.</p></div>
							<ul class="sub_menu_list">
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/mypage/course/myCourse.jsp" data-menu="myCourse">수강 내역<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/mypage/rental/myRental.jsp" data-menu="myRental">대관 내역<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
								<li><a href="${pageContext.request.contextPath}/jsp/sian_1/mypage/info/myInfo.jsp" data-menu="myInfo">회원정보 수정<i class="icon-arrow-right" aria-hidden="true"></i></a></li>
							</ul>
						</div>
					</div>
				</li>
			</ul>
		</nav>
		<div class="util_menu">
			<ul class="top_menu">
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/member/login/login.jsp" data-login-link>로그인</a></li>
				<li><a href="${pageContext.request.contextPath}/jsp/sian_1/member/join/join.jsp" data-join-link>회원가입</a></li>
			</ul>
			<a href="${pageContext.request.contextPath}/jsp/sian_1/help/search/search.jsp" class="search_btn" aria-label="통합검색"><i class="icon-search" aria-hidden="true"></i></a>
			<button type="button" class="all_menu_btn" data-all-menu-btn aria-label="전체메뉴 열기" aria-expanded="false" aria-controls="all_menu"><i class="icon-menu" aria-hidden="true"></i><span>전체메뉴</span></button>
		</div>
	</div>
</header>
<div class="all_menu" id="all_menu" data-layer data-dim-close role="dialog" aria-modal="true" aria-label="전체 메뉴" hidden>
	<div class="all_menu_sheet">
		<div class="all_menu_top">
			<div class="inner">
				<a class="logo" href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp">
					<img src="${pageContext.request.contextPath}/img/sian_1/logo_mark.svg" alt="" width="36" height="36">
					<span class="logo_txt"><strong>가람시 평생학습관</strong></span>
				</a>
				<button type="button" class="all_close_btn" data-all-menu-close><i class="icon-x" aria-hidden="true"></i>닫기</button>
			</div>
		</div>
		<nav class="all_menu_body" aria-label="전체 메뉴 목록">
			<div class="inner">
				<section aria-labelledby="all_tit_1">
					<h2 id="all_tit_1"><span>01</span>학습관 소개</h2>
					<ul class="all_sub">
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/about/greeting/greeting.jsp">인사말</a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/about/history/history.jsp">연혁</a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/about/facility/facility.jsp">시설 안내</a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/about/location/location.jsp">오시는 길</a></li>
					</ul>
				</section>
				<section aria-labelledby="all_tit_2">
					<h2 id="all_tit_2"><span>02</span>강좌 신청</h2>
					<ul class="all_sub">
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/course/regular/regularList.jsp">정규 강좌</a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/course/oneday/onedayList.jsp">원데이 특강</a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/course/online/onlineList.jsp">온라인 강좌</a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/course/guide/guide.jsp">수강 신청 안내</a></li>
					</ul>
				</section>
				<section aria-labelledby="all_tit_3">
					<h2 id="all_tit_3"><span>03</span>학습 공간</h2>
					<ul class="all_sub">
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/space/space/space.jsp">공간 안내</a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/space/rental/rentalForm.jsp">대관 신청</a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/space/status/rentalStatus.jsp">대관 현황</a></li>
					</ul>
				</section>
				<section aria-labelledby="all_tit_4">
					<h2 id="all_tit_4"><span>04</span>학습 동아리</h2>
					<ul class="all_sub">
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/club/club/clubList.jsp">동아리 찾기</a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/club/register/clubForm.jsp">동아리 등록</a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/club/news/clubNewsList.jsp">활동 소식</a></li>
					</ul>
				</section>
				<section aria-labelledby="all_tit_5">
					<h2 id="all_tit_5"><span>05</span>알림 마당</h2>
					<ul class="all_sub">
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/notice/noticeList.jsp">공지사항</a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/archive/archiveList.jsp">학습 자료실</a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/faq/faq.jsp">자주 묻는 질문</a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/qna/qnaList.jsp">묻고 답하기</a></li>
					</ul>
				</section>
				<section aria-labelledby="all_tit_6">
					<h2 id="all_tit_6"><span>06</span>마이페이지</h2>
					<ul class="all_sub">
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/mypage/course/myCourse.jsp">수강 내역</a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/mypage/rental/myRental.jsp">대관 내역</a></li>
						<li><a href="${pageContext.request.contextPath}/jsp/sian_1/mypage/info/myInfo.jsp">회원정보 수정</a></li>
					</ul>
				</section>
			</div>
		</nav>
		<div class="all_menu_foot">
			<div class="inner">
				<a href="${pageContext.request.contextPath}/jsp/sian_1/member/login/login.jsp" data-login-link>로그인</a>
				<a href="${pageContext.request.contextPath}/jsp/sian_1/member/join/join.jsp" data-join-link>회원가입</a>
				<a href="${pageContext.request.contextPath}/jsp/sian_1/help/search/search.jsp">통합검색</a>
				<a href="${pageContext.request.contextPath}/jsp/sian_1/help/sitemap/sitemap.jsp">사이트맵</a>
			</div>
		</div>
	</div>
</div>

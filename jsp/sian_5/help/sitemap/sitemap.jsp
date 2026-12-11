<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 5 서브 · 사이트맵 — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_5/include/head.jsp" %>
  <title>사이트맵 | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_5/sub.css">
</head>
<body data-page="sitemap" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_5/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_5/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/help/search/searchList.jsp">이용 도움</a></li><li><span aria-current="page">사이트맵</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>사이트맵</h1>
          <p class="sub_desc">한결시민지원원 누리집의 모든 메뉴입니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="이용 도움 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_5/help/search/searchList.jsp">통합검색</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/help/sitemap/sitemap.jsp" aria-current="page">사이트맵</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/help/policy/policy.jsp">이용약관 · 정책</a></li></ul></div></nav>

    <div class="inner sub_body">
      <ul class="smap"><li><h2>기관소개</h2><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_5/about/intro/about.jsp">기관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/about/location/location.jsp">오시는 길</a></li></ul></li><li><h2>시설 · 장비 예약</h2><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_5/reserve/facility/facilityList.jsp">시설 예약</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/reserve/equipment/equipmentList.jsp">장비 예약</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/reserve/guide/guide.jsp">이용 안내</a></li></ul></li><li><h2>커뮤니티</h2><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_5/community/notice/noticeList.jsp">공지사항</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/community/press/pressList.jsp">언론보도</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/community/qna/qnaList.jsp">Q&amp;A</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/community/faq/faqList.jsp">FAQ</a></li></ul></li><li><h2>아카이브</h2><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_5/archive/video/videoList.jsp">영상</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/archive/gallery/galleryList.jsp">이미지</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/archive/book/bookList.jsp">자료집</a></li></ul></li><li><h2>회원 · 이용 도움</h2><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_5/member/login/login.jsp">로그인</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/member/join/joinForm.jsp">회원가입</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/member/find/find.jsp">아이디 · 비밀번호 찾기</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/help/search/searchList.jsp">통합검색</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/help/policy/policy.jsp">개인정보처리방침</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/help/policy/policy.jsp?tab=terms">이용약관</a></li></ul></li><li><h2>마이페이지</h2><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_5/mypage/facility/myFacilityList.jsp">시설 예약 내역</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/mypage/equipment/myEquipmentList.jsp">장비 예약 내역</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/mypage/info/myInfoForm.jsp">내 정보 수정</a></li></ul></li></ul>
    </div>
  </main>

  <%@ include file="/jsp/sian_5/include/footer.jsp" %>
</body>
</html>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 2 헤더 — "양옆 꽉 찬 한 줄": 화면 끝에서 끝까지 쓰는 흰 바, 로고 바로 옆에 메뉴를 왼쪽 정렬,
     오른쪽 끝에 상담 전화 + 로그인 · 수강신청 버튼. 스크롤해도 위에 붙어 따라옴(data-hd="sticky").
     하위 메뉴는 항목마다 따로 내려오는 작은 카드. 모바일은 오른쪽에서 밀려 나오는 서랍.
     메뉴를 추가하면 data-page 값을 각 페이지 body[data-page]와 맞춘다.
     서브 화면: jsp/sian_2/<메뉴>/<하위메뉴>/<화면>.jsp (목록 List · 상세 Detail · 작성 Form). 메뉴 순서: 소개 맨 앞, 내 강의실 맨 뒤. --%>
<% String ctx = request.getContextPath(); %>
<a class="skip" href="#main">본문 바로가기</a>
<header class="hd" data-hd="sticky">
  <div class="mbar">
    <div class="mbar_in">
      <a class="logo" href="<%= ctx %>/jsp/sian_2/index.jsp" data-page="home">
        <svg class="logo_mark" viewBox="0 0 36 36" aria-hidden="true">
          <rect class="logo_bg" width="36" height="36" rx="11"/>
          <path class="logo_line" d="M11 24.5L18 12l7 12.5" fill="none" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round"/>
          <circle class="logo_dot" cx="18" cy="12" r="3.4"/>
          <circle class="logo_dot" cx="11" cy="24.5" r="3"/>
          <circle class="logo_sun" cx="25" cy="24.5" r="3"/>
        </svg>
        <span class="logo_text">
          <span class="logo_name">한결 AI 교육센터</span>
          <span class="logo_en">Hangyeol AI Learning Center</span>
        </span>
      </a>

      <nav class="nav" id="site-nav" aria-label="주 메뉴">
        <ul class="gnb">
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-about">센터소개</button>
            <ul class="gnb_sub" id="gnb-about">
              <li><a href="<%= ctx %>/jsp/sian_2/about/intro/about.jsp" data-page="about">센터 소개 · 강사진</a></li>
              <li><a href="<%= ctx %>/jsp/sian_2/about/location/location.jsp" data-page="location">교육장 · 오시는 길</a></li>
            </ul>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-course">교육과정</button>
            <ul class="gnb_sub" id="gnb-course">
              <li><a href="<%= ctx %>/jsp/sian_2/course/course/courseList.jsp" data-page="course">전체 과정<small>모집 중 · 접수 예정 · 지난 과정</small></a></li>
              <li><a href="<%= ctx %>/jsp/sian_2/course/visit/visitForm.jsp" data-page="visit">찾아가는 교육<small>경로당 · 학교 · 기업 단체 신청</small></a></li>
            </ul>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-apply">수강신청</button>
            <ul class="gnb_sub" id="gnb-apply">
              <li><a href="<%= ctx %>/jsp/sian_2/apply/apply/applyForm.jsp" data-page="apply">온라인 신청<small>회원 · 비회원 모두 가능</small></a></li>
              <li><a href="<%= ctx %>/jsp/sian_2/apply/check/applyList.jsp" data-page="check">신청 확인 · 취소</a></li>
              <li><a href="<%= ctx %>/jsp/sian_2/apply/guide/guide.jsp" data-page="guide">수강 자격 · 선정 기준</a></li>
            </ul>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-learn">학습지원</button>
            <ul class="gnb_sub" id="gnb-learn">
              <li><a href="<%= ctx %>/jsp/sian_2/learn/schedule/scheduleList.jsp" data-page="schedule">교육 일정</a></li>
              <li><a href="<%= ctx %>/jsp/sian_2/learn/cert/certList.jsp" data-page="cert">수료증 발급</a></li>
              <li><a href="<%= ctx %>/jsp/sian_2/learn/laptop/laptopForm.jsp" data-page="laptop">노트북 대여</a></li>
            </ul>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-community">커뮤니티</button>
            <ul class="gnb_sub" id="gnb-community">
              <li><a href="<%= ctx %>/jsp/sian_2/community/notice/noticeList.jsp" data-page="notice">공지사항</a></li>
              <li><a href="<%= ctx %>/jsp/sian_2/community/review/reviewList.jsp" data-page="review">수료생 후기</a></li>
              <li><a href="<%= ctx %>/jsp/sian_2/community/faq/faqList.jsp" data-page="faq">자주 묻는 질문</a></li>
              <li><a href="<%= ctx %>/jsp/sian_2/community/qna/qnaList.jsp" data-page="qna">Q&amp;A</a></li>
            </ul>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-mypage">내 강의실</button>
            <ul class="gnb_sub" id="gnb-mypage">
              <li><a href="<%= ctx %>/jsp/sian_2/mypage/course/myCourseList.jsp" data-page="my-course">수강 현황</a></li>
              <li><a href="<%= ctx %>/jsp/sian_2/mypage/info/myInfoForm.jsp" data-page="my-info">내 정보 수정</a></li>
            </ul>
          </li>
        </ul>
        <div class="nav_acnt">
          <a class="btn btn_line" href="<%= ctx %>/jsp/sian_2/member/login/login.jsp">로그인</a>
          <a class="btn btn_pri" href="<%= ctx %>/jsp/sian_2/member/join/joinForm.jsp">회원가입</a>
        </div>
      </nav>

      <div class="mbar_act">
        <p class="hd_call"><span>수강 상담</span><a class="txt_num" href="tel:031-555-0240">031-555-0240</a></p>
        <a class="icon_btn hd_srch" href="<%= ctx %>/jsp/sian_2/help/search/searchList.jsp" aria-label="통합검색"><svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="6.5" fill="none" stroke="currentColor" stroke-width="2"/><path d="M16 16l4.5 4.5" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg></a>
        <a class="btn btn_line hd_btn" href="<%= ctx %>/jsp/sian_2/member/login/login.jsp">로그인</a>
        <a class="btn btn_pri hd_btn" href="<%= ctx %>/jsp/sian_2/apply/apply/applyForm.jsp">수강신청</a>
        <button class="icon_btn hd_menu" type="button" aria-label="전체 메뉴 열기" aria-expanded="false" aria-controls="site-nav">
          <svg class="ic_open" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h16M4 12h16M4 17h10" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
          <svg class="ic_close" viewBox="0 0 24 24" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
        </button>
      </div>
    </div>
  </div>
</header>

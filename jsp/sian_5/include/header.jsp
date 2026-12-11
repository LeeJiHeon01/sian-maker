<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 5 헤더 — "기관형 2단": 위 칸막이 유틸 바(관련기관 · 로그인) + 아래 메인 바.
     스크롤하면 같이 올라감(따라오지 않음, data-hd="static"). 메뉴에 올리면 모든 하위 메뉴가 한 판에 펼쳐지는 메가 메뉴.
     오른쪽 격자 아이콘 = 전체 메뉴(사이트맵) 창 (data-sitemap).
     메뉴를 추가하면 data-page 값을 각 페이지 body[data-page]와 맞춘다.
     서브 화면은 jsp/sian_5/<메뉴>/<하위메뉴>/<화면>.jsp (목록 List · 상세 Detail · 작성 Form). 아직 없는 화면은 href="#" + data-soon 으로 "준비 중" 토스트. --%>
<% String ctx = request.getContextPath(); %>
<a class="skip" href="#main">본문 바로가기</a>
<header class="hd" data-hd="static">
  <div class="util">
    <div class="inner util_in">
      <p class="util_note">한결시 출연기관</p>
      <ul class="util_list">
        <li><a href="#" data-soon><i class="util_seal" aria-hidden="true">한</i>한결시청 <svg viewBox="0 0 10 10" aria-hidden="true"><path d="M3 2h5v5M8 2L2 8" fill="none" stroke="currentColor" stroke-width="1.3"/></svg><span class="blind">(새 창)</span></a></li>
        <li><a href="#" data-soon><i class="util_seal util_seal2" aria-hidden="true">평</i>평생학습관 <svg viewBox="0 0 10 10" aria-hidden="true"><path d="M3 2h5v5M8 2L2 8" fill="none" stroke="currentColor" stroke-width="1.3"/></svg><span class="blind">(새 창)</span></a></li>
        <li><a href="<%= ctx %>/jsp/sian_5/member/login/login.jsp">로그인</a></li>
        <li><a href="<%= ctx %>/jsp/sian_5/member/join/joinForm.jsp">회원가입</a></li>
      </ul>
    </div>
  </div>

  <div class="mbar">
    <div class="inner mbar_in">
      <a class="logo" href="<%= ctx %>/jsp/sian_5/index.jsp" data-page="home">
        <svg class="logo_mark" viewBox="0 0 36 36" aria-hidden="true">
          <rect width="36" height="36" rx="9" fill="#10265a"/>
          <rect x="9" y="9" width="5" height="18" rx="2" fill="#ffffff"/>
          <rect x="22" y="9" width="5" height="18" rx="2" fill="#2251ff"/>
          <rect x="9" y="15.5" width="18" height="5" rx="2" fill="#ffffff"/>
          <circle cx="27.5" cy="8.5" r="3" fill="#3fd0ff"/>
        </svg>
        <span class="logo_text">
          <span class="logo_name">한결시민지원원</span>
          <span class="logo_en">Hangyeol Citizen Support Center</span>
        </span>
      </a>

      <nav class="nav" id="site-nav" aria-label="주 메뉴">
        <p class="nav_head" aria-hidden="true">전체 메뉴</p>
        <ul class="gnb">
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-about">기관소개</button>
            <ul class="gnb_sub" id="gnb-about">
              <li><a href="<%= ctx %>/jsp/sian_5/about/intro/about.jsp" data-page="about">기관 소개</a></li>
              <li><a href="<%= ctx %>/jsp/sian_5/about/location/location.jsp" data-page="location">오시는 길</a></li>
            </ul>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-reserve">시설 · 장비 예약</button>
            <ul class="gnb_sub" id="gnb-reserve">
              <li><a href="<%= ctx %>/jsp/sian_5/reserve/facility/facilityList.jsp" data-page="facility">시설 예약<small>회의실 · 강당 · 스튜디오</small></a></li>
              <li><a href="<%= ctx %>/jsp/sian_5/reserve/equipment/equipmentList.jsp" data-page="equipment">장비 예약<small>카메라 · 음향 · VR · 노트북</small></a></li>
              <li><a href="<%= ctx %>/jsp/sian_5/reserve/guide/guide.jsp" data-page="guide">이용 안내<small>요금 · 이용 시간 · 취소 규정</small></a></li>
            </ul>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-community">커뮤니티</button>
            <ul class="gnb_sub" id="gnb-community">
              <li><a href="<%= ctx %>/jsp/sian_5/community/notice/noticeList.jsp" data-page="notice">공지사항</a></li>
              <li><a href="<%= ctx %>/jsp/sian_5/community/press/pressList.jsp" data-page="press">언론보도</a></li>
              <li><a href="<%= ctx %>/jsp/sian_5/community/qna/qnaList.jsp" data-page="qna">Q&amp;A</a></li>
              <li><a href="<%= ctx %>/jsp/sian_5/community/faq/faqList.jsp" data-page="faq">FAQ</a></li>
            </ul>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-archive">아카이브</button>
            <ul class="gnb_sub" id="gnb-archive">
              <li><a href="<%= ctx %>/jsp/sian_5/archive/video/videoList.jsp" data-page="video">영상</a></li>
              <li><a href="<%= ctx %>/jsp/sian_5/archive/gallery/galleryList.jsp" data-page="gallery">이미지</a></li>
              <li><a href="<%= ctx %>/jsp/sian_5/archive/book/bookList.jsp" data-page="books">자료집</a></li>
            </ul>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-mypage">마이페이지</button>
            <ul class="gnb_sub" id="gnb-mypage">
              <li><a href="<%= ctx %>/jsp/sian_5/mypage/facility/myFacilityList.jsp" data-page="my-facility">시설 예약 내역</a></li>
              <li><a href="<%= ctx %>/jsp/sian_5/mypage/equipment/myEquipmentList.jsp" data-page="my-equipment">장비 예약 내역</a></li>
              <li><a href="<%= ctx %>/jsp/sian_5/mypage/info/myInfoForm.jsp" data-page="my-info">내 정보 수정</a></li>
            </ul>
          </li>
        </ul>
        <div class="nav_acnt">
          <a class="btn btn_line" href="<%= ctx %>/jsp/sian_5/member/login/login.jsp">로그인</a>
          <a class="btn btn_pri" href="<%= ctx %>/jsp/sian_5/member/join/joinForm.jsp">회원가입</a>
        </div>
      </nav>

      <div class="mbar_act">
        <a class="icon_btn mbar_srch" href="<%= ctx %>/jsp/sian_5/help/search/searchList.jsp" aria-label="통합검색">
          <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="6.5" fill="none" stroke="currentColor" stroke-width="2"/><path d="M16 16l4.5 4.5" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
        </a>
        <button class="icon_btn hd_menu" type="button" aria-label="전체 메뉴 열기" aria-expanded="false" aria-controls="site-nav" data-sitemap>
          <svg class="ic_open" viewBox="0 0 24 24" aria-hidden="true"><rect x="4" y="4" width="6.5" height="6.5" rx="1.5" fill="currentColor"/><rect x="13.5" y="4" width="6.5" height="6.5" rx="1.5" fill="currentColor"/><rect x="4" y="13.5" width="6.5" height="6.5" rx="1.5" fill="currentColor"/><rect x="13.5" y="13.5" width="6.5" height="6.5" rx="1.5" fill="#2251ff"/></svg>
          <svg class="ic_close" viewBox="0 0 24 24" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
        </button>
      </div>
    </div>
  </div>
</header>

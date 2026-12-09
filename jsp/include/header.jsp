<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 공통 헤더: 유틸리티 바 + 메인 바(로고 · GNB · 검색 · 전체메뉴).
     메뉴를 추가하면 data-page 값을 각 페이지 body[data-page]와 맞춘다.
     아직 없는 화면은 href="#" + data-soon 으로 "준비 중" 토스트를 띄운다. --%>
<% String ctx = request.getContextPath(); %>
<a class="skip-link" href="#main">본문 바로가기</a>
<header class="site-header">
  <div class="utility-bar">
    <div class="container utility-bar__inner">
      <ul class="utility-bar__list">
        <li><a href="#" data-soon>한결시청 <svg viewBox="0 0 10 10" aria-hidden="true"><path d="M3 2h5v5M8 2L2 8" fill="none" stroke="currentColor" stroke-width="1.3"/></svg><span class="sr-only">(새 창)</span></a></li>
        <li><a href="#" data-soon>로그인</a></li>
        <li><a href="#" data-soon>회원가입</a></li>
      </ul>
    </div>
  </div>

  <div class="main-bar">
    <div class="container main-bar__inner">
      <a class="site-logo" href="<%= ctx %>/jsp/index.jsp" data-page="home">
        <svg class="site-logo__mark" viewBox="0 0 36 36" aria-hidden="true">
          <rect width="36" height="36" rx="9" fill="#10265a"/>
          <rect x="9" y="9" width="5" height="18" rx="2" fill="#ffffff"/>
          <rect x="22" y="9" width="5" height="18" rx="2" fill="#2251ff"/>
          <rect x="9" y="15.5" width="18" height="5" rx="2" fill="#ffffff"/>
          <circle cx="27.5" cy="8.5" r="3" fill="#3fd0ff"/>
        </svg>
        <span class="site-logo__text">
          <span class="site-logo__name">한결시민지원원</span>
          <span class="site-logo__en">Hangyeol Citizen Support Center</span>
        </span>
      </a>

      <nav class="site-nav" id="site-nav" aria-label="주 메뉴">
        <ul class="gnb">
          <li class="gnb__item">
            <button class="gnb__trigger" type="button" aria-expanded="false" aria-controls="gnb-reserve">시설 · 장비 예약</button>
            <ul class="gnb__sub" id="gnb-reserve">
              <li><a href="#" data-soon>시설 예약<small>회의실 · 강당 · 스튜디오</small></a></li>
              <li><a href="#" data-soon>장비 예약<small>카메라 · 음향 · VR · 노트북</small></a></li>
              <li><a href="#" data-soon>이용 안내<small>요금 · 이용 시간 · 취소 규정</small></a></li>
            </ul>
          </li>
          <li class="gnb__item">
            <button class="gnb__trigger" type="button" aria-expanded="false" aria-controls="gnb-community">커뮤니티</button>
            <ul class="gnb__sub" id="gnb-community">
              <li><a href="#" data-soon>공지사항</a></li>
              <li><a href="#" data-soon>언론보도</a></li>
              <li><a href="#" data-soon>Q&amp;A</a></li>
              <li><a href="#" data-soon>FAQ</a></li>
            </ul>
          </li>
          <li class="gnb__item">
            <button class="gnb__trigger" type="button" aria-expanded="false" aria-controls="gnb-archive">아카이브</button>
            <ul class="gnb__sub" id="gnb-archive">
              <li><a href="#" data-soon>영상</a></li>
              <li><a href="#" data-soon>이미지</a></li>
              <li><a href="#" data-soon>자료집</a></li>
            </ul>
          </li>
          <li class="gnb__item">
            <button class="gnb__trigger" type="button" aria-expanded="false" aria-controls="gnb-mypage">마이페이지</button>
            <ul class="gnb__sub" id="gnb-mypage">
              <li><a href="#" data-soon>시설 예약 내역</a></li>
              <li><a href="#" data-soon>장비 예약 내역</a></li>
              <li><a href="#" data-soon>내 정보 수정</a></li>
            </ul>
          </li>
          <li class="gnb__item">
            <button class="gnb__trigger" type="button" aria-expanded="false" aria-controls="gnb-about">기관소개</button>
            <ul class="gnb__sub" id="gnb-about">
              <li><a href="#" data-soon>인사말 · 기관 소개</a></li>
              <li><a href="#" data-soon>오시는 길</a></li>
            </ul>
          </li>
        </ul>
        <div class="site-nav__account">
          <a class="btn btn--line" href="#" data-soon>로그인</a>
          <a class="btn btn--primary" href="#" data-soon>회원가입</a>
        </div>
      </nav>

      <div class="main-bar__actions">
        <button class="icon-btn main-bar__search" type="button" aria-label="통합검색" data-soon>
          <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="6.5" fill="none" stroke="currentColor" stroke-width="2"/><path d="M16 16l4.5 4.5" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
        </button>
        <button class="icon-btn site-header__menu" type="button" aria-label="전체 메뉴 열기" aria-expanded="false" aria-controls="site-nav">
          <svg class="icon-open" viewBox="0 0 24 24" aria-hidden="true"><rect x="4" y="4" width="6.5" height="6.5" rx="1.5" fill="currentColor"/><rect x="13.5" y="4" width="6.5" height="6.5" rx="1.5" fill="currentColor"/><rect x="4" y="13.5" width="6.5" height="6.5" rx="1.5" fill="currentColor"/><rect x="13.5" y="13.5" width="6.5" height="6.5" rx="1.5" fill="#2251ff"/></svg>
          <svg class="icon-close" viewBox="0 0 24 24" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
        </button>
      </div>
    </div>
  </div>
</header>

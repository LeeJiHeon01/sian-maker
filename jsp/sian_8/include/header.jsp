<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 8 헤더 — "가운데 2단": 위 줄 가운데 로고(왼쪽 기관 한 줄 소개, 오른쪽 상담 버튼), 아래 줄 가운데 메뉴.
     따라오되 스크롤하면 위 줄이 접혀 메뉴 줄만 남음(data-hd="shrink"). 하위 메뉴는 메뉴 줄 아래 가운데 정렬 띠로 펼쳐짐.
     모바일은 위에서 내려오는 시트. '입주 상담' 버튼은 ui.js가 상담 창을 연다 --%>
<% String ctx = request.getContextPath(); %>
<a class="skip" href="#main">본문 바로가기</a>
<header class="hd" data-hd="shrink">
  <div class="inner hd_top">
    <p class="hd_tag">새봄시 청년 창업 지원시설</p>
    <a class="logo" href="<%= ctx %>/jsp/sian_8/index.jsp" data-page="home">
      <svg class="logo_mark" viewBox="0 0 38 38" aria-hidden="true">
        <path d="M19 3L4 15v20h30V15z" fill="#1f5c4a"/>
        <path d="M19 31V19" stroke="#fbf6ee" stroke-width="2.4" stroke-linecap="round"/>
        <path d="M19 22c0-5 3-8 8-8 0 5-3 8-8 8zM19 25c0-4-3-6-7-6 0 4 3 6 7 6z" fill="#f5c04a"/>
        <circle cx="29" cy="7" r="3.5" fill="#e0673a"/>
      </svg>
      <span class="logo_name">새봄창업타운</span>
    </a>

    <div class="mbar_act">
      <a class="icon_btn" href="#" data-soon aria-label="로그인"><svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="8.5" r="4" fill="none" stroke="currentColor" stroke-width="1.8"/><path d="M4.5 20.5c1.2-3.6 4-5.5 7.5-5.5s6.3 1.9 7.5 5.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg></a>
      <button class="btn_lf" type="button" data-open-consult>입주 상담 신청</button>
      <button class="icon_btn hd_menu" type="button" aria-label="전체 메뉴 열기" aria-expanded="false" aria-controls="site-nav">
        <svg class="ic_open" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h16M4 12h10M4 17h16" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
        <svg class="ic_close" viewBox="0 0 24 24" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
      </button>
    </div>
  </div>
  <div class="mbar">
      <nav class="nav" id="site-nav" aria-label="주 메뉴">
        <ul class="gnb">
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-space">공간</button>
            <ul class="gnb_sub" id="gnb-space">
              <li><a href="#floors">층별 안내</a></li>
              <li><a href="#" data-soon>공간 예약</a></li>
              <li><a href="#" data-soon>오시는 길</a></li>
            </ul>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-join">입주</button>
            <ul class="gnb_sub" id="gnb-join">
              <li><a href="#plans">입주 요금</a></li>
              <li><a href="#perks">입주 혜택</a></li>
              <li><a href="#faq">자주 묻는 질문</a></li>
            </ul>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-comm">커뮤니티</button>
            <ul class="gnb_sub" id="gnb-comm">
              <li><a href="#events">이번 달 모임</a></li>
              <li><a href="#" data-soon>입주사 소개</a></li>
              <li><a href="#" data-soon>소식</a></li>
            </ul>
          </li>
        </ul>
        <div class="nav_acnt">
          <a class="btn btn_line" href="#" data-soon>로그인</a>
          <a class="btn btn_pri" href="#" data-open-consult>입주 상담</a>
        </div>
      </nav>
  </div>
</header>

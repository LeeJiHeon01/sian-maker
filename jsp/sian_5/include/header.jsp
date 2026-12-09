<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 5 헤더 — "도면 칸": 화면 양끝까지 꽉 찬 바를 세로선으로 나눈 칸(로고 · 메뉴 칸들 · 견적함 · 도면 업로드).
     위에 붙어 따라오고, 맨 아래 주황 선이 읽은 만큼 차오름(data-hd="sticky" data-hd-prog → --prog).
     하위 메뉴는 그 칸 너비 그대로 아래로 붙는 검정 판. 모바일은 헤더 아래 번호 붙은 목록 판. --%>
<% String ctx = request.getContextPath(); %>
<a class="skip" href="#main">본문 바로가기</a>
<header class="hd" data-hd="sticky" data-hd-prog>
  <div class="mbar_in">
    <a class="logo" href="<%= ctx %>/jsp/sian_5/index.jsp" data-page="home" aria-label="PROTOLAB 프로토랩 홈">
      <svg class="logo_mark" viewBox="0 0 30 30" aria-hidden="true">
        <path d="M15 2l11 6.5v13L15 28 4 21.5v-13z" fill="none" stroke="#16181b" stroke-width="2.2" stroke-linejoin="round"/>
        <path d="M4 8.5L15 15l11-6.5M15 15v13" fill="none" stroke="#16181b" stroke-width="2.2" stroke-linejoin="round"/>
        <path d="M15 15l11-6.5v13L15 28z" fill="#ff6a13"/>
      </svg>
      <span class="logo_name">PROTO<span>LAB</span></span>
    </a>

    <nav class="nav" id="site-nav" aria-label="주 메뉴">
      <ul class="gnb">
        <li class="gnb_item">
          <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-q">즉시 견적</button>
          <ul class="gnb_sub" id="gnb-q">
            <li><a href="#quote">견적 계산기</a></li>
            <li><a href="#" data-open-quote>정식 견적 요청</a></li>
          </ul>
        </li>
        <li class="gnb_item">
          <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-p">공정 안내</button>
          <ul class="gnb_sub" id="gnb-p">
            <li><a href="#process">공정 비교</a></li>
            <li><a href="#flow">진행 방식</a></li>
          </ul>
        </li>
        <li class="gnb_item">
          <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-c">제작 사례</button>
          <ul class="gnb_sub" id="gnb-c">
            <li><a href="#cases">사례 갤러리</a></li>
            <li><a href="#" data-soon>고객 후기</a></li>
          </ul>
        </li>
        <li class="gnb_item">
          <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-s">장비 스토어</button>
          <ul class="gnb_sub" id="gnb-s">
            <li><a href="#store">3D 프린터</a></li>
            <li><a href="#" data-soon>소재 · 부품</a></li>
          </ul>
        </li>
      </ul>
      <div class="nav_acnt">
        <a class="btn btn_line" href="#" data-soon>로그인</a>
        <a class="btn btn_pri" href="#" data-open-quote>정식 견적 요청</a>
      </div>
    </nav>

    <div class="mbar_act">
      <button class="cart" type="button" data-open-quote data-cart-link>
        <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h16l-1.5 12h-13z M9 7V5a3 3 0 016 0v2" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round"/></svg>
        <span class="blind">견적함 담은 항목 </span><span class="cart_n" data-cart-count>0</span><span class="blind">개</span>
      </button>
      <a class="btn_sq" href="#upload"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M8 11V2M4.5 5.5L8 2l3.5 3.5M2.5 11v2.5h11V11" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"/></svg>도면 업로드</a>
      <button class="icon_btn hd_menu" type="button" aria-label="전체 메뉴 열기" aria-expanded="false" aria-controls="site-nav">
        <svg class="ic_open" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h16M4 12h16M4 17h16" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>
        <svg class="ic_close" viewBox="0 0 24 24" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>
      </button>
    </div>
  </div>
  <span class="hd_prog" aria-hidden="true"></span>
</header>

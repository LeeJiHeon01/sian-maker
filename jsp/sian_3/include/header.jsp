<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 3 헤더 — "떠 있는 캡슐": 화면 위에서 살짝 띄운 둥근 바. 내리면 숨고 올리면 다시 나타남(data-hd="smart").
     가운데 메뉴는 알약 묶음, 오른쪽 "메뉴" 버튼 = 화면 전체를 덮는 검정 사이트맵(data-sitemap). --%>
<% String ctx = request.getContextPath(); %>
<a class="skip" href="#main">본문 바로가기</a>
<header class="hd" data-hd="smart">
  <div class="inner">
    <div class="mbar_in">
      <a class="logo" href="<%= ctx %>/jsp/sian_3/index.jsp" data-page="home">
        <span class="logo_mark" aria-hidden="true">AX</span>
        <span class="logo_name">한빛AX혁신센터<small>HBAX</small></span>
      </a>
      <nav class="nav" id="site-nav" aria-label="주 메뉴">
        <p class="nav_head" aria-hidden="true">Menu</p>
        <ul class="gnb">
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-d">센터</button>
            <ul class="gnb_sub" id="gnb-d">
              <li><a href="#" data-soon>센터 소개</a></li>
              <li><a href="#" data-soon>오시는 길</a></li>
            </ul>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-a">지원사업</button>
            <ul class="gnb_sub" id="gnb-a">
              <li><a href="#finder">맞춤 사업 찾기</a></li>
              <li><a href="#notice">사업공고</a></li>
              <li><a href="#" data-soon>선정 결과</a></li>
            </ul>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-b">데이터</button>
            <ul class="gnb_sub" id="gnb-b">
              <li><a href="#datasets">데이터셋 카탈로그</a></li>
              <li><a href="#" data-soon>데이터 신청</a></li>
            </ul>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-c">성과</button>
            <ul class="gnb_sub" id="gnb-c">
              <li><a href="#stories">도입 기업 이야기</a></li>
              <li><a href="#" data-soon>참여기업 목록</a></li>
            </ul>
          </li>
        </ul>
        <div class="nav_acnt">
          <a class="btn btn_line" href="#" data-soon>로그인</a>
          <a class="btn btn_pri" href="#finder">사업 찾기</a>
        </div>
      </nav>
      <div class="mbar_act">
        <a class="icon_btn" href="#" data-soon aria-label="로그인"><svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="8" r="4" fill="none" stroke="currentColor" stroke-width="1.8"/><path d="M4 21c0-4.4 3.6-7 8-7s8 2.6 8 7" fill="none" stroke="currentColor" stroke-width="1.8"/></svg></a>
        <a class="btn_pill" href="#finder">맞춤 사업 찾기 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
        <button class="hd_menu" type="button" aria-label="전체 메뉴 열기" aria-expanded="false" aria-controls="site-nav" data-sitemap>
          <span class="hd_mtxt" aria-hidden="true">메뉴</span>
          <svg class="ic_open" viewBox="0 0 24 24" aria-hidden="true"><path d="M5 9h14M5 15h14" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
          <svg class="ic_close" viewBox="0 0 24 24" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
        </button>
      </div>
    </div>
  </div>
</header>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 10 헤더 — "포털형 2단 + 청록 메뉴 띠"
     위 줄(흰색): 로고 · 가운데 큰 통합검색 · 오른쪽 작은 글자 링크. 스크롤하면 위 줄은 지나가고 청록 메뉴 띠만 붙어 따라온다.
     하위 메뉴는 화면 폭 전체 판(왼쪽 메뉴 설명 · 가운데 링크 · 오른쪽 이달의 안내 카드).
     모바일(1024px 이하): 위 줄만 남고, 화면 아래에 고정 탭 바(홈 · 지도 · 지원사업 · 쿠폰 · 전체) → "전체"는 아래에서 올라오는 시트.
     메뉴를 추가하면 data-page 값을 각 페이지 body[data-page]와 맞춘다. --%>
<a class="skip" href="#main">본문 바로가기</a>
<header class="hd" data-hd="sticky">
  <div class="hd_top">
    <div class="inner hd_top_in">
      <a class="logo" href="${pageContext.request.contextPath}/jsp/sian_10/index.jsp">
        <svg class="logo_mark" viewBox="0 0 40 40" aria-hidden="true">
          <rect width="40" height="40" rx="9" fill="#0b6670"/>
          <path d="M0 26h40M15 0v40M29 0v40" stroke="#ffffff" stroke-opacity=".22" stroke-width="2"/>
          <path d="M20 8.5a7.5 7.5 0 00-7.5 7.5c0 5.6 7.5 14 7.5 14s7.5-8.4 7.5-14A7.5 7.5 0 0020 8.5z" fill="#f6b44a"/>
          <circle cx="20" cy="16" r="2.8" fill="#06343a"/>
        </svg>
        <span class="logo_text">
          <span class="logo_name">누리골목</span>
          <span class="logo_sub">누리시 골목상권 플랫폼</span>
        </span>
      </a>
      <form class="hd_srch" role="search" action="#" data-soon-form>
        <label class="blind" for="hd-q">통합검색</label>
        <input class="hd_q" id="hd-q" type="search" placeholder="가게 이름, 골목, 지원사업을 찾아보세요" autocomplete="off">
        <button class="hd_go" type="submit" aria-label="검색">
          <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="6.5" fill="none" stroke="currentColor" stroke-width="2.2"/><path d="M16 16l4.5 4.5" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"/></svg>
        </button>
        <p class="hd_hot"><span>많이 찾는</span><a href="#events">김장 장터</a><a href="#programs">간판 지원</a><a href="#coupons">1+1 쿠폰</a></p>
      </form>
      <ul class="util">
        <li><a href="#" data-soon>재단 소개</a></li>
        <li><a href="#" data-soon>사장님 전용</a></li>
        <li><a href="#" data-soon>로그인</a></li>
        <li><a class="util_join" href="#" data-soon>회원가입</a></li>
      </ul>
      <a class="mo_srch icon_btn" href="#hero-q" aria-label="가게 검색으로 이동">
        <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="6.5" fill="none" stroke="currentColor" stroke-width="2"/><path d="M16 16l4.5 4.5" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
      </a>
    </div>
  </div>

  <div class="mbar">
    <div class="inner mbar_in">
      <nav class="nav" id="site-nav" aria-label="주 메뉴">
        <p class="nav_head" aria-hidden="true">전체 메뉴</p>
        <ul class="gnb">
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-map">상권 지도</button>
            <div class="gnb_sub" id="gnb-map">
              <div class="inner gnb_pane">
                <div class="gnb_intro">
                  <p class="gnb_ttl">상권 지도</p>
                  <p>동네별 가게 지도와 영업 정보. 업종 · 골목으로 걸러 볼 수 있어요.</p>
                </div>
                <ul class="gnb_list">
                  <li><a href="#map">상권 지도</a></li>
                  <li><a href="#map">가게 찾기</a></li>
                  <li><a href="#" data-soon>새로 문 연 가게</a></li>
                  <li><a href="#" data-soon>골목 이야기</a></li>
                </ul>
                <a class="gnb_card" href="#" data-soon><small>이달의 안내</small><b>이번 주 새로 연 가게 7곳</b><span>지도에서 보기 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
              </div>
            </div>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-stat">상권 분석</button>
            <div class="gnb_sub" id="gnb-stat">
              <div class="inner gnb_pane">
                <div class="gnb_intro">
                  <p class="gnb_ttl">상권 분석</p>
                  <p>유동인구 · 업종 구성 · 매출 흐름을 골목 단위로 봅니다. 매월 5일 갱신.</p>
                </div>
                <ul class="gnb_list">
                  <li><a href="#analysis">골목별 상권 분석</a></li>
                  <li><a href="#analysis">시간대 유동인구</a></li>
                  <li><a href="#" data-soon>업종 구성 비교</a></li>
                  <li><a href="#" data-soon>상권 보고서</a></li>
                </ul>
                <a class="gnb_card" href="#" data-soon><small>이달의 안내</small><b>3분기 골목상권 동향 보고서</b><span>내려받기 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
              </div>
            </div>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-prog">지원사업</button>
            <div class="gnb_sub" id="gnb-prog">
              <div class="inner gnb_pane">
                <div class="gnb_intro">
                  <p class="gnb_ttl">지원사업</p>
                  <p>자금 · 시설 · 판로 · 교육 등 사장님이 신청할 수 있는 사업을 한곳에 모았습니다.</p>
                </div>
                <ul class="gnb_list">
                  <li><a href="#programs">접수 중인 사업</a></li>
                  <li><a href="#" data-soon>내게 맞는 사업 찾기</a></li>
                  <li><a href="#" data-soon>신청 내역 확인</a></li>
                  <li><a href="#" data-soon>선정 결과</a></li>
                </ul>
                <a class="gnb_card" href="#" data-soon><small>이달의 안내</small><b>마감 임박 2건</b><span>접수 중 보기 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
              </div>
            </div>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-fest">축제 · 쿠폰</button>
            <div class="gnb_sub" id="gnb-fest">
              <div class="inner gnb_pane">
                <div class="gnb_intro">
                  <p class="gnb_ttl">축제 · 쿠폰</p>
                  <p>골목 축제와 장터 일정, 이번 주 동네 쿠폰을 확인하세요.</p>
                </div>
                <ul class="gnb_list">
                  <li><a href="#events">골목 축제 · 장터</a></li>
                  <li><a href="#coupons">동네 쿠폰</a></li>
                  <li><a href="#" data-soon>받은 쿠폰함</a></li>
                  <li><a href="#" data-soon>행사 지원 신청</a></li>
                </ul>
                <a class="gnb_card" href="#" data-soon><small>이달의 안내</small><b>누리역 겨울 야장 골목</b><span>일정 보기 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
              </div>
            </div>
          </li>
          <li class="gnb_item">
            <button class="gnb_trg" type="button" aria-expanded="false" aria-controls="gnb-info">알림마당</button>
            <div class="gnb_sub" id="gnb-info">
              <div class="inner gnb_pane">
                <div class="gnb_intro">
                  <p class="gnb_ttl">알림마당</p>
                  <p>재단 공지, 자료실, 상담 창구 안내입니다.</p>
                </div>
                <ul class="gnb_list">
                  <li><a href="#board">공지사항</a></li>
                  <li><a href="#board">자료실</a></li>
                  <li><a href="#" data-soon>자주 묻는 질문</a></li>
                  <li><a href="#" data-soon>상담 · 오시는 길</a></li>
                </ul>
                <a class="gnb_card" href="#" data-soon><small>이달의 안내</small><b>상담센터 평일 09–18시</b><span>전화 · 방문 안내 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
              </div>
            </div>
          </li>
        </ul>
        <div class="nav_acnt">
          <a class="btn btn_line" href="#" data-soon>로그인</a>
          <a class="btn btn_pri" href="#" data-soon>회원가입</a>
        </div>
      </nav>
      <p class="mbar_call"><span>소상공인 상담</span><a class="txt_num" href="tel:1588-0000">1588-0000</a></p>
    </div>
  </div>

  <%-- 모바일 아래 탭 바 --%>
  <nav class="tabbar" aria-label="빠른 이동">
    <ul>
      <li><a href="#main" aria-current="page"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 11l8-7 8 7v9h-5v-6H9v6H4z" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round"/></svg>홈</a></li>
      <li><a href="#map"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 3a6 6 0 00-6 6c0 4.5 6 12 6 12s6-7.5 6-12a6 6 0 00-6-6z" fill="none" stroke="currentColor" stroke-width="1.8"/><circle cx="12" cy="9" r="2.2" fill="currentColor"/></svg>지도</a></li>
      <li><a href="#programs"><svg viewBox="0 0 24 24" aria-hidden="true"><rect x="5" y="3.5" width="14" height="17" rx="2" fill="none" stroke="currentColor" stroke-width="1.8"/><path d="M8.5 8.5h7M8.5 12h7M8.5 15.5h4" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>지원사업</a></li>
      <li><a href="#coupons"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M3.5 7.5h17v3a1.5 1.5 0 000 3v3h-17v-3a1.5 1.5 0 000-3z" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round"/><path d="M14 8v8" stroke="currentColor" stroke-width="1.6" stroke-dasharray="1.6 1.8"/></svg>쿠폰</a></li>
      <li>
        <button class="hd_menu" type="button" aria-label="전체 메뉴 열기" aria-expanded="false" aria-controls="site-nav">
          <svg class="ic_open" viewBox="0 0 24 24" aria-hidden="true"><path d="M4.5 7h15M4.5 12h15M4.5 17h15" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>
          <svg class="ic_close" viewBox="0 0 24 24" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>
          <span aria-hidden="true">전체</span>
        </button>
      </li>
    </ul>
  </nav>
</header>

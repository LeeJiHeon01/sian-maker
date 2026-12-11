<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_12/include/head.jsp" %>
  <title>온누리청년정책센터 | 청년공간 · 지원사업 · 프로그램</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_12/home.css">
  <script src="${pageContext.request.contextPath}/js/sian_12/home.js" defer></script>
</head>
<body data-page="home" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_12/include/header.jsp" %>

  <main id="main">
    <h1 class="blind">온누리청년정책센터</h1>

    <%-- 1. 사진 슬라이드 + 자주 찾는 서비스 --%>
    <section class="hero" aria-labelledby="hero-tit">
      <h2 class="blind" id="hero-tit">센터 주요 소식</h2>
      <div class="inner">
        <div class="hsl" data-hero>
          <div class="swiper"><div class="swiper-wrapper" data-hero-list></div></div>
          <div class="hsl_ctrl">
            <p class="hsl_cnt txt_num" aria-hidden="true"><b data-hcur>01</b><span data-htot>03</span></p>
            <p class="hsl_bar" aria-hidden="true"><span></span></p>
            <button class="hsl_btn" type="button" data-hprev aria-label="이전 소식"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
            <button class="hsl_btn" type="button" data-htoggle aria-label="자동 넘김 정지">
              <svg class="ic_pause" viewBox="0 0 18 18" aria-hidden="true"><path d="M6.5 4.5v9M11.5 4.5v9" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
              <svg class="ic_play" viewBox="0 0 18 18" aria-hidden="true"><path d="M6 4v10l8-5z" fill="currentColor"/></svg>
            </button>
            <button class="hsl_btn" type="button" data-hnext aria-label="다음 소식"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
          </div>
        </div>
        <nav class="qk" aria-label="자주 찾는 서비스" data-reveal>
          <p class="qk_tit">자주 찾는 서비스</p>
          <ul class="qk_list" data-quick></ul>
        </nav>
      </div>
    </section>

    <%-- 2. 청년공간 (사진 카드 슬라이드) --%>
    <section class="sec" id="spaces" aria-labelledby="spc-tit">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <p class="sec_eye">청년공간</p>
            <h2 class="sec_tit" id="spc-tit">오늘 비어 있는 공간,<br><em>지금 예약</em>하면 바로 씁니다</h2>
          </div>
          <div class="sec_side">
            <p class="sec_desc">온누리청년허브 1–5층 · 만 19–39세 회원 무료<br>하루 최대 2타임 · 노쇼 3회면 한 달 예약 제한</p>
            <div class="sl_ctrl" data-target="space-rail">
              <button class="arw_btn" type="button" data-prev aria-label="이전 공간"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M14 9H4M8 4.5L3.5 9 8 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
              <p class="sl_cnt" aria-hidden="true"><b data-current>01</b><span data-total>01</span></p>
              <button class="arw_btn" type="button" data-next aria-label="다음 공간"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M4 9h10M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
            </div>
          </div>
        </div>
        <div data-reveal data-reveal-delay="1">
          <div class="slider" id="space-rail" data-list="spaces" aria-label="청년공간 목록" aria-busy="true">
            <div class="swiper"><div class="swiper-wrapper"></div></div>
          </div>
        </div>
      </div>
    </section>

    <%-- 3. 이번 주 프로그램 (요일 탭) --%>
    <section class="sec on_dark" id="week" aria-labelledby="week-tit">
      <div class="inner wk">
        <div class="wk_head" data-reveal>
          <p class="sec_eye">행사 · 프로그램</p>
          <h2 class="sec_tit" id="week-tit">이번 주<br><em>센터에서 열리는 일</em></h2>
          <p class="sec_desc">요일을 누르면 그날 프로그램이 나옵니다. 신청은 선착순, 시작 1시간 전 마감.</p>
          <a class="btn btn_inv" href="#" data-soon>전체 일정 달력 <span class="btn_ar" aria-hidden="true"><svg viewBox="0 0 16 16"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
        </div>
        <div class="wk_main" data-reveal data-reveal-delay="1">
          <div class="days" role="tablist" aria-label="요일 선택" data-days></div>
          <div class="wk_pn" id="week-panel" role="tabpanel" tabindex="0" data-week aria-live="polite"></div>
        </div>
      </div>
    </section>

    <%-- 4. 지원사업 모집 (큰 카드 1 + 목록) --%>
    <section class="sec sec_soft" id="programs" aria-labelledby="prg-tit">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <p class="sec_eye">지원사업 모집</p>
            <h2 class="sec_tit" id="prg-tit">마감이 가까운 <em>지원사업</em></h2>
          </div>
          <a class="link_more" href="#" data-soon>모집 중인 사업 전체 <span class="btn_ar" aria-hidden="true"><svg viewBox="0 0 16 16"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
        </div>
        <div class="prg" data-reveal data-reveal-delay="1">
          <div class="prg_lead" data-prg-lead aria-busy="true"></div>
          <ul class="prg_list" data-prg aria-busy="true"></ul>
        </div>
      </div>
    </section>

    <%-- 5. 정책 소식 + 공지 --%>
    <section class="sec" id="stories" aria-labelledby="sto-tit">
      <div class="inner news">
        <div class="news_main">
          <div class="sec_head" data-reveal>
            <div>
              <p class="sec_eye">정책 소식</p>
              <h2 class="sec_tit" id="sto-tit">카드뉴스 · 현장 소식</h2>
            </div>
          </div>
          <ul class="sto_list" data-stories aria-busy="true" data-reveal data-reveal-delay="1"></ul>
        </div>
        <section class="ntc" id="notice" aria-labelledby="ntc-tit" data-reveal data-reveal-delay="2">
          <div class="ntc_head">
            <h2 class="ntc_tit" id="ntc-tit">공지사항</h2>
            <a class="ntc_more" href="#" data-soon aria-label="공지사항 더보기">
              <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M9 3.5v11M3.5 9h11" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>
            </a>
          </div>
          <ul class="ntc_list" data-notices aria-busy="true"></ul>
        </section>
      </div>
    </section>
  </main>

  <%@ include file="/jsp/sian_12/include/footer.jsp" %>
</body>
</html>

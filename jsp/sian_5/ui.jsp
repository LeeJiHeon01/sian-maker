<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%--
  시안 5 컴포넌트 모음 — 메인에 쓰인 카드 · 슬라이드 · 버튼 · 유틸을 다른 페이지처럼 따로 불러 본 화면.
  home.css 를 쓰지 않는다 → 여기서 제대로 보이면 다른 페이지에서도 그대로 쓸 수 있다.
  그리는 방법: js/common/ui-catalog.js (data-ui="함수명" data-mock="데이터키")
--%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_5/include/head.jsp" %>
  <title>컴포넌트 모음 | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/legacy/ui-catalog.css">
  <script src="${pageContext.request.contextPath}/js/legacy/ui-catalog.js" defer></script>
</head>
<body data-page="ui" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_5/include/header.jsp" %>

  <main id="main" class="uic">
    <div class="inner">
      <header class="uic_head">
        <h1>컴포넌트 모음</h1>
        <p>한결시민지원원 메인에 쓰인 조각입니다. 새 페이지를 만들 때 아래 마크업 · 함수 이름을 그대로 가져다 쓰면 같은 모양으로 나옵니다. 색 · 글꼴은 css/sian_5/tokens.css 에서 옵니다.</p>
        <nav class="uic_toc" aria-label="이 화면 목차">
          <a href="#u-color">색 · 배경</a><a href="#u-type">글자 크기</a><a href="#u-btn">버튼</a><a href="#u-hero">메인 비주얼 슬라이드</a><a href="#u-head">섹션 머리</a><a href="#u-res">예약 카드 슬라이드</a><a href="#u-post">게시판 카드</a><a href="#u-news">언론보도 카드</a><a href="#u-cal">달력</a>
        </nav>
      </header>

      <%@ include file="/jsp/legacy/ui-utilities.jsp" %>

      <section class="uic_sec" id="u-btn" aria-labelledby="u-btn-t">
        <div class="uic_lbl"><h2 id="u-btn-t">버튼</h2><code>css/sian_5/components.css</code></div>
        <div class="uic_row">
          <button class="btn btn_pri" type="button">시설 예약하기</button>
          <button class="btn btn_line" type="button">선 버튼</button>
          <button class="btn btn_sm btn_pri" type="button">작은 버튼</button>
          <button class="rnd_btn" type="button" aria-label="이전"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
        </div>
        <div class="uic_pn uic_pn_dk mt_16"><div class="uic_row"><button class="btn btn_ghost" type="button">어두운 배경용</button><button class="rnd_btn rnd_dark" type="button" aria-label="다음"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button></div></div>
      </section>

      <section class="uic_sec" id="u-hero" aria-labelledby="u-hero-t">
        <div class="uic_lbl"><h2 id="u-hero-t">메인 비주얼 슬라이드</h2><code>UI.initHeroSlider · .hero</code></div>
        <section class="hero" data-ui-init="initHeroSlider" aria-roledescription="carousel" aria-label="주요 안내">
          <div class="swiper hero_sw">
            <div class="swiper-wrapper">
                <div class="swiper-slide hero_sl">
                  <img class="hero_img" src="${pageContext.request.contextPath}/img/main/hero-lounge.jpg" alt="본관 1층 시민 라운지. 큰 창으로 햇빛이 들고 의자와 테이블이 놓여 있다." width="1600" height="1000" fetchpriority="high">
                  <div class="inner hero_cont">
                    <p class="hero_eye">Open to every citizen</p>
                    <h2 class="hero_tit">시민 누구나 쓰는<br>열린 공간과 장비</h2>
                    <p class="hero_desc">회의실부터 촬영 장비까지, 한결시민이라면 온라인으로 바로 예약할 수 있습니다.</p>
                    <div class="hero_cta">
                      <a class="btn btn_pri" href="#" data-soon>시설 예약하기 <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M3.5 9h11M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
                      <a class="btn btn_ghost" href="#" data-soon>이용 안내</a>
                    </div>
                  </div>
                </div>
                <div class="swiper-slide hero_sl">
                  <img class="hero_img" src="${pageContext.request.contextPath}/img/facility/auditorium.jpg" alt="180석 규모의 한결홀. 무대 스크린에 발표 화면이 띄워져 있다." width="1600" height="1000" loading="lazy">
                  <div class="inner hero_cont">
                    <p class="hero_eye">Hall rental</p>
                    <h2 class="hero_tit">180석 한결홀,<br>지역 행사의 무대가 됩니다</h2>
                    <p class="hero_desc">강연 · 공연 · 설명회까지. 음향과 영상 장비를 갖춘 별관 한결홀 대관을 받습니다.</p>
                    <div class="hero_cta">
                      <a class="btn btn_pri" href="#" data-soon>대관 신청 안내 <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M3.5 9h11M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
                      <a class="btn btn_ghost" href="#" data-soon>시설 둘러보기</a>
                    </div>
                  </div>
                </div>
                <div class="swiper-slide hero_sl">
                  <img class="hero_img" src="${pageContext.request.contextPath}/img/facility/coworking.jpg" alt="넓은 책상과 의자가 줄지어 놓인 열린 작업실." width="1600" height="1000" loading="lazy">
                  <div class="inner hero_cont">
                    <p class="hero_eye">Night opening</p>
                    <h2 class="hero_tit">열린 작업실<br>평일 밤 9시까지 엽니다</h2>
                    <p class="hero_desc">12월까지 야간 개방을 시범 운영합니다. 회원이라면 누구나 무료로 이용할 수 있어요.</p>
                    <div class="hero_cta">
                      <a class="btn btn_pri" href="#" data-soon>자세히 보기 <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M3.5 9h11M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
                      <a class="btn btn_ghost" href="#" data-soon>좌석 현황</a>
                    </div>
                  </div>
                </div>
            </div>
          </div>
          <div class="inner hero_ctrl">
            <p class="hero_cnt txt_num" aria-hidden="true"><b data-current>01</b> / <span data-total>03</span></p>
            <div class="hero_bar" aria-hidden="true"><span></span></div>
            <button class="rnd_btn rnd_dark" type="button" data-hero="prev" aria-label="이전 안내"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
            <button class="rnd_btn rnd_dark" type="button" data-hero="toggle" aria-label="자동 넘김 정지">
              <svg class="ic_pause" viewBox="0 0 18 18" aria-hidden="true"><path d="M6.5 4.5v9M11.5 4.5v9" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>
              <svg class="ic_play" viewBox="0 0 18 18" aria-hidden="true"><path d="M6.5 4.5l7 4.5-7 4.5z" fill="currentColor"/></svg>
            </button>
            <button class="rnd_btn rnd_dark" type="button" data-hero="next" aria-label="다음 안내"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
          </div>
        </section>
        <code class="uic_code">UI.initHeroSlider(document.querySelector('.hero'));  // 자동 넘김 · 진행 막대 · 정지 버튼 · 포커스 들어오면 멈춤</code>
      </section>

      <section class="uic_sec" id="u-head" aria-labelledby="u-head-t">
        <div class="uic_lbl"><h2 id="u-head-t">섹션 머리</h2><code>.sec_head</code></div>
        <div class="sec_head"><div><p class="sec_eye">Facility &amp; Equipment</p><h2 class="sec_tit">시설 · 장비 <em>예약</em></h2><p class="sec_desc">한 줄 설명. 없으면 빼도 됩니다.</p></div></div>
      </section>

      <section class="uic_sec" id="u-res" aria-labelledby="u-res-t">
        <div class="uic_lbl"><h2 id="u-res-t">예약 카드 슬라이드</h2><code>UI.facilityCard · UI.equipmentCard · UI.LISTS</code></div>
        <div class="uic_row jc_btw mb_16"><p class="fs_title">시설</p><div class="sl_ctrl" data-target="u-fac"><p class="sl_cnt" aria-hidden="true"><b data-current>01</b><span>/</span><span data-total>01</span></p><button class="rnd_btn" type="button" data-prev aria-label="이전"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button><button class="rnd_btn" type="button" data-next aria-label="다음"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button></div></div>
        <div class="slider" id="u-fac" data-list="facilities" aria-label="시설 목록" aria-busy="true"><div class="swiper"><div class="swiper-wrapper"></div></div><div class="sl_prog" aria-hidden="true"><span></span></div></div>
        <div class="uic_row jc_btw mt_32 mb_16"><p class="fs_title">장비</p><div class="sl_ctrl" data-target="u-eq"><p class="sl_cnt" aria-hidden="true"><b data-current>01</b><span>/</span><span data-total>01</span></p><button class="rnd_btn" type="button" data-prev aria-label="이전"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button><button class="rnd_btn" type="button" data-next aria-label="다음"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button></div></div>
        <div class="slider" id="u-eq" data-list="equipment" aria-label="장비 목록" aria-busy="true"><div class="swiper"><div class="swiper-wrapper"></div></div><div class="sl_prog" aria-hidden="true"><span></span></div></div>
        <code class="uic_code">&lt;div class="slider" id="아이디" data-list="facilities"&gt; → Kit.initSliders(UI.LISTS)   // facilities · equipment · news</code>
      </section>

      <section class="uic_sec" id="u-post" aria-labelledby="u-post-t">
        <div class="uic_lbl"><h2 id="u-post-t">게시판 카드</h2><code>UI.postCard · .post_box</code></div>
        <ul class="post_box" data-ui="postCard" data-mock="notices" data-limit="4"></ul>
      </section>

      <section class="uic_sec" id="u-news" aria-labelledby="u-news-t">
        <div class="uic_lbl"><h2 id="u-news-t">언론보도 카드</h2><code>UI.newsCard · LISTS.news</code></div>
        <div class="uic_row jc_end mb_16"><div class="sl_ctrl" data-target="u-news"><p class="sl_cnt" aria-hidden="true"><b data-current>01</b><span>/</span><span data-total>01</span></p><button class="rnd_btn" type="button" data-prev aria-label="이전"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button><button class="rnd_btn" type="button" data-next aria-label="다음"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button></div></div>
        <div class="slider" id="u-news" data-list="news" aria-label="언론보도" aria-busy="true"><div class="swiper"><div class="swiper-wrapper"></div></div><div class="sl_prog" aria-hidden="true"><span></span></div></div>
      </section>

      <section class="uic_sec" id="u-cal" aria-labelledby="u-cal-t">
        <div class="uic_lbl"><h2 id="u-cal-t">달력</h2><code>UI.initCalendar · .cal</code></div>
        <div class="uic_pn uic_pn_sf">
          <div class="cal" data-ui-init="initCalendar" aria-label="일정 달력">
            <div class="cal_head">
              <h2 class="cal_tit">교육 · 행사 일정</h2>
              <div class="cal_nav">
                <button class="rnd_btn" type="button" data-cal="prev" aria-label="이전 달"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
                <p class="cal_mon txt_num" aria-live="polite" data-cal-month>2026년 11월</p>
                <button class="rnd_btn" type="button" data-cal="next" aria-label="다음 달"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
                <button class="btn btn_sm btn_pri" type="button" data-cal="today">오늘</button>
              </div>
            </div>
            <table class="cal_tbl">
              <caption class="blind" data-cal-caption>2026년 11월 교육 · 행사 일정</caption>
              <thead>
                <tr><th scope="col" class="is_sun">일</th><th scope="col">월</th><th scope="col">화</th><th scope="col">수</th><th scope="col">목</th><th scope="col">금</th><th scope="col" class="is_sat">토</th></tr>
              </thead>
              <tbody data-cal-body></tbody>
            </table>
            <ul class="cal_lgd" aria-label="일정 구분">
              <li><span class="dot dot_edu"></span>교육</li>
              <li><span class="dot dot_event"></span>행사</li>
              <li><span class="dot dot_ntc"></span>접수 · 안내</li>
            </ul>
            <div class="cal_list">
              <h3 class="cal_ltit">이달의 주요 일정</h3>
              <ul data-cal-list></ul>
            </div>
          </div>
        </div>
        <code class="uic_code">UI.initCalendar(document.querySelector('.cal'));  // 일정 데이터: MOCK.evs</code>
      </section>

    </div>
  </main>

  <%@ include file="/jsp/sian_5/include/footer.jsp" %>
</body>
</html>

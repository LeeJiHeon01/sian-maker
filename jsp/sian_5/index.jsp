<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_5/include/head.jsp" %>
  <title>한결시민지원원 | 시설 · 장비 예약</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_5/home.css">
  <script src="${pageContext.request.contextPath}/js/sian_5/home.js" defer></script>
</head>
<body data-page="home" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_5/include/header.jsp" %>

  <main id="main">
    <h1 class="blind">한결시민지원원 시설 · 장비 예약 누리집</h1>

    <%-- 1. 메인 비주얼: 전체 폭 슬라이드 (페이드, 자동 넘김 + 정지 버튼) --%>
    <section class="hero" aria-roledescription="carousel" aria-label="주요 안내">
      <div class="swiper hero_sw">
        <div class="swiper-wrapper">
            <div class="swiper-slide hero_sl">
              <img class="hero_img" src="${pageContext.request.contextPath}/img/main/hero-lounge.jpg" alt="본관 1층 시민 라운지. 큰 창으로 햇빛이 들고 의자와 테이블이 놓여 있다." width="1600" height="1000" fetchpriority="high">
              <div class="inner hero_cont">
                <p class="hero_eye">Open to every citizen</p>
                <h2 class="hero_tit">시민 누구나 쓰는<br>열린 공간과 장비</h2>
                <p class="hero_desc">회의실부터 촬영 장비까지, 한결시민이라면 온라인으로 바로 예약할 수 있습니다.</p>
                <div class="hero_cta">
                  <a class="btn btn_pri" href="${pageContext.request.contextPath}/jsp/sian_5/reserve/facility/facilityList.jsp">시설 예약하기 <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M3.5 9h11M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
                  <a class="btn btn_ghost" href="${pageContext.request.contextPath}/jsp/sian_5/reserve/guide/guide.jsp">이용 안내</a>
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
                  <a class="btn btn_pri" href="${pageContext.request.contextPath}/jsp/sian_5/reserve/guide/guide.jsp">대관 신청 안내 <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M3.5 9h11M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
                  <a class="btn btn_ghost" href="${pageContext.request.contextPath}/jsp/sian_5/reserve/facility/facilityList.jsp">시설 둘러보기</a>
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
                  <a class="btn btn_pri" href="${pageContext.request.contextPath}/jsp/sian_5/reserve/facility/facilityDetail.jsp?id=5">자세히 보기 <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M3.5 9h11M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
                  <a class="btn btn_ghost" href="${pageContext.request.contextPath}/jsp/sian_5/reserve/facility/facilityDetail.jsp?id=5">좌석 현황</a>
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

    <%-- 2. 바로가기: 히어로 아래에 겹쳐 올라오는 패널 --%>
    <nav class="qk" aria-label="바로가기">
      <div class="inner">
        <ul class="qk_list">
            <li data-reveal data-reveal-delay="0"><a class="qk_link" href="${pageContext.request.contextPath}/jsp/sian_5/reserve/facility/facilityList.jsp">
              <span class="qk_ic"><svg viewBox="0 0 48 48" aria-hidden="true"><rect x="8" y="12" width="32" height="26" rx="4" fill="#eaf0ff"/><path d="M8 20h32M16 8v8M32 8v8" stroke="#2251ff" stroke-width="2.4" stroke-linecap="round"/><rect x="8" y="12" width="32" height="26" rx="4" fill="none" stroke="#10265a" stroke-width="2.4"/><path d="M17 29l4 4 9-9" fill="none" stroke="#2251ff" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round"/></svg></span>
              <span class="qk_lbl">시설 예약</span><span class="qk_sub">회의실 · 강당</span>
            </a></li>
            <li data-reveal data-reveal-delay="1"><a class="qk_link" href="${pageContext.request.contextPath}/jsp/sian_5/reserve/equipment/equipmentList.jsp">
              <span class="qk_ic"><svg viewBox="0 0 48 48" aria-hidden="true"><rect x="6" y="15" width="36" height="24" rx="5" fill="#eaf0ff"/><path d="M17 15l3-5h8l3 5" fill="none" stroke="#10265a" stroke-width="2.4" stroke-linejoin="round"/><rect x="6" y="15" width="36" height="24" rx="5" fill="none" stroke="#10265a" stroke-width="2.4"/><circle cx="24" cy="27" r="7" fill="none" stroke="#2251ff" stroke-width="2.6"/><circle cx="35" cy="21" r="1.6" fill="#2251ff"/></svg></span>
              <span class="qk_lbl">장비 예약</span><span class="qk_sub">카메라 · 음향</span>
            </a></li>
            <li data-reveal data-reveal-delay="2"><a class="qk_link" href="${pageContext.request.contextPath}/jsp/sian_5/mypage/facility/myFacilityList.jsp">
              <span class="qk_ic"><svg viewBox="0 0 48 48" aria-hidden="true"><rect x="10" y="6" width="28" height="36" rx="4" fill="#eaf0ff"/><rect x="10" y="6" width="28" height="36" rx="4" fill="none" stroke="#10265a" stroke-width="2.4"/><path d="M17 16h14M17 23h14M17 30h8" stroke="#10265a" stroke-width="2.4" stroke-linecap="round"/><circle cx="34" cy="34" r="7" fill="#fff" stroke="#2251ff" stroke-width="2.6"/><path d="M39 39l4 4" stroke="#2251ff" stroke-width="2.6" stroke-linecap="round"/></svg></span>
              <span class="qk_lbl">예약 확인</span><span class="qk_sub">내 예약 내역</span>
            </a></li>
            <li data-reveal data-reveal-delay="3"><a class="qk_link" href="${pageContext.request.contextPath}/jsp/sian_5/reserve/guide/guide.jsp">
              <span class="qk_ic"><svg viewBox="0 0 48 48" aria-hidden="true"><circle cx="24" cy="24" r="17" fill="#eaf0ff"/><circle cx="24" cy="24" r="17" fill="none" stroke="#10265a" stroke-width="2.4"/><path d="M24 22v11" stroke="#2251ff" stroke-width="3" stroke-linecap="round"/><circle cx="24" cy="15.5" r="2" fill="#2251ff"/></svg></span>
              <span class="qk_lbl">이용 안내</span><span class="qk_sub">요금 · 시간</span>
            </a></li>
            <li data-reveal data-reveal-delay="4"><a class="qk_link" href="${pageContext.request.contextPath}/jsp/sian_5/community/faq/faqList.jsp">
              <span class="qk_ic"><svg viewBox="0 0 48 48" aria-hidden="true"><path d="M8 12a4 4 0 014-4h24a4 4 0 014 4v16a4 4 0 01-4 4H22l-8 7v-7h-2a4 4 0 01-4-4z" fill="#eaf0ff" stroke="#10265a" stroke-width="2.4" stroke-linejoin="round"/><path d="M20 16.5a4 4 0 117 2.7c-1.4 1-3 1.8-3 3.8" fill="none" stroke="#2251ff" stroke-width="2.6" stroke-linecap="round"/><circle cx="24" cy="27" r="1.7" fill="#2251ff"/></svg></span>
              <span class="qk_lbl">자주 묻는 질문</span><span class="qk_sub">FAQ</span>
            </a></li>
            <li data-reveal data-reveal-delay="4"><a class="qk_link" href="${pageContext.request.contextPath}/jsp/sian_5/about/location/location.jsp">
              <span class="qk_ic"><svg viewBox="0 0 48 48" aria-hidden="true"><path d="M24 42s13-12 13-23a13 13 0 00-26 0c0 11 13 23 13 23z" fill="#eaf0ff" stroke="#10265a" stroke-width="2.4" stroke-linejoin="round"/><circle cx="24" cy="19" r="5" fill="none" stroke="#2251ff" stroke-width="2.6"/></svg></span>
              <span class="qk_lbl">오시는 길</span><span class="qk_sub">본관 · 별관</span>
            </a></li>
        </ul>
      </div>
    </nav>

    <%-- 3. 시설 · 장비 예약 (네이비 띠) --%>
    <section class="sec rsv on_dark" aria-labelledby="reserve-title">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <p class="sec_eye">Facility &amp; Equipment</p>
            <h2 class="sec_tit" id="reserve-title">시설 · 장비 <em>예약</em></h2>
            <p class="sec_desc">지금 예약 가능한 공간과 장비를 확인하고 바로 신청하세요.</p>
          </div>
          <div class="sec_side">
            <div class="pill_tab" role="tablist" aria-label="예약 종류">
              <button class="pill_btn" type="button" role="tab" id="tab-facility" aria-controls="panel-facility" aria-selected="true">시설</button>
              <button class="pill_btn" type="button" role="tab" id="tab-equipment" aria-controls="panel-equipment" aria-selected="false" tabindex="-1">장비</button>
            </div>
            <div class="sl_ctrl" data-target="facility-rail">
              <p class="sl_cnt" aria-hidden="true"><b data-current>01</b><span>/</span><span data-total>01</span></p>
              <button class="rnd_btn rnd_dark" type="button" data-prev aria-label="이전 항목"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
              <button class="rnd_btn rnd_dark" type="button" data-next aria-label="다음 항목"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
            </div>
          </div>
        </div>
        <div role="tabpanel" id="panel-facility" aria-labelledby="tab-facility" data-reveal data-reveal-delay="1">
          <div class="slider" id="facility-rail" data-list="facilities" aria-label="시설 목록" aria-busy="true">
            <div class="swiper"><div class="swiper-wrapper"></div></div>
            <div class="sl_prog" aria-hidden="true"><span></span></div>
          </div>
        </div>
        <div role="tabpanel" id="panel-equipment" aria-labelledby="tab-equipment" hidden>
          <div class="slider" id="equipment-rail" data-list="equipment" aria-label="장비 목록" aria-busy="true">
            <div class="swiper"><div class="swiper-wrapper"></div></div>
            <div class="sl_prog" aria-hidden="true"><span></span></div>
          </div>
        </div>
        <div class="rsv_foot" data-reveal data-reveal-delay="2">
          <a class="link_more" href="${pageContext.request.contextPath}/jsp/sian_5/reserve/facility/facilityList.jsp">전체 시설 · 장비 보기 <span><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M3.5 9h11M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
        </div>
      </div>
    </section>

    <%-- 4. 커뮤니티 + 교육 · 행사 일정 --%>
    <section class="sec brd" aria-labelledby="board-title">
      <div class="inner brd_grid">
        <div class="brd_news" data-reveal>
          <p class="sec_eye">Community</p>
          <h2 class="sec_tit" id="board-title">한결 <em>커뮤니티</em></h2>
          <div class="brd_tabs">
            <div class="tabs" role="tablist" aria-label="게시판">
              <button class="tabs_btn" type="button" role="tab" id="tab-notices" aria-controls="panel-notices" aria-selected="true">공지사항</button>
              <button class="tabs_btn" type="button" role="tab" id="tab-resources" aria-controls="panel-resources" aria-selected="false" tabindex="-1">자료실</button>
            </div>
            <a class="link_more" href="${pageContext.request.contextPath}/jsp/sian_5/community/notice/noticeList.jsp" data-more>더보기 <span><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M3.5 9h11M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
          </div>
          <div role="tabpanel" id="panel-notices" aria-labelledby="tab-notices">
            <ul class="post_box" data-board="notices" aria-busy="true"></ul>
          </div>
          <div role="tabpanel" id="panel-resources" aria-labelledby="tab-resources" hidden>
            <ul class="post_box" data-board="resources" aria-busy="true"></ul>
          </div>
        </div>

        <div class="cal" data-reveal data-reveal-delay="1" aria-labelledby="cal-title">
          <div class="cal_head">
            <h2 class="cal_tit" id="cal-title">교육 · 행사 일정</h2>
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
    </section>

    <%-- 5. 언론보도 --%>
    <section class="sec sec_soft" aria-labelledby="news-title">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <p class="sec_eye">Press</p>
            <h2 class="sec_tit" id="news-title">언론에 비친 <em>한결</em></h2>
          </div>
          <div class="sec_side">
            <a class="link_more" href="${pageContext.request.contextPath}/jsp/sian_5/community/press/pressList.jsp">언론보도 더보기 <span><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M3.5 9h11M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
            <div class="sl_ctrl" data-target="news-rail">
              <p class="sl_cnt" aria-hidden="true"><b data-current>01</b><span>/</span><span data-total>01</span></p>
              <button class="rnd_btn" type="button" data-prev aria-label="이전 소식"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
              <button class="rnd_btn" type="button" data-next aria-label="다음 소식"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
            </div>
          </div>
        </div>
        <div data-reveal data-reveal-delay="1">
          <div class="slider" id="news-rail" data-list="news" aria-label="언론보도 목록" aria-busy="true">
            <div class="swiper"><div class="swiper-wrapper"></div></div>
            <div class="sl_prog" aria-hidden="true"><span></span></div>
          </div>
        </div>
      </div>
    </section>
  </main>

  <%@ include file="/jsp/sian_5/include/footer.jsp" %>

</body>
</html>

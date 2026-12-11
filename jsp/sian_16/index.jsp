<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_16/include/head.jsp" %>
  <title>한빛시 생활문화재단 | 센터 3곳의 공연 · 강좌 · 공간 대관</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_16/home.css">
  <script src="${pageContext.request.contextPath}/js/sian_16/home.js" defer></script>
</head>
<body data-page="home" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_16/include/header.jsp" %>

  <main id="main">
    <%-- 1. 비주얼: 동네 지도가 주인공 — 왼쪽 제목 + 고른 센터 카드, 오른쪽 지도 위 센터 핀 3개 --%>
    <section class="hero" id="map" aria-labelledby="hero-tit">
      <div class="inner hero_in">
        <div class="hero_txt">
          <p class="hero_eye" data-reveal>한빛시 생활문화재단</p>
          <h1 class="hero_tit" id="hero-tit" data-reveal>동네 생활문화센터 3곳의<br>공연 · 강좌 · 공간 대관</h1>
          <p class="hero_desc" data-reveal data-reveal-delay="1">중구 한빛 · 서구 은하강 · 북구 솔뫼, 집에서 가까운 센터를 고르세요.</p>
          <div class="ctr_card" data-ctr-card aria-live="polite" data-reveal data-reveal-delay="2"></div>
        </div>
        <div class="map" data-reveal data-reveal-delay="1">
          <svg class="map_svg" viewBox="0 0 800 560" aria-hidden="true" focusable="false">
            <rect class="map_land" width="800" height="560" rx="40"/>
            <path class="map_park" d="M520 40c60 10 120 40 150 90s-10 80-70 70-120-40-130-90 10-75 50-70z"/>
            <path class="map_park" d="M60 400c40-30 110-20 130 20s-20 80-70 80-90-70-60-100z"/>
            <path class="map_water" d="M-10 330C120 300 190 380 300 360S470 250 560 280 700 400 810 380V430C700 450 640 340 560 335S420 420 300 415 120 350-10 385Z"/>
            <path class="map_road" d="M0 190H800M0 470C200 460 320 500 480 470S700 440 800 450M150 0C170 180 140 380 200 560M420 0C400 150 440 300 400 560M640 0C620 200 690 330 660 560"/>
            <path class="map_road is_sub" d="M0 110C120 120 260 90 420 110S640 140 800 120M240 190C260 250 300 290 420 300M520 190C540 240 600 260 660 250M300 470C320 420 350 400 400 400"/>
            <text class="map_txt" x="88" y="150">서구</text>
            <text class="map_txt" x="452" y="160">중구</text>
            <text class="map_txt" x="690" y="520">북구</text>
            <text class="map_txt is_water" x="330" y="398">은하강</text>
          </svg>
          <button class="pin pin_eh" type="button" data-pin="eh" aria-pressed="false"><span class="pin_dot" aria-hidden="true"><i class="bx bxs-music"></i></span><span class="pin_lbl">은하강 생활문화센터</span></button>
          <button class="pin pin_hb" type="button" data-pin="hb" aria-pressed="false"><span class="pin_dot" aria-hidden="true"><i class="bx bxs-palette"></i></span><span class="pin_lbl">한빛 생활문화센터</span></button>
          <button class="pin pin_sm" type="button" data-pin="sm" aria-pressed="false"><span class="pin_dot" aria-hidden="true"><i class="bx bxs-book-open"></i></span><span class="pin_lbl">솔뫼 생활문화센터</span></button>
          <p class="map_note">위치를 쉽게 보여 주는 약도입니다. 정확한 길은 오시는 길에서 확인하세요.</p>
        </div>
      </div>
    </section>

    <%-- 2. 바로가기: 흰 둥근 판이 지도 아래에 걸침, 첫 칸만 보라로 채움 --%>
    <nav class="qk" aria-label="바로가기">
      <div class="inner">
        <ul class="qk_list">
          <li><a class="qk_a is_main" href="#rsv"><i class="bx bx-door-open" aria-hidden="true"></i><span>공간 대관 신청</span></a></li>
          <li><a class="qk_a" href="#shows"><i class="bx bx-purchase-tag-alt" aria-hidden="true"></i><span>공연 예매</span></a></li>
          <li><a class="qk_a" href="#course"><i class="bx bx-palette" aria-hidden="true"></i><span>강좌 신청</span></a></li>
          <li><a class="qk_a" href="#week"><i class="bx bx-calendar" aria-hidden="true"></i><span>행사 달력</span></a></li>
          <li><a class="qk_a" href="#" data-soon><i class="bx bx-map-alt" aria-hidden="true"></i><span>오시는 길</span></a></li>
          <li><a class="qk_a" href="#" data-soon><i class="bx bx-folder-open" aria-hidden="true"></i><span>자료실</span></a></li>
        </ul>
      </div>
    </nav>

    <%-- 3. 주간 일정: 주 고르기 + 요일 7칸이 선으로 이어진 타임라인 --%>
    <section class="sec wk_sec" id="week" aria-labelledby="wk-tit">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <h2 class="sec_tit" id="wk-tit"><em>주간</em> 행사 일정</h2>
            <p class="sec_desc" data-center-note>공연 · 전시 · 강좌 · 행사를 요일별로 봅니다. 위 "센터" 줄에서 고르면 그 센터 일정만 나옵니다.</p>
          </div>
          <div class="wk_pick" role="group" aria-label="주 고르기" data-wk-pick></div>
        </div>
        <ol class="wk" data-wk aria-live="polite" data-reveal data-reveal-delay="1"></ol>
      </div>
    </section>

    <%-- 4. 공연 예매 현황 (짙은 보라 띠 위 흰 표) --%>
    <section class="sec on_dark shw_sec" id="shows" aria-labelledby="shw-tit">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <p class="sec_eye">공연 · 다목적홀</p>
            <h2 class="sec_tit" id="shw-tit">12월 <em>공연 예매 현황</em></h2>
          </div>
          <p class="sec_desc">남은 좌석과 예매 마감일을 확인하고 바로 예매합니다. 1인 4매까지.</p>
        </div>
        <div class="tbl_box" data-reveal data-reveal-delay="1">
          <div class="tbl_scr" tabindex="0" role="region" aria-label="공연 예매 현황 표 (옆으로 밀어 보기)">
            <table class="shw_tbl">
              <caption class="blind">12월 공연별 날짜, 센터, 남은 좌석, 예매 마감일</caption>
              <colgroup><col><col class="w_15"><col class="w_15"><col class="w_20"><col class="w_15"><col class="w_10"></colgroup>
              <thead>
                <tr><th scope="col">공연</th><th scope="col">날짜</th><th scope="col">센터 · 장소</th><th scope="col">남은 좌석</th><th scope="col">예매 상태</th><th scope="col"><span class="blind">예매</span></th></tr>
              </thead>
              <tbody data-shows aria-live="polite" aria-busy="true"></tbody>
            </table>
          </div>
        </div>
      </div>
    </section>

    <%-- 5. 층 도면에서 공간 고르기 (2 : 1 비대칭) --%>
    <section class="sec rsv_sec" id="rsv" aria-labelledby="rsv-tit">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <p class="sec_eye">공간대관</p>
            <h2 class="sec_tit" id="rsv-tit">층 도면에서 <em>공간 고르기</em></h2>
            <p class="sec_desc">방을 누르면 크기 · 요금 · 오늘 빈 시간이 나옵니다. 회색 빗금은 오늘 예약이 찬 공간입니다.</p>
          </div>
        </div>
        <div class="flr" data-floor data-reveal data-reveal-delay="1"></div>
      </div>
    </section>

    <%-- 6. 문화강좌: 분야 탭 + 사진 · 목록 넓은 판 --%>
    <section class="sec crs_sec" id="course" aria-labelledby="crs-tit">
      <div class="inner">
        <div class="sec_head is_center" data-reveal>
          <p class="sec_eye">2027년 1분기 · 12월 1일 접수 시작</p>
          <h2 class="sec_tit" id="crs-tit">문화강좌 <em>수강생 모집</em></h2>
        </div>
        <div class="crs" data-course data-reveal data-reveal-delay="1"></div>
      </div>
    </section>

    <%-- 7. 소식: 왼쪽 공지 목록 + 오른쪽 매거진 카드 슬라이드 (메인 슬라이드는 여기 하나) --%>
    <section class="sec sec_soft nws_sec" id="news" aria-labelledby="nws-tit">
      <div class="inner nws">
        <div class="ntc" data-reveal>
          <div class="ntc_head">
            <h2 class="sec_tit" id="nws-tit">공지사항</h2>
            <a class="link_more" href="#" data-soon>전체 보기<i class="bx bx-chevron-right" aria-hidden="true"></i></a>
          </div>
          <ul class="ntc_list" data-ntc aria-busy="true"></ul>
        </div>
        <div class="mgz" data-reveal data-reveal-delay="1">
          <div class="mgz_head">
            <h2 class="mgz_tit">문화 매거진</h2>
            <div class="sl_ctrl" data-target="mag-rail">
              <button class="sl_btn" type="button" data-prev aria-label="이전 기사"><i class="bx bx-chevron-left" aria-hidden="true"></i></button>
              <p class="sl_cnt txt_num" aria-hidden="true"><b data-current>01</b><span data-total>01</span></p>
              <button class="sl_btn" type="button" data-next aria-label="다음 기사"><i class="bx bx-chevron-right" aria-hidden="true"></i></button>
            </div>
          </div>
          <div class="slider" id="mag-rail" data-list="magazine" aria-label="문화 매거진 기사 목록" aria-busy="true">
            <div class="swiper"><div class="swiper-wrapper"></div></div>
          </div>
        </div>
      </div>
    </section>

    <%-- 8. 시민 후기: 가로로 흐르는 글 띠 (정지 버튼) --%>
    <section class="rvw_sec" id="review" aria-labelledby="rvw-tit">
      <div class="inner rvw_head">
        <h2 class="rvw_tit" id="rvw-tit">시민 후기</h2>
        <button class="rvw_stop" type="button" aria-pressed="false" data-flow-toggle><i class="bx bx-pause" aria-hidden="true"></i><span>흐름 멈추기</span></button>
      </div>
      <div class="inner">
        <div class="flow" data-flow></div>
      </div>
    </section>
  </main>

  <%@ include file="/jsp/sian_16/include/footer.jsp" %>
</body>
</html>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_11/include/head.jsp" %>
  <title>한빛시 생활문화재단 | 공연 예매 · 전시 · 문화강좌 · 공간 대관</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_11/home.css">
  <script src="${pageContext.request.contextPath}/js/sian_11/home.js" defer></script>
</head>
<body data-page="home" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_11/include/header.jsp" %>

  <main id="main">
    <%-- 1. 비주얼: 월보 표지 — 왼쪽 큰 사진, 오른쪽 명조 제목 + 이달의 무대 3편 (올리면 사진이 바뀜) --%>
    <section class="hero" aria-labelledby="hero-tit">
      <div class="inner hero_in">
        <figure class="hero_pic" data-reveal>
          <img src="${pageContext.request.contextPath}/img/culture/stage-curtain.jpg" alt="" width="1920" height="1280" data-cover-img>
          <figcaption class="hero_cap"><b class="txt_num" data-cover-date>12.20</b><span data-cover-meta>가족 인형극 · 솔뫼 생활문화센터</span></figcaption>
        </figure>
        <div class="hero_txt">
          <p class="hero_eye" data-reveal>한빛시 생활문화재단 <span class="txt_num">2026. 12</span></p>
          <h1 class="hero_tit" id="hero-tit" data-reveal>생활문화센터 3곳의<br>공연 · 전시 · 강좌</h1>
          <p class="hero_desc" data-reveal data-reveal-delay="1">공연 예매 · 강좌 수강 신청 · 연습실과 다목적홀 대관</p>
          <div class="cov" data-reveal data-reveal-delay="2">
            <p class="cov_lbl">12월의 무대</p>
            <ol class="cov_list" data-cover aria-busy="true"></ol>
          </div>
        </div>
      </div>
    </section>

    <%-- 2. 바로가기: 신문 목차처럼 번호 + 이름, 비주얼 아래에 걸침 --%>
    <nav class="qk" aria-label="바로가기">
      <div class="inner">
        <ul class="qk_list">
          <li><a class="qk_a" href="#shows"><span class="qk_no txt_num">01</span><b>공연 예매</b><small>잔여석 · 마감일</small></a></li>
          <li><a class="qk_a" href="#course"><span class="qk_no txt_num">02</span><b>강좌 신청</b><small>1월 개강 6개</small></a></li>
          <li><a class="qk_a" href="#rent"><span class="qk_no txt_num">03</span><b>공간 대관</b><small>오늘 빈 공간</small></a></li>
          <li><a class="qk_a" href="#cal"><span class="qk_no txt_num">04</span><b>행사 달력</b><small>12월 일정</small></a></li>
          <li><a class="qk_a" href="#" data-soon><span class="qk_no txt_num">05</span><b>센터 안내</b><small>3곳 · 오시는 길</small></a></li>
          <li><a class="qk_a" href="#" data-soon><span class="qk_no txt_num">06</span><b>자료실</b><small>대관 신청서 서식</small></a></li>
        </ul>
      </div>
    </nav>

    <%-- 3. 이달의 공연: 왼쪽 세로 머리 + 오른쪽 큰 날짜 숫자 줄, 센터 거르기 --%>
    <section class="sec shw_sec" id="shows" aria-labelledby="shw-tit">
      <div class="inner shw_wrap">
        <div class="shw_head" data-reveal>
          <p class="sec_eye">공연 · 다목적홀</p>
          <h2 class="sec_tit" id="shw-tit">12월<br><em>공연 예매</em></h2>
          <p class="sec_desc">센터 다목적홀 공연을 날짜순으로 보여 줍니다. 1인 4매까지 예매할 수 있습니다.</p>
          <div class="chips" role="group" aria-label="센터별로 보기" data-show-chips></div>
          <a class="link_more" href="#" data-soon>공연 전체 보기<i class="bx bx-right-arrow-alt" aria-hidden="true"></i></a>
        </div>
        <ol class="shw_list" data-shows aria-live="polite" aria-busy="true"></ol>
      </div>
    </section>

    <%-- 4. 행사 달력 (짙은 와인 띠): 월 달력 + 고른 날의 행사 --%>
    <section class="sec on_dark cal_sec" id="cal" aria-labelledby="cal-tit">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <h2 class="sec_tit" id="cal-tit">재단 <em>행사 달력</em></h2>
          </div>
          <p class="sec_desc">날짜를 누르면 그날의 공연 · 전시 · 강좌를 센터와 시간까지 보여 줍니다.</p>
        </div>
        <div class="cal" data-cal data-reveal data-reveal-delay="1"></div>
      </div>
    </section>

    <%-- 5. 전시 안내: 큰 사진에 글 상자가 겹치고, 아래 두 전시는 오른쪽으로 밀려 시작 --%>
    <section class="sec exh_sec" id="exhi" aria-labelledby="exh-tit">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <p class="sec_eye">전시 · 1층 갤러리</p>
            <h2 class="sec_tit" id="exh-tit">센터 갤러리 <em>전시 안내</em></h2>
          </div>
          <a class="link_more" href="#" data-soon>전시 전체 보기<i class="bx bx-right-arrow-alt" aria-hidden="true"></i></a>
        </div>
        <div class="exh" data-exhi aria-busy="true"></div>
      </div>
    </section>

    <%-- 6. 문화강좌: 왼쪽 강좌 줄 목록 + 오른쪽 미리보기 (올리거나 포커스하면 바뀜) --%>
    <section class="sec sec_soft" id="course" aria-labelledby="crs-tit">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <p class="sec_eye">수강생 모집 12.01–12.20</p>
            <h2 class="sec_tit" id="crs-tit">2027년 1분기 <em>문화강좌</em></h2>
            <p class="sec_desc">분야를 고르고 강좌에 올리면 강사 · 수강료 · 남은 자리를 오른쪽에서 확인합니다.</p>
          </div>
          <div class="chips" role="group" aria-label="분야별로 보기" data-crs-chips></div>
        </div>
        <div class="crs" data-reveal data-reveal-delay="1">
          <ul class="crs_list" data-crs aria-live="polite" aria-busy="true"></ul>
          <div class="crs_pv" data-crs-pv aria-live="polite"></div>
        </div>
      </div>
    </section>

    <%-- 7. 문화 매거진: 크기가 다른 칸 모자이크 --%>
    <section class="sec" id="mag" aria-labelledby="mag-tit">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <h2 class="sec_tit" id="mag-tit">문화 <em>매거진</em></h2>
          </div>
          <a class="link_more" href="#" data-soon>지난 호 보기<i class="bx bx-right-arrow-alt" aria-hidden="true"></i></a>
        </div>
        <div class="mag" data-mag aria-busy="true"></div>
      </div>
    </section>

    <%-- 8. 시민 후기: 좁은 폭 큰 인용 한 장씩 넘김 --%>
    <section class="sec sec_soft rvw_sec" id="review" aria-labelledby="rvw-tit">
      <div class="inner rvw_in">
        <div class="sec_head is_center" data-reveal>
          <h2 class="sec_tit" id="rvw-tit">시민 후기</h2>
        </div>
        <div class="slider" id="rvw-rail" data-list="reviews" aria-label="시민 후기 목록" aria-busy="true" data-reveal>
          <div class="swiper"><div class="swiper-wrapper"></div></div>
        </div>
        <div class="sl_ctrl" data-target="rvw-rail">
          <button class="sl_btn" type="button" data-prev aria-label="이전 후기"><i class="bx bx-left-arrow-alt" aria-hidden="true"></i></button>
          <p class="sl_cnt txt_num" aria-hidden="true"><b data-current>01</b> / <span data-total>01</span></p>
          <button class="sl_btn" type="button" data-next aria-label="다음 후기"><i class="bx bx-right-arrow-alt" aria-hidden="true"></i></button>
        </div>
      </div>
    </section>

    <%-- 9. 두 색 나눔: 왼쪽 짙은 칸 대관 현황 / 오른쪽 밝은 칸 공지사항 --%>
    <section class="half" aria-label="대관 현황과 공지사항">
      <div class="inner half_in">
        <div class="rent" id="rent" data-reveal>
          <h2 class="rent_tit">오늘 <em>대관 가능한 공간</em></h2>
          <p class="rent_desc">11월 29일 기준, 센터별 예약 없는 연습실 · 공방 · 다목적홀 수입니다.</p>
          <ul class="rent_list" data-rent aria-busy="true"></ul>
          <a class="btn btn_inv" href="#" data-soon>층 도면에서 공간 고르기<i class="bx bx-right-arrow-alt" aria-hidden="true"></i></a>
        </div>
        <div class="ntc" id="news" data-reveal data-reveal-delay="1">
          <div class="ntc_head">
            <h2 class="ntc_tit">공지사항</h2>
            <a class="link_more" href="#" data-soon>더보기<i class="bx bx-plus" aria-hidden="true"></i></a>
          </div>
          <ul class="ntc_list" data-ntc aria-busy="true"></ul>
        </div>
      </div>
    </section>
  </main>

  <%@ include file="/jsp/sian_11/include/footer.jsp" %>
</body>
</html>

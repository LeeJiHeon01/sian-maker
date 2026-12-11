<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_10/include/head.jsp" %>
  <title>누리골목 | 누리시 골목상권 플랫폼</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_10/home.css">
  <script src="${pageContext.request.contextPath}/js/sian_10/home.js" defer></script>
</head>
<body data-page="home" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_10/include/header.jsp" %>

  <main id="main">
    <h1 class="blind">누리골목 — 누리시 골목상권 플랫폼</h1>

    <%-- 1. 가게 찾기 + 상권 지도 --%>
    <section class="hero" id="map" aria-labelledby="hero-tit">
      <div class="inner hero_in">
        <div class="hero_side">
          <p class="hero_eye"><span class="txt_num" data-sum-stores>693</span>곳의 가게, 골목 <span class="txt_num">6</span>곳</p>
          <h2 class="hero_tit" id="hero-tit">우리 동네 가게를<br>골목별로 찾아보세요</h2>
          <form class="find" id="find-form" role="search" aria-label="가게 찾기" novalidate>
            <div class="find_row">
              <div class="fld">
                <label class="fld_lbl" for="find-cat">업종</label>
                <select class="input" id="find-cat">
                  <option value="">전체 업종</option>
                  <option value="food">음식점</option>
                  <option value="cafe">카페 · 디저트</option>
                  <option value="retail">소매 · 잡화</option>
                  <option value="service">생활서비스</option>
                  <option value="craft">공방 · 체험</option>
                </select>
              </div>
              <div class="fld">
                <label class="fld_lbl" for="find-dist">골목</label>
                <select class="input" id="find-dist">
                  <option value="">모든 골목</option>
                <option value="station">누리역 먹자골목</option>
                <option value="ginkgo">은행나무길 공방거리</option>
                <option value="market">누리전통시장</option>
                <option value="river">강변 카페거리</option>
                <option value="youth">새터 청년몰</option>
                <option value="campus">누리대학로</option>
                </select>
              </div>
            </div>
            <div class="find_q">
              <label class="blind" for="hero-q">가게 이름 또는 특징</label>
              <input class="input" id="hero-q" type="search" placeholder="가게 이름이나 특징 (예: 포장, 24시간)" autocomplete="off">
              <button class="btn btn_pri" type="submit">찾기</button>
            </div>
          </form>
          <div class="find_hot">
            <p>많이 찾는 조건</p>
            <ul>
              <li><button class="chip" type="button" data-find-q="포장">포장 가능</button></li>
              <li><button class="chip" type="button" data-find-q="24시간">24시간</button></li>
              <li><button class="chip" type="button" data-find-q="반려견">반려견 동반</button></li>
              <li><button class="chip" type="button" data-find-q="클래스">원데이 클래스</button></li>
            </ul>
          </div>
          <div class="find_res" id="find-res" aria-live="polite"></div>
        </div>

        <div class="mapbox">
          <div class="map" data-map>
            <svg class="map_art" viewBox="0 0 100 100" preserveAspectRatio="none" aria-hidden="true">
              <path class="map_river" d="M100 30 C 84 40, 86 58, 72 64 S 52 76, 46 100 L 60 100 C 64 84, 76 78, 86 72 S 98 52, 100 44 Z"/>
              <path class="map_road" d="M0 48 H100 M38 0 V100 M0 84 C 30 80, 50 90, 70 100 M12 0 C 18 30, 8 60, 22 100"/>
              <path class="map_lane" d="M0 22 H60 M52 0 V48 M24 48 V100 M38 66 H72 M66 48 V100 M0 64 H38"/>
            </svg>
            <div class="map_pins" data-pins></div>
            <p class="map_note" aria-hidden="true">누리시 중심 상권 · 2026년 11월</p>
          </div>
          <div class="msum" data-msum aria-live="polite"></div>
        </div>
      </div>
    </section>

    <%-- 2. 골목별 상권 분석 --%>
    <section class="sec ana on_dark" id="analysis" aria-labelledby="ana-tit">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <p class="sec_eye">상권 분석</p>
            <h2 class="sec_tit" id="ana-tit">골목마다 <em>사람이 모이는 시간</em>이 다릅니다</h2>
            <p class="sec_desc">카드 결제 · 통신 데이터로 추정한 하루 평균 값입니다. 매월 5일 갱신.</p>
          </div>
          <a class="link_more" href="#" data-soon>상권 보고서 전체 보기 <span><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
        </div>
        <div class="dist_tabs" role="tablist" aria-label="골목 선택" data-reveal>
            <button class="dist_tab" type="button" role="tab" id="atab-station" aria-selected="true" aria-controls="ana-panel" data-district="station">누리역 먹자골목</button>
            <button class="dist_tab" type="button" role="tab" id="atab-ginkgo" aria-selected="false" aria-controls="ana-panel" tabindex="-1" data-district="ginkgo">은행나무길 공방거리</button>
            <button class="dist_tab" type="button" role="tab" id="atab-market" aria-selected="false" aria-controls="ana-panel" tabindex="-1" data-district="market">누리전통시장</button>
            <button class="dist_tab" type="button" role="tab" id="atab-river" aria-selected="false" aria-controls="ana-panel" tabindex="-1" data-district="river">강변 카페거리</button>
            <button class="dist_tab" type="button" role="tab" id="atab-youth" aria-selected="false" aria-controls="ana-panel" tabindex="-1" data-district="youth">새터 청년몰</button>
            <button class="dist_tab" type="button" role="tab" id="atab-campus" aria-selected="false" aria-controls="ana-panel" tabindex="-1" data-district="campus">누리대학로</button>
        </div>
        <div class="ana_panel" id="ana-panel" role="tabpanel" aria-labelledby="atab-station" tabindex="0" data-ana></div>
      </div>
    </section>

    <%-- 3. 소상공인 지원사업 --%>
    <section class="sec" id="programs" aria-labelledby="prg-tit">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <p class="sec_eye">소상공인 지원사업</p>
            <h2 class="sec_tit" id="prg-tit">지금 신청할 수 있는 <em>지원사업</em></h2>
          </div>
          <div class="chips" role="group" aria-label="사업 구분으로 거르기" data-prg-filter>
              <button class="chip" type="button" aria-pressed="true" data-type="">전체</button>
              <button class="chip" type="button" aria-pressed="false" data-type="자금">자금</button>
              <button class="chip" type="button" aria-pressed="false" data-type="시설">시설</button>
              <button class="chip" type="button" aria-pressed="false" data-type="판로">판로</button>
              <button class="chip" type="button" aria-pressed="false" data-type="컨설팅">컨설팅</button>
              <button class="chip" type="button" aria-pressed="false" data-type="교육">교육</button>
          </div>
        </div>
        <div class="prg_wrap" data-reveal data-reveal-delay="1">
          <table class="prg" role="table">
            <caption class="blind">소상공인 지원사업 목록: 구분, 사업명과 주관, 지원 내용, 접수 기간, 상태</caption>
            <thead role="rowgroup">
              <tr role="row">
                <th scope="col" role="columnheader" class="prg_c1">구분</th>
                <th scope="col" role="columnheader">사업명 · 주관</th>
                <th scope="col" role="columnheader">지원 내용</th>
                <th scope="col" role="columnheader" class="prg_c4">접수 기간</th>
                <th scope="col" role="columnheader" class="prg_c5">상태</th>
              </tr>
            </thead>
            <tbody role="rowgroup" data-prg aria-live="polite"></tbody>
          </table>
        </div>
        <p class="prg_foot" data-reveal><a class="btn btn_line" href="#" data-soon>지원사업 전체 보기 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></p>
      </div>
    </section>

    <%-- 4. 골목 축제 · 장터 --%>
    <section class="sec sec_soft" id="events" aria-labelledby="evt-tit">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <p class="sec_eye">골목 축제 · 장터</p>
            <h2 class="sec_tit" id="evt-tit">이번 달 <em>골목 행사</em></h2>
          </div>
          <div class="sec_side">
            <div class="sl_ctrl" data-target="event-rail">
              <p class="sl_cnt" aria-hidden="true"><b data-current>01</b><span>/</span><span data-total>01</span></p>
              <button class="rnd_btn" type="button" data-prev aria-label="이전 행사"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
              <button class="rnd_btn" type="button" data-next aria-label="다음 행사"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
            </div>
          </div>
        </div>
        <div data-reveal data-reveal-delay="1">
          <div class="slider" id="event-rail" data-list="events" aria-label="골목 행사 목록" aria-busy="true">
            <div class="swiper"><div class="swiper-wrapper"></div></div>
          </div>
        </div>
      </div>
    </section>

    <%-- 5. 동네 쿠폰 --%>
    <section class="sec" id="coupons" aria-labelledby="cpn-tit">
      <div class="inner">
        <div class="sec_head" data-reveal>
          <div>
            <p class="sec_eye">동네 쿠폰</p>
            <h2 class="sec_tit" id="cpn-tit">이번 주 <em>골목 쿠폰</em></h2>
            <p class="sec_desc">받은 쿠폰은 가게에서 휴대폰 화면을 보여 주면 바로 쓸 수 있어요.</p>
          </div>
          <p class="cpn_mine" aria-live="polite"><span>받은 쿠폰</span><b class="txt_num" data-cpn-count>0</b>장</p>
        </div>
        <ul class="cpn_list" data-cpn aria-busy="true" data-reveal data-reveal-delay="1"></ul>
      </div>
    </section>

    <%-- 6. 공지 · 자료실 + 상담 --%>
    <section class="sec sec_soft" id="board" aria-labelledby="brd-tit">
      <div class="inner brd">
        <div class="brd_main" data-reveal>
          <h2 class="blind" id="brd-tit">알림마당</h2>
          <div class="brd_head">
            <div class="tabs" role="tablist" aria-label="게시판">
              <button class="tabs_btn" type="button" role="tab" id="tab-notices" aria-selected="true" aria-controls="panel-notices">공지사항</button>
              <button class="tabs_btn" type="button" role="tab" id="tab-resources" aria-selected="false" aria-controls="panel-resources" tabindex="-1">자료실</button>
            </div>
            <a class="link_more" href="#" data-soon>더보기 <span><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
          </div>
          <div id="panel-notices" role="tabpanel" aria-labelledby="tab-notices"><ul class="post_list" data-board="notices" aria-busy="true"></ul></div>
          <div id="panel-resources" role="tabpanel" aria-labelledby="tab-resources" hidden><ul class="post_list" data-board="resources" aria-busy="true"></ul></div>
        </div>
        <section class="desk" aria-labelledby="desk-tit" data-reveal data-reveal-delay="1">
          <p class="desk_eye">사장님 상담 창구</p>
          <h2 class="desk_tit" id="desk-tit">신청 서류가 헷갈리면<br>먼저 물어보세요</h2>
          <a class="desk_call txt_num" href="tel:1588-0000">1588-0000</a>
          <dl class="desk_dl">
            <div><dt>전화</dt><dd>평일 09:00 – 18:00</dd></div>
            <div><dt>방문</dt><dd>누리상생센터 4층 · 예약 우선</dd></div>
            <div><dt>찾아가는 상담</dt><dd>상인회 단위 신청 (5곳 이상)</dd></div>
          </dl>
          <a class="btn btn_pri desk_btn" href="#" data-soon>방문 상담 예약 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
        </section>
      </div>
    </section>
  </main>

  <%@ include file="/jsp/sian_10/include/footer.jsp" %>
</body>
</html>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 1 서브 · 기관 소개 — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_1/include/head.jsp" %>
  <title>기관 소개 | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_1/about/intro/about.js" defer></script>
</head>
<body data-page="about" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_1/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/about/intro/about.jsp">기관소개</a></li><li><span aria-current="page">기관 소개</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>기관 소개</h1>
          <p class="sub_desc">시민 누구나 모이고 배우고 만들 수 있도록, 공간과 장비를 나누는 한결시 출연기관입니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="기관소개 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_1/about/intro/about.jsp" aria-current="page">기관 소개</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/about/location/location.jsp">오시는 길</a></li></ul></div></nav>

    <div class="inner sub_body">
      <section class="greet" aria-labelledby="greet-tit">
        <div class="greet_img"><img src="${pageContext.request.contextPath}/img/main/hero-lounge.jpg" alt="한결시민지원원 1층 라운지에서 시민들이 이야기를 나누는 모습" width="840" height="1050" loading="lazy"></div>
        <div class="greet_txt">
          <h2 class="blind" id="greet-tit">인사말</h2>
          <p class="greet_lead">빈 회의실 하나, 빌릴 수 있는 카메라 한 대가<br>동네의 일을 시작하게 합니다.</p>
          <p>한결시민지원원은 2021년 문을 연 뒤, 시민 모임 · 단체 · 청년 창작자가 부담 없이 쓸 수 있는 공간과 장비를 늘려 왔습니다. 지난해에만 2만 건이 넘는 예약이 이곳에서 이루어졌습니다.</p>
          <p>예약은 더 쉽게, 요금은 더 가볍게, 처음 오는 분도 헤매지 않도록 안내는 더 친절하게 만들겠습니다. 시민 여러분의 계획이 이 공간에서 실제가 되도록 돕겠습니다.</p>
          <p class="greet_by"><small>한결시민지원원장</small>정다운</p>
        </div>
      </section>

      <section aria-labelledby="val-tit">
        <h2 class="blk_tit" id="val-tit">우리가 하는 일</h2>
        <ul class="vals">
          <li><span>SPACE</span><b>공간을 나눕니다</b><p>회의실 · 강당 · 스튜디오 · 열린 작업실 8곳을 시민에게 열어 둡니다.</p></li>
          <li><span>TOOLS</span><b>장비를 빌려 줍니다</b><p>카메라 · 음향 · VR · 노트북 38대를 무료 또는 실비로 빌려 줍니다.</p></li>
          <li><span>LEARN</span><b>쓰는 법을 알려 줍니다</b><p>장비 활용 교육과 시민 강좌를 해마다 40회 넘게 엽니다.</p></li>
        </ul>
      </section>

      <section aria-labelledby="hist-tit">
        <h2 class="blk_tit" id="hist-tit">걸어온 길</h2>
        <ol class="hist" data-hist></ol>
      </section>

      <section aria-labelledby="org-tit2">
        <h2 class="blk_tit" id="org-tit2">조직 · 연락처</h2>
        <div class="tbl_wrap"><table class="tbl">
          <caption class="blind">조직별 담당 업무와 전화번호</caption>
          <thead><tr><th scope="col">부서</th><th scope="col">팀</th><th scope="col">담당 업무</th><th scope="col">전화</th></tr></thead>
          <tbody data-org></tbody>
        </table></div>
      </section>
    </div>
  </main>

  <%@ include file="/jsp/sian_1/include/footer.jsp" %>
</body>
</html>

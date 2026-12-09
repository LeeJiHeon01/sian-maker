<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 2 서브 · 센터 소개 · 강사진 — 머리(.sub_hero) · 옆 메뉴(.snb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_2/include/head.jsp" %>
  <title>센터 소개 · 강사진 | 한결 AI 교육센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_2/about/intro/about.js" defer></script>
</head>
<body data-page="about" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_2/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_hero">
      <div class="inner sub_hd">
        <div class="sub_txt">
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/intro/about.jsp">센터소개</a></li><li><span aria-current="page">센터 소개 · 강사진</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>센터 소개 · 강사진</h1>
          <p class="sub_desc">처음 배우는 시민이 기죽지 않는 교실을 만듭니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>

    <div class="inner sub_wrap">
      <div class="snb">
        <nav class="snb_box" aria-label="센터소개 메뉴">
          <p class="snb_tit" aria-hidden="true">센터소개</p>
          <ul class="snb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/intro/about.jsp" aria-current="page">센터 소개 · 강사진<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/location/location.jsp">교육장 · 오시는 길<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li></ul>
        </nav>
        <div class="snb_help">
          <p class="snb_htit">수강 상담</p>
          <a class="snb_tel txt_num" href="tel:031-555-0240">031-555-0240</a>
          <p>평일 09:00 – 21:00<br>토 09:00 – 13:00</p>
        </div>
      </div>
      <div class="sub_main">
        <section class="greet" aria-labelledby="gr-tit">
          <div class="greet_img"><img src="${pageContext.request.contextPath}/img/news/workshop.jpg" alt="AI 실습실에서 수강생과 보조 강사가 함께 노트북 화면을 보는 모습" width="640" height="480"></div>
          <div class="greet_txt">
            <h2 class="greet_tit" id="gr-tit">“모르는 걸 물어보는 게<br>부끄럽지 않은 곳”</h2>
            <p>한결 AI 교육센터는 2023년 한결시 평생학습관 3–4층에 문을 열었습니다. 스마트폰이 낯선 어르신부터 반복 업무를 줄이고 싶은 직장인, 코딩이 궁금한 중학생까지 한 해 1,200명 남짓이 이곳에서 배웁니다.</p>
            <p>모든 수업에 보조 강사를 한 명 더 두고, 같은 질문을 세 번 해도 웃으며 다시 알려 드립니다. 기술보다 자신감을 먼저 가져가시길 바랍니다.</p>
            <p class="greet_by">센터장 <b>정은우</b></p>
          </div>
        </section>
        <section class="blk" aria-labelledby="do-tit">
          <h2 class="blk_tit" id="do-tit">센터가 하는 일</h2>
          <ol class="does">
            <li><b>정기 과정</b><p>입문 · 활용 · 실무 단계로 한 학기 12–15개 과정을 엽니다.</p><a href="${pageContext.request.contextPath}/jsp/sian_2/course/course/courseList.jsp">과정 보기 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li>
            <li><b>찾아가는 교육</b><p>경로당 · 학교 · 회사로 강사와 노트북이 함께 갑니다.</p><a href="${pageContext.request.contextPath}/jsp/sian_2/course/visit/visitForm.jsp">단체 신청 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li>
            <li><b>학습 지원</b><p>노트북 대여, 큰 글자 교재, 수어 통역을 무료로 지원합니다.</p><a href="${pageContext.request.contextPath}/jsp/sian_2/learn/laptop/laptopForm.jsp">노트북 대여 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li>
          </ol>
        </section>
        <section class="blk" aria-labelledby="tc-tit">
          <h2 class="blk_tit" id="tc-tit">강사진</h2>
          <ul class="tchs" data-tchs></ul>
        </section>
        <section class="blk" aria-labelledby="hs-tit">
          <h2 class="blk_tit" id="hs-tit">걸어온 길</h2>
          <ol class="hist" data-hist></ol>
        </section>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>

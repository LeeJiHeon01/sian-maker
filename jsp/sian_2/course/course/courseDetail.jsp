<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 2 서브 · 과정 안내 — 머리(.sub_hero) · 옆 메뉴(.snb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_2/include/head.jsp" %>
  <title>과정 안내 | 한결 AI 교육센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_2/course/course/courseDetail.js" defer></script>
</head>
<body data-page="course" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_2/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_hero">
      <div class="inner sub_hd">
        <div class="sub_txt">
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/course/courseList.jsp">교육과정</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/course/courseList.jsp">전체 과정</a></li><li><span aria-current="page">과정 안내</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>과정 안내</h1>
          <p class="sub_desc">수업 내용 · 강사 · 준비물을 확인하고 바로 신청하세요.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>

    <div class="inner sub_wrap">
      <div class="snb">
        <nav class="snb_box" aria-label="교육과정 메뉴">
          <p class="snb_tit" aria-hidden="true">교육과정</p>
          <ul class="snb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/course/courseList.jsp" aria-current="page">전체 과정<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/course/visit/visitForm.jsp">찾아가는 교육<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li></ul>
        </nav>
        <div class="snb_help">
          <p class="snb_htit">수강 상담</p>
          <a class="snb_tel txt_num" href="tel:031-555-0240">031-555-0240</a>
          <p>평일 09:00 – 21:00<br>토 09:00 – 13:00</p>
        </div>
      </div>
      <div class="sub_main">
        <article class="cdt" data-cdt aria-busy="true">
          <div class="cdt_top">
            <div class="cdt_img"><img data-c-img src="" alt="" width="800" height="500"><span class="crs_lv" data-c-lv></span></div>
            <div class="cdt_info">
              <p class="cdt_tgt" data-c-tgt></p>
              <h2 class="cdt_tit" data-c-tit tabindex="-1"></h2>
              <dl class="kv cdt_kv" data-c-spec></dl>
              <div class="seat" data-c-seat></div>
              <div class="cdt_act" data-c-act></div>
            </div>
          </div>
          <nav class="cdt_tabs" aria-label="과정 안내 바로가기">
            <a href="#intro">과정 소개</a><a href="#plan">회차별 내용</a><a href="#teacher">강사</a><a href="#notice">유의 사항</a>
          </nav>
          <section class="blk" id="intro" aria-labelledby="intro-tit">
            <h2 class="blk_tit" id="intro-tit">과정 소개</h2>
            <p class="cdt_desc" data-c-desc></p>
            <div class="cdt_two">
              <div class="cdt_box"><h3>이런 분께 맞아요</h3><ul class="chk_list" data-c-who></ul></div>
              <div class="cdt_box"><h3>준비물</h3><p data-c-bring></p><p class="frm_help">노트북이 없으면 <a href="${pageContext.request.contextPath}/jsp/sian_2/learn/laptop/laptopForm.jsp">노트북 대여</a>를 신청하세요.</p></div>
            </div>
          </section>
          <section class="blk" id="plan" aria-labelledby="plan-tit">
            <h2 class="blk_tit" id="plan-tit">회차별 내용</h2>
            <ol class="plan" data-c-plan></ol>
          </section>
          <section class="blk" id="teacher" aria-labelledby="tch-tit">
            <h2 class="blk_tit" id="tch-tit">강사</h2>
            <div class="tch" data-c-teacher></div>
          </section>
          <section class="blk" id="notice" aria-labelledby="ntc-tit">
            <h2 class="blk_tit" id="ntc-tit">유의 사항</h2>
            <ul class="dot_list">
              <li>정원이 차면 대기 순번으로 접수됩니다. 취소자가 생기면 순번대로 문자로 연락드려요.</li>
              <li>전체 수업의 80% 이상 출석해야 수료증이 나옵니다.</li>
              <li>개강 3일 전까지 취소하지 않고 결석하면 다음 학기 우선 선정에서 빠집니다.</li>
              <li>수업 중 사진은 수강생 동의를 받은 경우에만 홈페이지에 올립니다.</li>
            </ul>
          </section>
          <div class="view_act"><a class="btn btn_line" href="${pageContext.request.contextPath}/jsp/sian_2/course/course/courseList.jsp">과정 목록</a></div>
        </article>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>

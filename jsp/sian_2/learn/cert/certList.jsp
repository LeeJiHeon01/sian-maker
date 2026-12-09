<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 2 서브 · 수료증 발급 — 머리(.sub_hero) · 옆 메뉴(.snb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_2/include/head.jsp" %>
  <title>수료증 발급 | 한결 AI 교육센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_2/learn/cert/certList.js" defer></script>
</head>
<body data-page="cert" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_2/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_hero">
      <div class="inner sub_hd">
        <div class="sub_txt">
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/learn/schedule/scheduleList.jsp">학습지원</a></li><li><span aria-current="page">수료증 발급</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>수료증 발급</h1>
          <p class="sub_desc">출석 80% 이상이면 수료증을 PDF로 바로 받을 수 있어요.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>

    <div class="inner sub_wrap">
      <div class="snb">
        <nav class="snb_box" aria-label="학습지원 메뉴">
          <p class="snb_tit" aria-hidden="true">학습지원</p>
          <ul class="snb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_2/learn/schedule/scheduleList.jsp">교육 일정<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/learn/cert/certList.jsp" aria-current="page">수료증 발급<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/learn/laptop/laptopForm.jsp">노트북 대여<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li></ul>
        </nav>
        <div class="snb_help">
          <p class="snb_htit">수강 상담</p>
          <a class="snb_tel txt_num" href="tel:031-555-0240">031-555-0240</a>
          <p>평일 09:00 – 21:00<br>토 09:00 – 13:00</p>
        </div>
      </div>
      <div class="sub_main">
        <div class="note note_mint"><ul><li><b>윤서진</b> 님(가상 회원)으로 로그인한 화면입니다. 수료한 과정만 발급 버튼이 열려요.</li></ul></div>
        <section class="blk" aria-labelledby="ct-tit">
          <h2 class="blk_tit" id="ct-tit">내 수료 기록</h2>
          <ul class="crt" data-list aria-label="수료 기록"></ul>
        </section>
        <section class="blk" aria-labelledby="cv-tit">
          <h2 class="blk_tit" id="cv-tit">수료증 진위 확인</h2>
          <p class="blk_desc">회사 · 기관에서 받은 수료증이 진짜인지 수료증 번호로 확인할 수 있어요.</p>
          <form class="frm frm_inl look_one" id="cv-form" novalidate>
            <div class="frm_row"><label class="blind" for="cv-no">수료증 번호</label><input class="input txt_num" id="cv-no" required data-name="수료증 번호" placeholder="HG-AI-2026-0918"><p class="frm_err" aria-live="polite"></p></div>
            <button class="btn btn_pri" type="submit">확인</button>
          </form>
          <p class="cv_res" data-cv-res aria-live="polite"></p>
        </section>
      </div>
    </div>
  </main>
  <div class="modal" id="cert-view" role="dialog" aria-modal="true" aria-labelledby="cert-tit">
    <div class="mdl_card cert_card">
      <div class="cert" data-cert></div>
      <div class="cfm_act"><button class="btn btn_line" type="button" data-modal-close>닫기</button><button class="btn btn_pri" type="button" data-cert-dl>PDF 내려받기</button></div>
    </div>
  </div>
  <%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>

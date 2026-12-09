<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 1 서브 · FAQ — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_1/include/head.jsp" %>
  <title>FAQ | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_1/community/faq/faqList.js" defer></script>
</head>
<body data-page="faq" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_1/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/notice/noticeList.jsp">커뮤니티</a></li><li><span aria-current="page">FAQ</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>FAQ</h1>
          <p class="sub_desc">자주 묻는 질문을 모았습니다. 질문을 누르면 답이 펼쳐집니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="커뮤니티 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/notice/noticeList.jsp">공지사항</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/press/pressList.jsp">언론보도</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/qna/qnaList.jsp">Q&amp;A</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/faq/faqList.jsp" aria-current="page">FAQ</a></li></ul></div></nav>

    <div class="inner sub_body">
      <section class="faq_top" aria-labelledby="faq-s-tit">
        <h2 class="blind" id="faq-s-tit">FAQ 검색</h2>
        <form class="faq_srch" role="search" aria-label="FAQ 검색" data-faq-srch>
          <label class="blind" for="faq-q">찾을 내용</label>
          <input class="input" id="faq-q" type="search" placeholder="예: 환불, 주차, 반납">
          <button class="btn" type="submit">찾기</button>
        </form>
        <div class="chips" role="group" aria-label="질문 분류" data-cat-chips></div>
      </section>
      <section aria-labelledby="faq-l-tit">
        <div class="list_head"><h2 class="blind" id="faq-l-tit">질문 목록</h2><p class="brd_cnt" data-count aria-live="polite"></p></div>
        <ul class="acc" data-list></ul>
      </section>
      <div class="note"><ul><li>찾는 답이 없으면 <a href="${pageContext.request.contextPath}/jsp/sian_1/community/qna/qnaList.jsp">Q&amp;A</a>에 남겨 주세요. 급하면 대표전화 <a href="tel:031-555-0120">031-555-0120</a>.</li></ul></div>
    </div>
  </main>

  <%@ include file="/jsp/sian_1/include/footer.jsp" %>
</body>
</html>

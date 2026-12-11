<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 5 서브 · Q&amp;A — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_5/include/head.jsp" %>
  <title>Q&A | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_5/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_5/community/qna/qnaDetail.js" defer></script>
</head>
<body data-page="qna" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_5/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_5/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/community/notice/noticeList.jsp">커뮤니티</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/community/qna/qnaList.jsp">Q&amp;A</a></li><li><span aria-current="page">질문 보기</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>Q&amp;A</h1>
          <p class="sub_desc">궁금한 점을 남기면 담당 부서가 2일(근무일) 안에 답해 드립니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="커뮤니티 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_5/community/notice/noticeList.jsp">공지사항</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/community/press/pressList.jsp">언론보도</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/community/qna/qnaList.jsp" aria-current="page">Q&amp;A</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/community/faq/faqList.jsp">FAQ</a></li></ul></div></nav>

    <div class="inner sub_body">
      <article class="view" aria-labelledby="v-tit">
        <header class="view_head">
          <p data-v-tag></p>
          <h2 class="view_tit" id="v-tit" data-v-tit>글을 불러오는 중입니다</h2>
          <dl class="view_meta" data-v-meta></dl>
        </header>
        <div class="mt_32">
          <section class="qa_q" aria-labelledby="q-lbl"><h3 class="qa_lbl" id="q-lbl"><i aria-hidden="true">Q</i>질문</h3><p data-v-q></p></section>
          <section class="qa_a" aria-labelledby="a-lbl" data-v-a></section>
        </div>
      </article>
      <dl class="view_nav" aria-label="이전 · 다음 글" data-v-nav></dl>
      <div class="view_act"><a class="btn btn_line" href="${pageContext.request.contextPath}/jsp/sian_5/community/qna/qnaList.jsp">목록</a><a class="btn btn_pri" href="${pageContext.request.contextPath}/jsp/sian_5/community/qna/qnaForm.jsp">새 질문하기</a></div>
    </div>
  </main>

  <%@ include file="/jsp/sian_5/include/footer.jsp" %>
</body>
</html>

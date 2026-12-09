<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 2 서브 · 질문하기 — 머리(.sub_hero) · 옆 메뉴(.snb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_2/include/head.jsp" %>
  <title>질문하기 | 한결 AI 교육센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_2/community/qna/qnaForm.js" defer></script>
</head>
<body data-page="qna" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_2/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_hero">
      <div class="inner sub_hd">
        <div class="sub_txt">
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">커뮤니티</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/qna/qnaList.jsp">Q&amp;A</a></li><li><span aria-current="page">질문하기</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>질문하기</h1>
          <p class="sub_desc">답변이 오면 문자로 알려 드려요. 개인정보는 적지 말아 주세요.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>

    <div class="inner sub_wrap">
      <div class="snb">
        <nav class="snb_box" aria-label="커뮤니티 메뉴">
          <p class="snb_tit" aria-hidden="true">커뮤니티</p>
          <ul class="snb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/notice/noticeList.jsp">공지사항<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/review/reviewList.jsp">수료생 후기<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/faq/faqList.jsp">자주 묻는 질문<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/community/qna/qnaList.jsp" aria-current="page">Q&amp;A<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li></ul>
        </nav>
        <div class="snb_help">
          <p class="snb_htit">수강 상담</p>
          <a class="snb_tel txt_num" href="tel:031-555-0240">031-555-0240</a>
          <p>평일 09:00 – 21:00<br>토 09:00 – 13:00</p>
        </div>
      </div>
      <div class="sub_main">
        <div class="card_frm">
          <form class="frm" id="w-form" novalidate>
            <div class="frm_two">
              <div class="frm_row"><label class="frm_lbl" for="w-cat">분류<span class="req" aria-hidden="true">*</span></label><select class="input" id="w-cat" required data-name="분류"><option value="">고르세요</option><option>신청</option><option>수강</option><option>수료</option><option>교육장</option><option>기타</option></select><p class="frm_err" aria-live="polite"></p></div>
              <div class="frm_row"><label class="frm_lbl" for="w-writer">작성자<span class="req" aria-hidden="true">*</span></label><input class="input" id="w-writer" required data-name="작성자 이름" autocomplete="name"><p class="frm_err" aria-live="polite"></p></div>
            </div>
            <div class="frm_row"><label class="frm_lbl" for="w-tit">제목<span class="req" aria-hidden="true">*</span></label><input class="input" id="w-tit" required data-name="제목" maxlength="60"><p class="frm_err" aria-live="polite"></p></div>
            <div class="frm_row"><label class="frm_lbl" for="w-body">내용<span class="req" aria-hidden="true">*</span></label><textarea class="input" id="w-body" required data-name="내용" maxlength="1000" aria-describedby="w-cnt"></textarea><p class="cnt_txt" id="w-cnt" data-cnt-txt>0 / 1000자</p><p class="frm_err" aria-live="polite"></p></div>
            <div class="frm_row"><label class="frm_lbl" for="w-file">첨부 파일</label><input class="input" id="w-file" type="file" accept=".jpg,.png,.pdf,.hwp" aria-describedby="w-file-h"><p class="frm_help" id="w-file-h">JPG · PNG · PDF · HWP, 1개, 10MB 이하</p><p class="frm_err" aria-live="polite"></p></div>
            <div class="frm_two">
              <div class="frm_row"><label class="frm_lbl" for="w-phone">답변 알림 휴대전화</label><input class="input txt_num" id="w-phone" type="tel" data-check="phone" autocomplete="tel" placeholder="010-1234-5678"><p class="frm_err" aria-live="polite"></p></div>
              <fieldset class="frm_row"><legend class="frm_lbl">공개 여부</legend><div class="opts"><label class="chk chk_radio"><input type="radio" name="w-open" value="open" checked ><span class="chk_box"></span><span>공개</span></label><label class="chk chk_radio"><input type="radio" name="w-open" value="lock" ><span class="chk_box"></span><span>비밀글 (나와 담당자만)</span></label></div></fieldset>
            </div>
            <div class="frm_row"><label class="chk"><input type="checkbox" id="w-agree" required data-name="개인정보 수집 · 이용" ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span><em>[필수]</em> 이름 · 휴대전화를 답변 안내에만 쓰고 1년 뒤 파기하는 데 동의합니다.</span></label><p class="frm_err" aria-live="polite"></p></div>
          </form>
          <div class="frm_act"><a class="btn btn_line" href="${pageContext.request.contextPath}/jsp/sian_2/community/qna/qnaList.jsp">취소</a><button class="btn btn_pri" type="submit" form="w-form">등록하기</button></div>
        </div>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>

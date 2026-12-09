<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 1 서브 · 질문하기 — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_1/include/head.jsp" %>
  <title>질문하기 | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_1/community/qna/qnaForm.js" defer></script>
</head>
<body data-page="qna" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_1/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/notice/noticeList.jsp">커뮤니티</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/qna/qnaList.jsp">Q&amp;A</a></li><li><span aria-current="page">질문하기</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>질문하기</h1>
          <p class="sub_desc">담당 부서가 2일(근무일) 안에 답하고, 답이 달리면 문자로 알려 드립니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="커뮤니티 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/notice/noticeList.jsp">공지사항</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/press/pressList.jsp">언론보도</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/qna/qnaList.jsp" aria-current="page">Q&amp;A</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/faq/faqList.jsp">FAQ</a></li></ul></div></nav>

    <div class="inner sub_body">
      <p class="blk_sub"><span class="req" aria-hidden="true">*</span> 표시는 꼭 적어야 하는 항목입니다.</p>
      <form class="frm" id="w-form" novalidate>
        <div class="frm_row">
          <label class="frm_lbl" for="w-cat">분류<span class="req" aria-hidden="true">*</span></label>
          <div class="frm_ctl"><select class="input" id="w-cat" required data-name="분류"><option value="">고르세요</option><option>예약</option><option>장비</option><option>회원</option><option>기타</option></select><p class="frm_err" aria-live="polite"></p></div>
        </div>
        <div class="frm_row">
          <label class="frm_lbl" for="w-tit">제목<span class="req" aria-hidden="true">*</span></label>
          <div class="frm_ctl"><input class="input is_full" id="w-tit" required data-name="제목" maxlength="60" placeholder="무엇이 궁금한지 한 줄로 적어 주세요"><p class="frm_err" aria-live="polite"></p></div>
        </div>
        <div class="frm_row">
          <label class="frm_lbl" for="w-body">내용<span class="req" aria-hidden="true">*</span></label>
          <div class="frm_ctl"><textarea class="input" id="w-body" required data-name="내용" maxlength="2000" placeholder="예약 번호 · 날짜 · 시설 이름을 함께 적으면 더 빨리 답할 수 있어요."></textarea><p class="frm_help"><span data-len>0</span> / 2,000자</p><p class="frm_err" aria-live="polite"></p></div>
        </div>
        <div class="frm_row">
          <label class="frm_lbl" for="w-file">첨부 파일</label>
          <div class="frm_ctl"><input class="input" id="w-file" type="file" accept=".jpg,.png,.pdf,.hwp"><p class="frm_help">JPG · PNG · PDF · HWP, 1개, 10MB 이하</p></div>
        </div>
        <div class="frm_row">
          <p class="frm_lbl">공개 설정</p>
          <div class="frm_ctl">
            <label class="chk"><input type="checkbox" id="w-secret" checked><i aria-hidden="true"></i>비밀글로 남기기 (나와 담당자만 볼 수 있어요)</label>
            <label class="chk"><input type="checkbox" id="w-sms" checked><i aria-hidden="true"></i>답이 달리면 문자로 알려 주세요</label>
          </div>
        </div>
        <div class="frm_row">
          <p class="frm_lbl">개인정보 동의<span class="req" aria-hidden="true">*</span></p>
          <div class="frm_ctl">
            <p class="frm_help">답변 안내를 위해 이름 · 휴대폰 번호를 모으고, 답변 후 1년이 지나면 지웁니다.</p>
            <label class="chk"><input type="checkbox" id="w-agree" required data-name="개인정보 수집 · 이용"><i aria-hidden="true"></i>개인정보 수집 · 이용에 동의합니다.</label>
            <p class="frm_err" aria-live="polite"></p>
          </div>
        </div>
      </form>
      <div class="frm_act"><a class="btn btn_line" href="${pageContext.request.contextPath}/jsp/sian_1/community/qna/qnaList.jsp">취소</a><button class="btn btn_pri" type="submit" form="w-form">등록하기</button></div>
    </div>
  </main>

  <%@ include file="/jsp/sian_1/include/footer.jsp" %>
</body>
</html>

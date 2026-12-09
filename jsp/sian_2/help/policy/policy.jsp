<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 2 서브 · 이용약관 · 정책 — 머리(.sub_hero) · 옆 메뉴(.snb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_2/include/head.jsp" %>
  <title>이용약관 · 정책 | 한결 AI 교육센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_2/help/policy/policy.js" defer></script>
</head>
<body data-page="policy" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_2/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_hero">
      <div class="inner sub_hd">
        <div class="sub_txt">
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/search/searchList.jsp">이용 도움</a></li><li><span aria-current="page">이용약관 · 정책</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>이용약관 · 정책</h1>
          <p class="sub_desc">개인정보처리방침 · 이용약관 · 영상정보처리기기 운영방침입니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>

    <div class="inner sub_wrap">
      <div class="snb">
        <nav class="snb_box" aria-label="이용 도움 메뉴">
          <p class="snb_tit" aria-hidden="true">이용 도움</p>
          <ul class="snb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/search/searchList.jsp">통합검색<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/sitemap/sitemap.jsp">사이트맵<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/policy/policy.jsp" aria-current="page">이용약관 · 정책<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li></ul>
        </nav>
        <div class="snb_help">
          <p class="snb_htit">수강 상담</p>
          <a class="snb_tel txt_num" href="tel:031-555-0240">031-555-0240</a>
          <p>평일 09:00 – 21:00<br>토 09:00 – 13:00</p>
        </div>
      </div>
      <div class="sub_main">
        <div class="tabs tabs_pill" role="tablist" aria-label="정책 문서"><button class="tab" type="button" role="tab" id="ptab-privacy" aria-controls="ppanel-privacy" aria-selected="true">개인정보처리방침</button><button class="tab" type="button" role="tab" id="ptab-terms" aria-controls="ppanel-terms" aria-selected="false" tabindex="-1">이용약관</button><button class="tab" type="button" role="tab" id="ptab-cctv" aria-controls="ppanel-cctv" aria-selected="false" tabindex="-1">영상정보처리기기 운영방침</button></div>
        <div class="policy" role="tabpanel" id="ppanel-privacy" aria-labelledby="ptab-privacy" tabindex="0"><section><h2>제1조 처리 목적</h2><p>센터는 수강 신청 · 선정 안내, 출석 · 수료 관리, 문의 답변을 위해 개인정보를 처리합니다.</p></section><section><h2>제2조 항목과 보관 기간</h2><div class="tbl_wrap"><table class="tbl"><caption class="blind">처리 항목과 보관 기간</caption><thead><tr><th scope="col">구분</th><th scope="col">항목</th><th scope="col">보관 기간</th></tr></thead><tbody><tr><th scope="row">회원</th><td class="ta_left">아이디, 비밀번호, 이름, 생년월일, 휴대전화, 이메일</td><td>탈퇴할 때까지</td></tr><tr><th scope="row">수강 신청</th><td class="ta_left">이름, 휴대전화, 생년월일, 거주 구분</td><td>과정 끝난 뒤 1년</td></tr><tr><th scope="row">수료</th><td class="ta_left">이름, 생년월일, 과정, 수료 번호</td><td>5년</td></tr></tbody></table></div></section><section><h2>제3조 정보주체의 권리</h2><p>언제든 내 정보 열람 · 정정 · 삭제 · 처리 정지를 요구할 수 있으며, 내 정보 수정 화면 또는 개인정보 담당자에게 요청하면 10일 안에 처리합니다.</p></section><section><h2>제4조 개인정보 보호책임자</h2><dl class="kv"><div><dt>책임자</dt><dd>센터 운영팀장 고하람</dd></div><div><dt>연락처</dt><dd>031-555-0249 · privacy@hangyeol.example</dd></div></dl></section><p class="frm_help">시행일 2026년 9월 1일</p></div><div class="policy" role="tabpanel" id="ppanel-terms" aria-labelledby="ptab-terms" tabindex="0" hidden><section><h2>제1조 목적</h2><p>이 약관은 한결 AI 교육센터 누리집의 수강 신청 · 내 강의실 서비스 이용 조건을 정합니다.</p></section><section><h2>제2조 회원 가입과 탈퇴</h2><ol><li>회원 가입은 이 약관에 동의하고 신청서를 내면 이루어집니다.</li><li>회원은 언제든 내 정보 수정에서 탈퇴할 수 있습니다.</li></ol></section><section><h2>제3조 수강 신청</h2><ol><li>정원이 넘치면 수강 자격 · 선정 기준에 따라 뽑습니다.</li><li>선정된 자리는 다른 사람에게 넘길 수 없습니다.</li></ol></section><p class="frm_help">시행일 2026년 9월 1일</p></div><div class="policy" role="tabpanel" id="ppanel-cctv" aria-labelledby="ptab-cctv" tabindex="0" hidden><section><h2>제1조 설치 목적과 장소</h2><p>시설 안전과 도난 방지를 위해 3 · 4층 복도와 노트북 보관실에 4대를 설치했습니다. 강의실 안에는 설치하지 않습니다.</p></section><section><h2>제2조 촬영 시간 · 보관</h2><p>24시간 촬영하며 30일 동안 보관한 뒤 자동으로 지웁니다.</p></section><p class="frm_help">시행일 2026년 9월 1일</p></div>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>

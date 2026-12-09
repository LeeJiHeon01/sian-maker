<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 1 서브 · 이용약관 · 정책 — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_1/include/head.jsp" %>
  <title>이용약관 · 정책 | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_1/help/policy/policy.js" defer></script>
</head>
<body data-page="policy" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_1/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/help/search/searchList.jsp">이용 도움</a></li><li><span aria-current="page">이용약관 · 정책</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>이용약관 · 정책</h1>
          <p class="sub_desc">개인정보처리방침 · 이용약관 · 이메일무단수집거부 안내입니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="이용 도움 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_1/help/search/searchList.jsp">통합검색</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/help/sitemap/sitemap.jsp">사이트맵</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/help/policy/policy.jsp" aria-current="page">이용약관 · 정책</a></li></ul></div></nav>

    <div class="inner sub_body">
      <div class="tabs" role="tablist" aria-label="정책 문서"><button class="tabs_btn" type="button" role="tab" id="ptab-privacy" aria-selected="true" aria-controls="ppanel-privacy" data-tab="privacy">개인정보처리방침</button><button class="tabs_btn" type="button" role="tab" id="ptab-terms" aria-selected="false" aria-controls="ppanel-terms" tabindex="-1" data-tab="terms">이용약관</button><button class="tabs_btn" type="button" role="tab" id="ptab-email" aria-selected="false" aria-controls="ppanel-email" tabindex="-1" data-tab="email">이메일무단수집거부</button></div>
      <div id="ppanel-privacy" role="tabpanel" aria-labelledby="ptab-privacy">
        <div class="policy_ver"><label class="fld_lbl" for="pv">이전 방침 보기</label><select class="input" id="pv" data-soon-sel><option>2026. 6. 1. 시행 (현재)</option><option>2025. 3. 1. 시행</option><option>2023. 9. 1. 시행</option></select></div>
        <div class="policy">
          <nav class="policy_toc" aria-label="개인정보처리방침 목차"><p>목차</p><ol><li><a href="#privacy-1">제1조 개인정보를 모으는 목적</a></li><li><a href="#privacy-2">제2조 모으는 항목과 보관 기간</a></li><li><a href="#privacy-3">제3조 다른 곳에 주는 경우</a></li><li><a href="#privacy-4">제4조 처리를 맡기는 곳</a></li><li><a href="#privacy-5">제5조 정보주체의 권리</a></li><li><a href="#privacy-6">제6조 안전하게 지키는 방법</a></li><li><a href="#privacy-7">제7조 개인정보 보호 책임자</a></li><li><a href="#privacy-8">제8조 바뀐 내용 알림</a></li></ol></nav>
          <div class="policy_doc"><h2 id="privacy-1">제1조 개인정보를 모으는 목적</h2><p>한결시민지원원(이하 "기관")은 다음 목적으로만 개인정보를 처리합니다. 목적이 바뀌면 미리 동의를 받습니다.</p><ol><li>회원 가입 · 본인 확인 · 회원 관리</li><li>시설 · 장비 예약 접수 · 승인 · 결제 · 취소 안내</li><li>민원 · 질문 답변</li></ol><h2 id="privacy-2">제2조 모으는 항목과 보관 기간</h2><div class="tbl_wrap"><table class="tbl"><caption class="blind">처리 항목과 보관 기간</caption><thead><tr><th scope="col">구분</th><th scope="col">항목</th><th scope="col">보관 기간</th></tr></thead><tbody><tr><th scope="row">회원</th><td class="ta_left">아이디, 비밀번호, 이름, 휴대폰, 이메일</td><td>탈퇴할 때까지</td></tr><tr><th scope="row">예약</th><td class="ta_left">이름, 휴대폰, 단체명, 이용 인원</td><td>이용 후 1년</td></tr><tr><th scope="row">결제</th><td class="ta_left">결제 수단, 승인 번호</td><td>5년 (전자상거래법)</td></tr></tbody></table></div><h2 id="privacy-3">제3조 다른 곳에 주는 경우</h2><p>기관은 정보주체의 동의 없이 개인정보를 다른 곳에 주지 않습니다. 다만 법률에 특별한 규정이 있거나 수사기관이 법에 따라 요청하는 경우는 예외입니다.</p><h2 id="privacy-4">제4조 처리를 맡기는 곳</h2><div class="tbl_wrap"><table class="tbl"><caption class="blind">위탁 업체와 업무</caption><thead><tr><th scope="col">맡는 곳</th><th scope="col">맡기는 일</th></tr></thead><tbody><tr><td>(주)한결정보 (가상)</td><td class="ta_left">예약 시스템 운영 · 유지보수</td></tr><tr><td>한결문자서비스 (가상)</td><td class="ta_left">승인 · 취소 문자 발송</td></tr></tbody></table></div><h2 id="privacy-5">제5조 정보주체의 권리</h2><p>누구나 자기 개인정보를 보거나 고치거나 지워 달라고, 처리를 멈춰 달라고 요구할 수 있습니다. 마이페이지에서 직접 하거나 개인정보 보호 담당자에게 서면 · 전화 · 메일로 요청하세요. 10일 안에 처리 결과를 알려 드립니다.</p><h2 id="privacy-6">제6조 안전하게 지키는 방법</h2><ol><li>비밀번호 · 휴대폰 번호 암호화 저장</li><li>접근 권한을 업무 담당자로 제한하고 접속 기록 2년 보관</li><li>해마다 개인정보 보호 교육</li></ol><h2 id="privacy-7">제7조 개인정보 보호 책임자</h2><dl class="kv"><div><dt>책임자</dt><dd>기획운영부장 (가상)</dd></div><div><dt>담당 부서</dt><dd>기획예산팀 · 031-555-0110 · privacy@hangyeol.example</dd></div></dl><h2 id="privacy-8">제8조 바뀐 내용 알림</h2><p>이 방침은 2026년 6월 1일부터 시행합니다. 내용이 바뀌면 시행 7일 전에 공지사항으로 알립니다.</p></div>
        </div>
      </div>
      <div id="ppanel-terms" role="tabpanel" aria-labelledby="ptab-terms" hidden>
        
        <div class="policy">
          <nav class="policy_toc" aria-label="이용약관 목차"><p>목차</p><ol><li><a href="#terms-1">제1조 목적</a></li><li><a href="#terms-2">제2조 회원 가입과 탈퇴</a></li><li><a href="#terms-3">제3조 예약과 이용</a></li><li><a href="#terms-4">제4조 요금과 환불</a></li><li><a href="#terms-5">제5조 손해 배상</a></li></ol></nav>
          <div class="policy_doc"><h2 id="terms-1">제1조 목적</h2><p>이 약관은 기관이 누리집에서 제공하는 시설 · 장비 예약 서비스의 이용 조건 · 절차와, 기관과 회원의 권리 · 의무를 정합니다.</p><h2 id="terms-2">제2조 회원 가입과 탈퇴</h2><ol><li>회원 가입은 이 약관에 동의하고 신청서를 내면 이루어집니다.</li><li>회원은 언제든 마이페이지에서 탈퇴할 수 있습니다. 진행 중인 예약이 있으면 먼저 취소해야 합니다.</li></ol><h2 id="terms-3">제3조 예약과 이용</h2><ol><li>예약은 기관이 정한 기간 · 시간 안에서만 할 수 있습니다.</li><li>예약한 사람이 아닌 다른 사람에게 이용권을 넘길 수 없습니다.</li><li>이용 수칙을 어기면 이용을 멈추게 하고 다음 예약을 제한할 수 있습니다.</li></ol><h2 id="terms-4">제4조 요금과 환불</h2><p>요금 · 감면 · 환불은 <a href="${pageContext.request.contextPath}/jsp/sian_1/reserve/guide/guide.jsp">이용 안내</a>의 기준을 따릅니다.</p><h2 id="terms-5">제5조 손해 배상</h2><p>회원이 고의나 과실로 시설 · 장비를 망가뜨리면 수리에 드는 실비를 배상합니다.</p></div>
        </div>
      </div>
      <div id="ppanel-email" role="tabpanel" aria-labelledby="ptab-email" hidden>
        
        <div class="policy">
          <nav class="policy_toc" aria-label="이메일무단수집거부 목차"><p>목차</p><ol><li><a href="#email-1">제1조 이메일 주소 무단 수집 거부</a></li></ol></nav>
          <div class="policy_doc"><h2 id="email-1">제1조 이메일 주소 무단 수집 거부</h2><p>이 누리집에 실린 이메일 주소를 전자우편 수집 프로그램이나 그 밖의 기술로 무단으로 모으는 것을 거부합니다. 이를 어기면 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」에 따라 처벌받을 수 있습니다.</p></div>
        </div>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_1/include/footer.jsp" %>
</body>
</html>

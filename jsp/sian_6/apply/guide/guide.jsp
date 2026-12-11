<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 6 서브 · 수강 자격 · 선정 기준 — 머리(.sub_hero) · 옆 메뉴(.snb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_6/include/head.jsp" %>
  <title>수강 자격 · 선정 기준 | 한결 AI 교육센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_6/sub.css">
</head>
<body data-page="guide" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_6/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_hero">
      <div class="inner sub_hd">
        <div class="sub_txt">
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_6/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/apply/apply/applyForm.jsp">수강신청</a></li><li><span aria-current="page">수강 자격 · 선정 기준</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>수강 자격 · 선정 기준</h1>
          <p class="sub_desc">누가 신청할 수 있는지, 정원이 넘치면 어떻게 뽑는지 미리 확인하세요.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>

    <div class="inner sub_wrap">
      <div class="snb">
        <nav class="snb_box" aria-label="수강신청 메뉴">
          <p class="snb_tit" aria-hidden="true">수강신청</p>
          <ul class="snb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_6/apply/apply/applyForm.jsp">온라인 신청<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/apply/check/applyList.jsp">신청 확인 · 취소<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/apply/guide/guide.jsp" aria-current="page">수강 자격 · 선정 기준<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li></ul>
        </nav>
        <div class="snb_help">
          <p class="snb_htit">수강 상담</p>
          <a class="snb_tel txt_num" href="tel:031-555-0240">031-555-0240</a>
          <p>평일 09:00 – 21:00<br>토 09:00 – 13:00</p>
        </div>
      </div>
      <div class="sub_main">
        <section class="blk" aria-labelledby="g1">
          <h2 class="blk_tit" id="g1">신청 자격</h2>
          <div class="tbl_wrap"><table class="tbl">
            <caption class="blind">신청 자격: 구분, 대상, 수강료, 확인 방법</caption>
            <thead><tr><th scope="col">구분</th><th scope="col">대상</th><th scope="col">수강료</th><th scope="col">확인 방법</th></tr></thead>
            <tbody>
              <tr><th scope="row">한결시 거주</th><td class="ta_left">주민등록 주소가 한결시인 사람</td><td>무료</td><td class="ta_left">첫 수업 날 신분증</td></tr>
              <tr><th scope="row">재직 · 재학</th><td class="ta_left">한결시 안 회사 · 학교에 다니는 사람</td><td>무료</td><td class="ta_left">재직 · 재학 증명서 또는 사원증 · 학생증</td></tr>
              <tr><th scope="row">그 외</th><td class="ta_left">위에 해당하지 않는 사람 (정원의 10% 안에서)</td><td>3만 원</td><td class="ta_left">첫 수업 날 현장 결제</td></tr>
            </tbody>
          </table></div>
          <p class="frm_help mt_12">과정마다 나이 조건이 따로 있어요. 예) 어르신 교실 60세 이상, 청소년 캠프 중학생.</p>
        </section>
        <section class="blk" aria-labelledby="g2">
          <h2 class="blk_tit" id="g2">정원이 넘치면 이렇게 뽑아요</h2>
          <ol class="flow">
            <li><b class="txt_num">1</b><h3>우선 선정</h3><p>아래 우선 대상은 정원의 30%까지 먼저 뽑아요.</p></li>
            <li><b class="txt_num">2</b><h3>접수 순서</h3><p>남은 자리는 신청한 순서대로 채웁니다.</p></li>
            <li><b class="txt_num">3</b><h3>대기 순번</h3><p>정원이 차면 대기 번호를 드리고, 취소가 생기면 순서대로 연락해요.</p></li>
            <li><b class="txt_num">4</b><h3>결과 문자</h3><p>개강 5일 전까지 선정 · 대기 결과를 문자로 보내요.</p></li>
          </ol>
        </section>
        <section class="blk" aria-labelledby="g3">
          <h2 class="blk_tit" id="g3">우선 선정 대상</h2>
          <ul class="chk_list chk_cols">
            <li>장애인 · 국가유공자</li><li>기초생활수급자 · 차상위계층</li><li>한부모 가족</li><li>지난 학기 대기로 선정되지 못한 사람</li><li>이 센터 과정을 처음 듣는 60세 이상</li>
          </ul>
        </section>
        <section class="blk" aria-labelledby="g4">
          <h2 class="blk_tit" id="g4">수료 · 취소 규칙</h2>
          <dl class="kv kv_wide">
            <div><dt>수료</dt><dd>전체 수업의 80% 이상 출석 (증빙 있는 결석 1회는 출석 인정)</dd></div>
            <div><dt>신청 취소</dt><dd>개강 3일 전까지 <a href="${pageContext.request.contextPath}/jsp/sian_6/apply/check/applyList.jsp">신청 확인 · 취소</a>에서 직접 취소</dd></div>
            <div><dt>무단 결석</dt><dd>개강 후 연속 2회 결석하면 대기자에게 자리를 넘길 수 있어요.</dd></div>
            <div><dt>다음 학기 제한</dt><dd>취소 없이 한 번도 나오지 않으면 다음 학기 우선 선정에서 빠집니다.</dd></div>
          </dl>
        </section>
        <div class="cta_band"><p>자격과 규칙을 확인했나요?</p><a class="btn btn_pri" href="${pageContext.request.contextPath}/jsp/sian_6/apply/apply/applyForm.jsp">수강 신청하기 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></div>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_6/include/footer.jsp" %>
</body>
</html>

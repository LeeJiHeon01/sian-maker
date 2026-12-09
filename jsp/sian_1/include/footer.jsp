<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 1 푸터 — 흰 바탕 로고 롤링 띠(오른쪽 끝 둥근 재생/정지 버튼 하나) + 검정 푸터(왼쪽 이용 안내, 오른쪽 기관별 연락처 표).
     기관 · 연락처는 모두 가상. 롤링: js/common/core.js initOrgBanner --%>
<section class="org" aria-labelledby="org-tit">
  <h2 class="blind" id="org-tit">관련 기관</h2>
  <div class="org_vp">
    <ul class="org_track">
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><circle cx="14" cy="14" r="12" fill="none" stroke="#1d3a8a" stroke-width="2.2"/><circle cx="14" cy="14" r="6" fill="#1d3a8a"/></svg><span>한결시청</span></a></li>
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><path d="M4 7c4-2 7-2 10 1 3-3 6-3 10-1v14c-4-2-7-2-10 1-3-3-6-3-10-1z" fill="#0f7a5c"/></svg><span>한결시 평생학습관</span></a></li>
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><path d="M14 3l3.2 7 7.6.8-5.7 5.1 1.6 7.5L14 19.6l-6.7 3.8 1.6-7.5L3.2 10.8l7.6-.8z" fill="#d14b12"/></svg><span>한결청년센터</span></a></li>
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><path d="M4 7c4-2 7-2 10 1 3-3 6-3 10-1v14c-4-2-7-2-10 1-3-3-6-3-10-1z" fill="#6a3fb5"/></svg><span>한결시립도서관</span></a></li>
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><circle cx="14" cy="14" r="12" fill="none" stroke="#b51f3a" stroke-width="2.2"/><circle cx="14" cy="14" r="6" fill="#b51f3a"/></svg><span>한결문화재단</span></a></li>
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><path d="M14 3l3.2 7 7.6.8-5.7 5.1 1.6 7.5L14 19.6l-6.7 3.8 1.6-7.5L3.2 10.8l7.6-.8z" fill="#0b6fb8"/></svg><span>한결창업지원단</span></a></li>
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><path d="M14 24S3 17 3 10a5.5 5.5 0 0111-2 5.5 5.5 0 0111 2c0 7-11 14-11 14z" fill="#c2410c"/></svg><span>한결시 자원봉사센터</span></a></li>
    </ul>
  </div>
  <button class="org_btn" type="button" data-org="toggle" aria-label="자동 넘김 정지">
    <svg class="ic_pause" viewBox="0 0 18 18" aria-hidden="true"><path d="M6.5 4.5v9M11.5 4.5v9" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
    <svg class="ic_play" viewBox="0 0 18 18" aria-hidden="true"><path d="M6.5 4.5l7 4.5-7 4.5z" fill="currentColor"/></svg>
  </button>
</section>

<footer class="ft">
  <div class="inner ft_in">
    <div class="ft_side">
      <p class="ft_logo">
        <svg class="logo_mark" width="32" height="32" viewBox="0 0 36 36" aria-hidden="true">
          <rect width="36" height="36" rx="9" fill="#ffffff" fill-opacity=".12"/>
          <rect x="9" y="9" width="5" height="18" rx="2" fill="#ffffff"/>
          <rect x="22" y="9" width="5" height="18" rx="2" fill="#5b7cff"/>
          <rect x="9" y="15.5" width="18" height="5" rx="2" fill="#ffffff"/>
        </svg>
        한결시민지원원
      </p>
      <ul class="ft_links">
        <li><a class="is_bold" href="${pageContext.request.contextPath}/jsp/sian_1/help/policy/policy.jsp">개인정보처리방침</a></li>
        <li><a href="${pageContext.request.contextPath}/jsp/sian_1/help/policy/policy.jsp?tab=terms">이용약관</a></li>
        <li><a href="${pageContext.request.contextPath}/jsp/sian_1/help/policy/policy.jsp?tab=email">이메일무단수집거부</a></li>
        <li><a href="${pageContext.request.contextPath}/jsp/sian_1/help/sitemap/sitemap.jsp">사이트맵</a></li>
      </ul>
      <h2 class="ft_h">이용 안내</h2>
      <p class="ft_call"><span>대표전화</span><a class="txt_num" href="tel:031-555-0120">031-555-0120</a></p>
      <dl class="ft_dl">
        <div><dt>운영 시간</dt><dd>평일 09:00 ~ 18:00</dd></div>
        <div><dt>휴관일</dt><dd>주말 · 공휴일</dd></div>
        <div><dt>팩스</dt><dd class="txt_num">031-555-0129</dd></div>
        <div><dt>사업자등록번호</dt><dd class="txt_num">123-82-00000</dd></div>
      </dl>
      <a class="ft_way" href="${pageContext.request.contextPath}/jsp/sian_1/about/location/location.jsp">오시는 길 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
      <p class="ft_copy">© 2026 한결시민지원원. 화면 시안 — 기관명과 정보는 모두 가상입니다.</p>
    </div>
    <div class="ft_main">
      <table class="ft_tbl" role="table">
        <caption class="blind">창구별 연락처: 창구, 주소, 전화, 이메일</caption>
        <thead role="rowgroup"><tr role="row"><th scope="col" role="columnheader">창구</th><th scope="col" role="columnheader">주소</th><th scope="col" role="columnheader">전화</th><th scope="col" role="columnheader">이메일</th></tr></thead>
        <tbody role="rowgroup">
            <tr role="row"><th scope="row" role="rowheader">한결시민지원원 본원</th><td role="cell">한결시 중앙로 120 본관 3층</td><td class="txt_num" role="cell">031-555-0120</td><td role="cell">help@hangyeol.example</td></tr>
            <tr role="row"><th scope="row" role="rowheader">시설 예약 상담실</th><td role="cell">한결시 중앙로 120 본관 1층</td><td class="txt_num" role="cell">031-555-0131</td><td role="cell">reserve@hangyeol.example</td></tr>
            <tr role="row"><th scope="row" role="rowheader">장비 대여 창구</th><td role="cell">한결시 중앙로 120 별관 B1</td><td class="txt_num" role="cell">031-555-0142</td><td role="cell">rental@hangyeol.example</td></tr>
            <tr role="row"><th scope="row" role="rowheader">북부 분소</th><td role="cell">한결시 북문로 18, 2층</td><td class="txt_num" role="cell">031-555-0210</td><td role="cell">north@hangyeol.example</td></tr>
            <tr role="row"><th scope="row" role="rowheader">남부 분소</th><td role="cell">한결시 남산길 7, 복합센터 4층</td><td class="txt_num" role="cell">031-555-0320</td><td role="cell">south@hangyeol.example</td></tr>
        </tbody>
      </table>
    </div>
  </div>
</footer>

<button class="to_top" type="button" aria-label="맨 위로">
  <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M9 14V4M4.5 8.5L9 4l4.5 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
</button>

<%-- 시안 목록으로 돌아가기 (테스트용, 실제 사이트에는 넣지 않음 · 스타일 css/common/sian-tools.css) --%>
<nav class="sian_tool" aria-label="시안 확인 도구">
<a class="sian_back" href="${pageContext.request.contextPath}/jsp/index.jsp">
  <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
  시안 목록 <b>01</b>
</a>
</nav>

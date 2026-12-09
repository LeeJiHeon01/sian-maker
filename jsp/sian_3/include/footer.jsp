<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 3 푸터 — 알약 로고 칩 롤링(제목 옆 ‹ ▷ › 작은 버튼) + 검정 푸터(사이트맵 4열 + 아래 큰 워드마크).
     기관 · 정보는 모두 가상. 롤링: js/common/core.js initOrgBanner --%>
<section class="org" aria-labelledby="org-tit">
  <div class="inner org_in">
    <div class="org_head">
      <h2 class="org_tit" id="org-tit">함께하는 기관</h2>
      <div class="org_ctrl">
        <button type="button" data-org="prev" aria-label="이전 기관"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M10 3.5L5.5 8l4.5 4.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
        <button type="button" data-org="toggle" aria-label="자동 넘김 정지">
          <svg class="ic_pause" viewBox="0 0 16 16" aria-hidden="true"><path d="M5.5 4v8M10.5 4v8" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>
          <svg class="ic_play" viewBox="0 0 16 16" aria-hidden="true"><path d="M5.5 4l6 4-6 4z" fill="currentColor"/></svg>
        </button>
        <button type="button" data-org="next" aria-label="다음 기관"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M6 3.5L10.5 8 6 12.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
      </div>
    </div>
    <div class="org_vp">
      <ul class="org_track">
      <li><a href="#" data-soon><i aria-hidden="true">HB</i>한빛시청</a></li>
      <li><a href="#" data-soon><i aria-hidden="true">IP</i>한빛산업진흥원</a></li>
      <li><a href="#" data-soon><i aria-hidden="true">AI</i>한빛대학교 AI융합센터</a></li>
      <li><a href="#" data-soon><i aria-hidden="true">TP</i>한빛테크노파크</a></li>
      <li><a href="#" data-soon><i aria-hidden="true">CC</i>한빛상공회의소</a></li>
      <li><a href="#" data-soon><i aria-hidden="true">SA</i>중소기업 AI지원단</a></li>
      <li><a href="#" data-soon><i aria-hidden="true">DH</i>한빛데이터허브</a></li>
      </ul>
    </div>
  </div>
</section>

<footer class="ft">
  <div class="inner">
    <div class="ft_top">
      <p class="ft_lead">제조기업의 AI 전환,<br><em>필요한 만큼만</em> 함께합니다.</p>
      <nav class="ft_map" aria-label="사이트맵">
        <div>
          <h2>지원사업</h2>
          <ul class="ft_list">
            <li><a href="#finder">맞춤 사업 찾기</a></li>
            <li><a href="#notice">사업공고</a></li>
            <li><a href="#" data-soon>선정 결과</a></li>
          </ul>
        </div>
        <div>
          <h2>데이터 · 성과</h2>
          <ul class="ft_list">
            <li><a href="#datasets">데이터셋 카탈로그</a></li>
            <li><a href="#stories">도입 기업 이야기</a></li>
            <li><a href="#" data-soon>참여기업 목록</a></li>
          </ul>
        </div>
        <div>
          <h2>센터</h2>
          <ul class="ft_list">
            <li><a href="#" data-soon>센터 소개</a></li>
            <li><a href="#" data-soon>오시는 길</a></li>
          </ul>
        </div>
        <div>
          <h2>정책</h2>
          <ul class="ft_list">
            <li><a href="#" data-soon>이용약관</a></li>
            <li><a class="is_bold" href="#" data-soon>개인정보처리방침</a></li>
            <li><a href="#" data-soon>이메일무단수집거부</a></li>
          </ul>
        </div>
      </nav>
    </div>
    <div class="ft_btm">
      <address>(51234) 한빛시 산업로 48 한빛스마트혁신센터 3층 · 055-259-0000 · ax@hanbit.example</address>
      <p>© 2026 한빛AX혁신센터 · 화면 시안이며 기관명과 정보는 모두 가상입니다.</p>
    </div>
    <p class="ft_word" aria-hidden="true"><span></span></p>
  </div>
</footer>

<button class="to_top" type="button">
  <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M9 14V4M4.5 8.5L9 4l4.5 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
  <span class="blind">맨 위로</span>
</button>

<%-- 시안 목록으로 돌아가기 (테스트용, 실제 사이트에는 넣지 않음 · 스타일 css/common/sian-tools.css) --%>
<nav class="sian_tool" aria-label="시안 확인 도구">
<a class="sian_back" href="${pageContext.request.contextPath}/jsp/index.jsp">
  <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
  시안 목록 <b>03</b>
</a>
</nav>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 4 푸터 — 크림 바탕 협력기관 상자 카드(제목 옆 작은 ‹ ❚❚ ›) + 숲색 푸터(오른쪽 큰 새싹 장식, 소식 받기 폼).
     맨 위로 버튼은 화면 오른쪽 가장자리에 붙은 세로 탭. 기관 · 정보는 모두 가상. --%>
<section class="org" aria-labelledby="org-tit">
  <div class="inner">
    <div class="org_head">
      <h2 class="org_tit" id="org-tit">함께 키우는 곳</h2>
      <div class="org_ctrl">
        <button type="button" data-org="prev" aria-label="이전 기관"><svg viewBox="0 0 12 12" aria-hidden="true"><path d="M7.5 2.5L4 6l3.5 3.5" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
        <button type="button" data-org="toggle" aria-label="자동 넘김 정지">
          <svg class="ic_pause" viewBox="0 0 12 12" aria-hidden="true"><path d="M4 3v6M8 3v6" stroke="currentColor" stroke-width="1.6" stroke-linecap="round"/></svg>
          <svg class="ic_play" viewBox="0 0 12 12" aria-hidden="true"><path d="M4 2.5l5 3.5-5 3.5z" fill="currentColor"/></svg>
        </button>
        <button type="button" data-org="next" aria-label="다음 기관"><svg viewBox="0 0 12 12" aria-hidden="true"><path d="M4.5 2.5L8 6 4.5 9.5" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
      </div>
    </div>
    <div class="org_vp">
      <ul class="org_track">
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><path d="M6 22C6 12 12 6 22 6c0 10-6 16-16 16z" fill="#1f5c4a"/><path d="M6 22L15 13" stroke="#fff" stroke-width="1.6"/></svg><b>새봄시청</b><span>지자체</span></a></li>
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><circle cx="14" cy="14" r="6" fill="#b8461b"/><path d="M14 3v3M14 22v3M3 14h3M22 14h3M6.2 6.2l2.1 2.1M19.7 19.7l2.1 2.1M6.2 21.8l2.1-2.1M19.7 8.3l2.1-2.1" stroke="#b8461b" stroke-width="2" stroke-linecap="round"/></svg><b>새봄청년재단</b><span>청년 지원</span></a></li>
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><path d="M4 7c4-2 7-2 10 1 3-3 6-3 10-1v14c-4-2-7-2-10 1-3-3-6-3-10-1z" fill="#2c6e9b"/></svg><b>새봄대학교 창업지원단</b><span>대학</span></a></li>
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><circle cx="14" cy="14" r="10" fill="#6b4f9e"/><circle cx="14" cy="14" r="5.5" fill="none" stroke="#fff" stroke-width="1.8"/></svg><b>새봄신용보증재단</b><span>금융 지원</span></a></li>
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><path d="M14 4L4 12v12h20V12z" fill="#9a6b12"/><rect x="11" y="16" width="6" height="8" fill="#fff"/></svg><b>새봄 공유오피스 협의회</b><span>공간</span></a></li>
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><path d="M6 22C6 12 12 6 22 6c0 10-6 16-16 16z" fill="#1f7a4a"/><path d="M6 22L15 13" stroke="#fff" stroke-width="1.6"/></svg><b>새봄시 일자리센터</b><span>일자리</span></a></li>
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><circle cx="14" cy="14" r="6" fill="#b03a5b"/><path d="M14 3v3M14 22v3M3 14h3M22 14h3M6.2 6.2l2.1 2.1M19.7 19.7l2.1 2.1M6.2 21.8l2.1-2.1M19.7 8.3l2.1-2.1" stroke="#b03a5b" stroke-width="2" stroke-linecap="round"/></svg><b>새봄로컬크리에이터</b><span>지역 상권</span></a></li>
      </ul>
    </div>
  </div>
</section>

<footer class="ft">
  <svg class="ft_deco" viewBox="0 0 240 240" aria-hidden="true">
    <path d="M120 230V120" stroke="currentColor" stroke-width="10" stroke-linecap="round"/>
    <path d="M120 140c0-50 30-80 80-80 0 50-30 80-80 80zM120 170c0-40-30-60-70-60 0 40 30 60 70 60z" fill="currentColor"/>
    <circle cx="200" cy="30" r="22" fill="currentColor"/>
  </svg>
  <div class="inner">
    <div class="ft_top">
      <div class="ft_brand">
        <p class="logo">
          <svg class="logo_mark" viewBox="0 0 38 38" aria-hidden="true"><path d="M19 3L4 15v20h30V15z" fill="#fbf6ee"/><path d="M19 31V19" stroke="#1f5c4a" stroke-width="2.4" stroke-linecap="round"/><path d="M19 22c0-5 3-8 8-8 0 5-3 8-8 8zM19 25c0-4-3-6-7-6 0 4 3 6 7 6z" fill="#f5c04a"/><circle cx="29" cy="7" r="3.5" fill="#e0673a"/></svg>
          <span class="logo_name">새봄창업타운</span>
        </p>
        <dl class="ft_dl">
          <div><dt>주소</dt><dd>(41234) 새봄시 북구 노원로 262</dd></div>
          <div><dt>문의</dt><dd><a class="txt_num" href="tel:053-000-4000">053-000-4000</a> · hello@saebom.example</dd></div>
          <div><dt>운영</dt><dd>평일 09:00 – 18:00 상담 · 입주사 24시간 출입</dd></div>
        </dl>
      </div>
      <form class="ft_news" id="news-form" novalidate>
        <h2>오픈 소식 받기</h2>
        <p>입주 설명회 · 모집 일정이 나오면 가장 먼저 알려 드려요.</p>
        <div class="news_fm">
          <label class="blind" for="news-email">이메일</label>
          <input id="news-email" type="email" placeholder="이메일 주소" autocomplete="email">
          <button type="submit">구독</button>
        </div>
      </form>
    </div>
    <div class="ft_btm">
      <ul class="ft_links">
        <li><a href="#" data-soon>이용약관</a></li>
        <li><a class="is_bold" href="#" data-soon>개인정보처리방침</a></li>
        <li><a href="#" data-soon>오시는 길</a></li>
      </ul>
      <p>© 2026 새봄창업타운 · 화면 시안이며 기관명과 정보는 모두 가상입니다.</p>
    </div>
  </div>
</footer>

<button class="to_top" type="button">
  <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 19V6M6.5 11.5L12 6l5.5 5.5" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"/></svg>
  <span>TOP</span><span class="blind"> 맨 위로</span>
</button>
<%@ include file="/jsp/sian_4/include/consult-modal.jsp" %>

<%-- 시안 목록으로 돌아가기 (테스트용, 실제 사이트에는 넣지 않음 · 스타일 css/common/sian-tools.css) --%>
<nav class="sian_tool" aria-label="시안 확인 도구">
<a class="sian_back" href="${pageContext.request.contextPath}/jsp/index.jsp">
  <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
  시안 목록 <b>04</b>
</a>
</nav>

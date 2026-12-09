<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 공통 푸터: 관련기관 롤링 배너(이전 · 정지 · 다음, common.js initOrgBanner) + 어두운 푸터 + 맨 위로 버튼.
     관련기관은 모두 가상 기관이므로 링크는 data-soon 처리. --%>
<section class="org-banner" aria-labelledby="org-banner-title">
  <div class="container org-banner__inner">
    <h2 class="org-banner__title" id="org-banner-title">관련 기관</h2>
    <div class="org-banner__viewport">
      <ul class="org-banner__track">
        <li><a href="#" data-soon><span class="org-mark org-mark--a" aria-hidden="true">시</span>한결시청</a></li>
        <li><a href="#" data-soon><span class="org-mark org-mark--b" aria-hidden="true">평</span>한결시 평생학습관</a></li>
        <li><a href="#" data-soon><span class="org-mark org-mark--c" aria-hidden="true">청</span>한결청년센터</a></li>
        <li><a href="#" data-soon><span class="org-mark org-mark--d" aria-hidden="true">도</span>한결시립도서관</a></li>
        <li><a href="#" data-soon><span class="org-mark org-mark--e" aria-hidden="true">문</span>한결문화재단</a></li>
        <li><a href="#" data-soon><span class="org-mark org-mark--f" aria-hidden="true">창</span>한결창업지원단</a></li>
        <li><a href="#" data-soon><span class="org-mark org-mark--g" aria-hidden="true">봉</span>한결시 자원봉사센터</a></li>
      </ul>
    </div>
    <div class="org-banner__controls">
      <button class="round-btn" type="button" data-org="prev" aria-label="이전 기관">
        <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
      </button>
      <button class="round-btn" type="button" data-org="toggle" aria-label="자동 넘김 정지">
        <svg class="icon-pause" viewBox="0 0 18 18" aria-hidden="true"><path d="M6.5 4.5v9M11.5 4.5v9" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>
        <svg class="icon-play" viewBox="0 0 18 18" aria-hidden="true"><path d="M6.5 4.5l7 4.5-7 4.5z" fill="currentColor"/></svg>
      </button>
      <button class="round-btn" type="button" data-org="next" aria-label="다음 기관">
        <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
      </button>
    </div>
  </div>
</section>

<footer class="site-footer">
  <div class="container">
    <div class="site-footer__top">
      <p class="site-footer__logo">
        <svg class="site-logo__mark" width="36" height="36" viewBox="0 0 36 36" aria-hidden="true">
          <rect width="36" height="36" rx="9" fill="#ffffff" fill-opacity=".1"/>
          <rect x="9" y="9" width="5" height="18" rx="2" fill="#ffffff"/>
          <rect x="22" y="9" width="5" height="18" rx="2" fill="#2251ff"/>
          <rect x="9" y="15.5" width="18" height="5" rx="2" fill="#ffffff"/>
          <circle cx="27.5" cy="8.5" r="3" fill="#3fd0ff"/>
        </svg>
        <span class="site-logo__text">
          <span class="site-logo__name">한결시민지원원</span>
          <span class="site-logo__en">Hangyeol Citizen Support Center</span>
        </span>
      </p>
      <ul class="site-footer__links">
        <li><a href="#" data-soon>이용약관</a></li>
        <li><a class="is-strong" href="#" data-soon>개인정보처리방침</a></li>
        <li><a href="#" data-soon>이메일무단수집거부</a></li>
        <li><a href="#" data-soon>오시는 길</a></li>
      </ul>
    </div>
    <div class="site-footer__body">
      <div>
        <address class="site-footer__info">
          <p><span>(12345) 한결시 중앙로 120, 한결시민지원원 본관</span><span>사업자등록번호 123-82-00000</span></p>
          <p><span>팩스 031-555-0129</span><span>이메일 help@hangyeol.example</span></p>
        </address>
        <p class="site-footer__copy">© 2026 한결시민지원원. 이 사이트는 화면 시안이며 기관명과 정보는 모두 가상입니다.</p>
      </div>
      <div class="site-footer__call">
        <p>대표전화</p>
        <a class="num" href="tel:031-555-0120">031-555-0120</a>
        <small>평일 09:00 – 18:00 (점심 12:00 – 13:00)</small>
      </div>
    </div>
  </div>
</footer>

<button class="to-top" type="button" aria-label="맨 위로 이동">
  <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M9 14V4M4.5 8.5L9 4l4.5 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
  TOP
</button>

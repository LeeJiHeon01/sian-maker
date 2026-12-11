<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 6 푸터 — 짙은 초록 띠(왼쪽 제목 + 이전 · 정지 · 다음, 오른쪽 흰 로고 상자 롤링) + 밝은 푸터(SNS 원형 버튼, 정보 한 덩어리).
     관련기관은 모두 가상. 롤링: js/common/core.js initOrgBanner --%>
<section class="org" aria-labelledby="org-tit">
  <div class="org_head">
    <h2 class="org_tit" id="org-tit">관련 기관<br>· 협력 기관</h2>
    <div class="org_ctrl">
      <button type="button" data-org="prev" aria-label="이전 기관">
        <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
      </button>
      <button type="button" data-org="toggle" aria-label="자동 넘김 정지">
        <svg class="ic_pause" viewBox="0 0 18 18" aria-hidden="true"><path d="M6.5 4.5v9M11.5 4.5v9" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>
        <svg class="ic_play" viewBox="0 0 18 18" aria-hidden="true"><path d="M6.5 4.5l7 4.5-7 4.5z" fill="currentColor"/></svg>
      </button>
      <button type="button" data-org="next" aria-label="다음 기관">
        <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
      </button>
    </div>
  </div>
  <div class="org_vp">
    <ul class="org_track">
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><rect x="3" y="3" width="10" height="10" rx="2" fill="#2f6fd6"/><rect x="15" y="15" width="10" height="10" rx="2" fill="#2f6fd6" fill-opacity=".45"/></svg><span>한결시청</span></a></li>
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><circle cx="10" cy="14" r="7" fill="#0f8a7a"/><circle cx="19" cy="14" r="7" fill="#0f8a7a" fill-opacity=".45"/></svg><span>한결시 평생학습관</span></a></li>
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><path d="M14 3l11 20H3z" fill="#d9621c"/><path d="M14 11l5 9H9z" fill="#fff"/></svg><span>한결시립도서관</span></a></li>
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><rect x="3" y="3" width="10" height="10" rx="2" fill="#12805c"/><rect x="15" y="15" width="10" height="10" rx="2" fill="#12805c" fill-opacity=".45"/></svg><span>한결 디지털배움터</span></a></li>
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><circle cx="10" cy="14" r="7" fill="#6a52c9"/><circle cx="19" cy="14" r="7" fill="#6a52c9" fill-opacity=".45"/></svg><span>한결청년센터</span></a></li>
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><path d="M14 3l11 20H3z" fill="#b8456e"/><path d="M14 11l5 9H9z" fill="#fff"/></svg><span>한결시 노인복지관</span></a></li>
        <li><a href="#" data-soon><svg viewBox="0 0 28 28" aria-hidden="true"><rect x="3" y="3" width="10" height="10" rx="2" fill="#6b4a1e"/><rect x="15" y="15" width="10" height="10" rx="2" fill="#6b4a1e" fill-opacity=".45"/></svg><span>한결교육지원청</span></a></li>
    </ul>
  </div>
</section>

<footer class="ft">
  <div class="ft_in">
    <div class="ft_top">
      <p class="ft_logo">
        <svg class="logo_mark" width="36" height="36" viewBox="0 0 36 36" aria-hidden="true">
          <rect class="logo_bg" width="36" height="36" rx="11"/>
          <path class="logo_line" d="M11 24.5L18 12l7 12.5" fill="none" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round"/>
          <circle class="logo_dot" cx="18" cy="12" r="3.4"/>
          <circle class="logo_dot" cx="11" cy="24.5" r="3"/>
          <circle class="logo_sun" cx="25" cy="24.5" r="3"/>
        </svg>
        한결 AI 교육센터
      </p>
      <ul class="ft_sns" aria-label="공식 SNS">
          <li><a href="#" data-soon aria-label="유튜브 (새 창)"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 8.5c0-1.4 1-2.5 2.4-2.6C8 5.8 10 5.7 12 5.7s4 .1 5.6.2c1.4.1 2.4 1.2 2.4 2.6v7c0 1.4-1 2.5-2.4 2.6-1.6.1-3.6.2-5.6.2s-4-.1-5.6-.2C5 18 4 16.9 4 15.5z" fill="currentColor"/><path d="M10.3 9.3v5.4l4.6-2.7z" fill="#fff"/></svg></a></li>
          <li><a href="#" data-soon aria-label="블로그 (새 창)"><svg viewBox="0 0 24 24" aria-hidden="true"><rect x="4" y="5" width="16" height="12" rx="3" fill="currentColor"/><path d="M9 17l3 3 3-3" fill="currentColor"/><text x="12" y="14" font-size="7" font-weight="800" text-anchor="middle" fill="#fff" font-family="sans-serif">b</text></svg></a></li>
          <li><a href="#" data-soon aria-label="인스타그램 (새 창)"><svg viewBox="0 0 24 24" aria-hidden="true"><rect x="4.5" y="4.5" width="15" height="15" rx="4.5" fill="none" stroke="currentColor" stroke-width="2"/><circle cx="12" cy="12" r="3.4" fill="none" stroke="currentColor" stroke-width="2"/><circle cx="16.6" cy="7.4" r="1.1" fill="currentColor"/></svg></a></li>
          <li><a href="#" data-soon aria-label="카카오톡 채널 (새 창)"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 5c-4.4 0-8 2.8-8 6.3 0 2.2 1.5 4.2 3.7 5.3l-.8 3 3.4-2.2c.6.1 1.1.1 1.7.1 4.4 0 8-2.8 8-6.2S16.4 5 12 5z" fill="currentColor"/></svg></a></li>
      </ul>
    </div>
    <ul class="ft_links">
      <li><a href="${pageContext.request.contextPath}/jsp/sian_6/help/policy/policy.jsp?tab=terms">이용약관</a></li>
      <li><a class="is_bold" href="${pageContext.request.contextPath}/jsp/sian_6/help/policy/policy.jsp">개인정보처리방침</a></li>
      <li><a href="${pageContext.request.contextPath}/jsp/sian_6/help/policy/policy.jsp?tab=cctv">영상정보처리기기 운영방침</a></li>
      <li><a href="${pageContext.request.contextPath}/jsp/sian_6/about/location/location.jsp">교육장 · 오시는 길</a></li>
      <li><a href="${pageContext.request.contextPath}/jsp/sian_6/help/sitemap/sitemap.jsp">사이트맵</a></li>
    </ul>
    <address class="ft_info">
      <span>(12345) 한결시 배움로 45, 한결시 평생학습관 3–4층</span>
      <span>운영 한결시 평생교육과</span>
      <span>수강 상담 <a class="txt_num" href="tel:031-555-0240">031-555-0240</a> (평일 09:00 – 21:00 · 토 09:00 – 13:00)</span>
      <span>팩스 031-555-0249</span>
      <span>이메일 ai-edu@hangyeol.example</span>
    </address>
    <p class="ft_copy">© 2026 한결 AI 교육센터. 이 사이트는 화면 시안이며 기관명과 정보는 모두 가상입니다.</p>
  </div>
</footer>

<button class="to_top" type="button">
  <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M9 14V4M4.5 8.5L9 4l4.5 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
  <span class="blind">맨 위로 </span>TOP
</button>

<%-- 시안 목록으로 돌아가기 (테스트용, 실제 사이트에는 넣지 않음 · 스타일 css/common/sian-tools.css) --%>
<nav class="sian_tool" aria-label="시안 확인 도구">
<a class="sian_back" href="${pageContext.request.contextPath}/jsp/index.jsp">
  <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
  시안 목록 <b>06</b>
</a>
</nav>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 11 푸터 — 협력기관 띠: 흰 로고 칸 롤링 + 오른쪽 끝 네모 버튼 묶음(이전 · 정지 · 다음, core.js initOrgBanner)
     푸터: 밝은 회색. 위 줄 정책 링크(개인정보처리방침 굵게) → 아래 기관 정보 + 네모 SNS + 관련 사이트 선택.
     맨 위로 = 네모 "TOP". 기관 · 연락처는 모두 가상. 관련 사이트 이동: js/sian_11/ui.js --%>
<section class="org" aria-labelledby="org-tit">
  <div class="inner org_in">
    <h2 class="org_tit" id="org-tit">협력기관</h2>
    <div class="org_vp">
      <ul class="org_track">
        <li><a class="org_item" href="#" data-soon><span class="org_ic is_c1" aria-hidden="true"></span>온누리시 일자리정책과</a></li>
        <li><a class="org_item" href="#" data-soon><span class="org_ic is_c2" aria-hidden="true"></span>온누리 중소기업지원단</a></li>
        <li><a class="org_item" href="#" data-soon><span class="org_ic is_c3" aria-hidden="true"></span>청년고용정보원</a></li>
        <li><a class="org_item" href="#" data-soon><span class="org_ic is_c4" aria-hidden="true"></span>온누리장학재단</a></li>
        <li><a class="org_item" href="#" data-soon><span class="org_ic is_c5" aria-hidden="true"></span>온누리창업진흥원</a></li>
        <li><a class="org_item" href="#" data-soon><span class="org_ic is_c1" aria-hidden="true"></span>온누리 서민금융상담센터</a></li>
      </ul>
    </div>
    <div class="org_ctrl">
      <button class="org_btn" type="button" data-org="prev" aria-label="이전 기관">
        <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M10 3.5L5.5 8l4.5 4.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
      </button>
      <button class="org_btn org_tg" type="button" data-org="toggle" aria-label="자동 넘김 정지">
        <svg class="ic_pause" viewBox="0 0 16 16" aria-hidden="true"><path d="M5.5 3.5v9M10.5 3.5v9" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
        <svg class="ic_play" viewBox="0 0 16 16" aria-hidden="true"><path d="M5 3.2v9.6L12.5 8z" fill="currentColor"/></svg>
      </button>
      <button class="org_btn" type="button" data-org="next" aria-label="다음 기관">
        <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M6 3.5L10.5 8 6 12.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
      </button>
    </div>
  </div>
</section>

<footer class="ft">
  <div class="ft_bar">
    <div class="inner ft_bar_in">
      <ul class="ft_links">
        <li><a class="is_key" href="#" data-soon>개인정보처리방침</a></li>
        <li><a href="#" data-soon>이용약관</a></li>
        <li><a href="#" data-soon>이메일무단수집거부</a></li>
        <li><a href="#" data-soon>오시는 길</a></li>
      </ul>
      <form class="ft_go" data-site-go>
        <label class="blind" for="ft-site">관련 사이트 선택</label>
        <select class="ft_sel" id="ft-site">
          <option value="">관련 사이트 바로가기</option>
          <option>온누리시청</option>
          <option>온누리 청년 일자리 포털</option>
          <option>온누리 청년 주거 안내</option>
          <option>온누리시 평생학습관</option>
        </select>
        <button class="ft_gobtn" type="submit">이동</button>
      </form>
    </div>
  </div>
  <div class="inner ft_main">
    <div class="ft_info">
      <p class="ft_name">온누리청년정책센터</p>
      <dl class="ft_dl">
        <div><dt>주소</dt><dd>(41920) 온누리시 중구 청년대로 120, 온누리청년허브 3층</dd></div>
        <div><dt>대표전화</dt><dd class="txt_num">1577-0000</dd></div>
        <div><dt>팩스</dt><dd class="txt_num">053-000-1201</dd></div>
        <div><dt>이메일</dt><dd>youth@onnuri.example</dd></div>
        <div><dt>운영</dt><dd>평일 09:00–18:00 · 청년공간 평일 22시, 토 18시까지</dd></div>
      </dl>
      <p class="ft_copy">Copyright © 2026 온누리청년정책센터. 이 화면은 시안이며 기관명과 정보는 모두 가상입니다.</p>
    </div>
    <ul class="sns" aria-label="센터 SNS">
      <li><a class="sns_btn" href="#" data-soon>
        <svg viewBox="0 0 24 24" aria-hidden="true"><rect x="4" y="4" width="16" height="16" rx="4.5" fill="none" stroke="currentColor" stroke-width="1.8"/><circle cx="12" cy="12" r="3.6" fill="none" stroke="currentColor" stroke-width="1.8"/><circle cx="16.8" cy="7.2" r="1.1" fill="currentColor"/></svg>
        <span>인스타그램</span></a></li>
      <li><a class="sns_btn" href="#" data-soon>
        <svg viewBox="0 0 24 24" aria-hidden="true"><rect x="3" y="6" width="18" height="12" rx="3.5" fill="none" stroke="currentColor" stroke-width="1.8"/><path d="M10.5 9.5v5l4.2-2.5z" fill="currentColor"/></svg>
        <span>유튜브</span></a></li>
      <li><a class="sns_btn" href="#" data-soon>
        <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M5 4.5h9.5L19 9v10.5H5z" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round"/><path d="M8.5 11h7M8.5 14.5h5" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>
        <span>블로그</span></a></li>
    </ul>
  </div>
</footer>

<button class="to_top" type="button"><span class="blind">맨 위로 </span>TOP</button>

<%-- 시안 목록으로 돌아가기 (테스트용, 실제 사이트에는 넣지 않음 · 스타일 css/common/sian-tools.css) --%>
<nav class="sian_tool" aria-label="시안 확인 도구">
<a class="sian_back" href="${pageContext.request.contextPath}/jsp/index.jsp">
  <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
  시안 목록 <b>11</b>
</a>
</nav>

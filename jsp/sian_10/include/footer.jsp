<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 10 푸터 — 롤링 배너 대신 "자주 찾는 기관" 글자 링크 줄 + 관련 사이트 고르기(선택 → 이동),
     짙은 청록 푸터(왼쪽 재단 정보, 오른쪽 상담 창구 3칸), 맨 위로 버튼은 읽은 만큼 차오르는 고리.
     기관 · 연락처는 모두 가상. 관련 사이트 이동 · 고리: js/sian_10/ui.js --%>
<section class="org" data-org-static aria-labelledby="org-tit">
  <div class="inner org_in">
    <h2 class="org_tit" id="org-tit">자주 찾는 기관</h2>
    <ul class="org_links">
      <li><a href="#" data-soon>누리시청</a></li>
      <li><a href="#" data-soon>누리 소상공인지원센터</a></li>
      <li><a href="#" data-soon>누리신용보증재단</a></li>
      <li><a href="#" data-soon>누리전통시장 상인회</a></li>
      <li><a href="#" data-soon>누리시 일자리센터</a></li>
    </ul>
    <form class="org_go" data-site-go>
      <label class="blind" for="site-sel">관련 사이트 선택</label>
      <select class="org_sel" id="site-sel">
        <option value="">관련 사이트</option>
        <option>누리장터 (온라인 판로)</option>
        <option>누리사랑상품권</option>
        <option>누리시 청년창업 포털</option>
        <option>누리시 문화관광</option>
      </select>
      <button class="org_btn" type="submit">이동</button>
    </form>
  </div>
</section>

<footer class="ft">
  <div class="inner">
    <div class="ft_top">
      <div class="ft_co">
        <p class="ft_logo">
          <svg class="logo_mark" viewBox="0 0 40 40" aria-hidden="true">
            <rect width="40" height="40" rx="9" fill="#ffffff" fill-opacity=".1"/>
            <path d="M20 8.5a7.5 7.5 0 00-7.5 7.5c0 5.6 7.5 14 7.5 14s7.5-8.4 7.5-14A7.5 7.5 0 0020 8.5z" fill="#f6b44a"/>
            <circle cx="20" cy="16" r="2.8" fill="#06343a"/>
          </svg>
          누리시상권활성화재단
        </p>
        <dl class="ft_dl">
          <div><dt>주소</dt><dd>(34512) 누리시 중앙로 77, 누리상생센터 4층</dd></div>
          <div><dt>대표자</dt><dd>이사장 박은솔</dd></div>
          <div><dt>고유번호</dt><dd class="txt_num">305-82-00000</dd></div>
          <div><dt>이메일</dt><dd>golmok@nuri.example</dd></div>
        </dl>
      </div>
      <ul class="ft_desk" aria-label="상담 창구">
        <li>
          <small>전화 상담</small>
          <a class="ft_big txt_num" href="tel:1588-0000">1588-0000</a>
          <span>평일 09:00 – 18:00 (점심 12–13시)</span>
        </li>
        <li>
          <small>메신저 상담</small>
          <a class="ft_big" href="#" data-soon>누리골목 채널</a>
          <span>평일 밤 9시까지 · 사진 첨부 가능</span>
        </li>
        <li>
          <small>방문 상담</small>
          <a class="ft_big" href="#" data-soon>상생센터 4층</a>
          <span>누리역 3번 출구 도보 4분 · 예약 우선</span>
        </li>
      </ul>
    </div>
    <div class="ft_btm">
      <ul class="ft_links">
        <li><a class="is_bold" href="#" data-soon>개인정보처리방침</a></li>
        <li><a href="#" data-soon>이용약관</a></li>
        <li><a href="#" data-soon>위치기반서비스 이용약관</a></li>
        <li><a href="#" data-soon>저작권 정책</a></li>
      </ul>
      <p class="ft_copy">© 2026 누리시상권활성화재단 · 화면 시안이며 기관명과 정보는 모두 가상입니다.</p>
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
  시안 목록 <b>10</b>
</a>
</nav>

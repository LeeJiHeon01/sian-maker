<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 13 푸터 — 관련기관: 왼쪽 제목, 오른쪽 두 줄 로고 띠(위 줄은 왼쪽으로, 아래 줄은 오른쪽으로 흐름) + 둥근 네모 정지 버튼 하나.
     (data-org-static: core.js 롤링 대신 UI.initOrgFlow — CSS 흐름 + 정지)
     푸터: 밝은 블루그레이. 위 사이트맵 6열, 가운데 상담 창구 줄, 아래 정책 링크 · 주소. 맨 위로 = "위로" 글자 붙은 알약.
     기관 · 연락처는 모두 가상. --%>
<section class="org" data-org-static aria-labelledby="org-tit">
  <div class="inner org_in">
    <h2 class="org_tit" id="org-tit">관련기관</h2>
    <div class="org_vp" data-org-flow>
      <div class="org_row" data-org-row="0"></div>
      <div class="org_row is_rev" data-org-row="1"></div>
    </div>
    <button class="org_btn" type="button" data-org-toggle aria-label="관련기관 흐름 정지" aria-pressed="false">
      <svg class="ic_pause" viewBox="0 0 18 18" aria-hidden="true"><path d="M6.5 4.5v9M11.5 4.5v9" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
      <svg class="ic_play" viewBox="0 0 18 18" aria-hidden="true"><path d="M6 4v10l8-5z" fill="currentColor"/></svg>
    </button>
  </div>
</section>

<footer class="ft">
  <div class="inner">
    <div class="ft_top">
      <div class="ft_brand">
        <p class="ft_name">한빛시 청년창업지원센터</p>
        <p class="ft_desc">만 39세 이하 예비 · 초기 창업자의 사업화 자금, 입주 공간, 창업 교육을 지원합니다.</p>
      </div>
      <nav class="ft_map" aria-label="사이트맵">
        <div class="ft_col"><p class="ft_mtit">센터소개</p><ul><li><a href="#" data-soon>인사말</a></li><li><a href="#" data-soon>시설 안내</a></li><li><a href="#" data-soon>오시는 길</a></li></ul></div>
        <div class="ft_col"><p class="ft_mtit">지원사업</p><ul><li><a href="#biz">사업 공고</a></li><li><a href="#" data-soon>사업 신청</a></li></ul></div>
        <div class="ft_col"><p class="ft_mtit">교육·행사</p><ul><li><a href="#edu">교육과정</a></li><li><a href="#news">행사 일정</a></li></ul></div>
        <div class="ft_col"><p class="ft_mtit">공간예약</p><ul><li><a href="#rsv">회의실 예약</a></li><li><a href="#rsv">스튜디오 예약</a></li></ul></div>
        <div class="ft_col"><p class="ft_mtit">커뮤니티</p><ul><li><a href="#news">공지사항</a></li><li><a href="#news">자료실</a></li><li><a href="#" data-soon>FAQ</a></li><li><a href="#" data-soon>1:1 문의</a></li></ul></div>
        <div class="ft_col"><p class="ft_mtit">마이페이지</p><ul><li><a href="#" data-soon>신청 내역</a></li><li><a href="#" data-soon>예약 내역</a></li><li><a href="#" data-soon>정보 수정</a></li></ul></div>
      </nav>
    </div>

    <dl class="ft_desk">
      <div><dt>창업 상담</dt><dd><a class="txt_num" href="tel:042-719-3500">042-719-3500</a></dd></div>
      <div><dt>공간 예약</dt><dd><a class="txt_num" href="tel:042-719-3520">042-719-3520</a></dd></div>
      <div><dt>교육 · 행사</dt><dd><a class="txt_num" href="tel:042-719-3540">042-719-3540</a></dd></div>
      <div class="ft_hour"><dt>운영 시간</dt><dd>평일 09:00–18:00 · 공간은 평일 21시, 토요일 17시까지</dd></div>
    </dl>

    <div class="ft_btm">
      <ul class="ft_links">
        <li><a class="is_key" href="#" data-soon>개인정보처리방침</a></li>
        <li><a href="#" data-soon>이용약관</a></li>
        <li><a href="#" data-soon>이메일무단수집거부</a></li>
        <li><a href="#" data-soon>사이트맵</a></li>
      </ul>
      <address class="ft_addr">(34120) 한빛시 중구 창업로 45, 한빛청년창업타운 1–5층 · 팩스 042-719-3599 · startup@hanbit.example</address>
      <p class="ft_copy">© 2026 Hanbit Youth Startup Center. 화면 시안이며 기관명과 정보는 모두 가상입니다.</p>
    </div>
  </div>
</footer>

<button class="to_top" type="button">
  <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M9 14.5V3.5M4 8.5l5-5 5 5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
  <span><span class="blind">맨 </span>위로</span>
</button>

<%-- 시안 목록으로 돌아가기 (테스트용, 실제 사이트에는 넣지 않음 · 스타일 css/common/sian-tools.css) --%>
<nav class="sian_tool" aria-label="시안 확인 도구">
<a class="sian_back" href="${pageContext.request.contextPath}/jsp/index.jsp">
  <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
  시안 목록 <b>13</b>
</a>
</nav>

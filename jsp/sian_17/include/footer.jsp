<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 17 바닥: 오른쪽 빠른 메뉴(C8, PC만 · 찜 · 최근 본 · 맨 위로) + 푸터(C6 법정 표시 · C7 링크 · SNS)
     "회신 대기" · "임시값" · "연결 주소 필요"는 화면설계서 ver3.0 표기 그대로 --%>
<div class="quick_wrap">
  <div class="qpanel" id="qp_fav" role="dialog" aria-labelledby="qp_fav_t" data-state="closed" hidden>
    <div class="qpanel_top">
      <strong id="qp_fav_t">이 기기에서 찜한 매물</strong>
      <button class="btn-icon qcard_x" type="button" data-qclose aria-label="찜한 매물 닫기"><i class="bx bx-x" aria-hidden="true"></i></button>
    </div>
    <div class="qpanel_body" id="qp_fav_list"></div>
    <p class="qpanel_note">로그인 없이 이 기기에 저장 · 다른 기기와는 공유되지 않습니다.</p>
  </div>
  <div class="qpanel" id="qp_recent" role="dialog" aria-labelledby="qp_recent_t" data-state="closed" hidden>
    <div class="qpanel_top">
      <strong id="qp_recent_t">이 기기에서 최근 본 매물</strong>
      <button class="btn-icon qcard_x" type="button" data-qclose aria-label="최근 본 매물 닫기"><i class="bx bx-x" aria-hidden="true"></i></button>
    </div>
    <div class="qpanel_body" id="qp_recent_list"></div>
    <p class="qpanel_note">로그인 없이 이 기기에 저장 · 최대 20건</p>
  </div>
  <nav class="quick_rail" aria-label="빠른 메뉴">
    <button class="quick_btn" type="button" aria-expanded="false" aria-controls="qp_fav"><i class="bx bx-heart" aria-hidden="true"></i>찜<span class="quick_num txt_num" data-fav-count></span></button>
    <button class="quick_btn" type="button" aria-expanded="false" aria-controls="qp_recent"><i class="bx bx-time-five" aria-hidden="true"></i>최근 본<span class="quick_num txt_num" data-recent-count>3</span></button>
    <a class="quick_btn top_btn" href="#main" data-top><i class="bx bx-up-arrow-alt" aria-hidden="true"></i><span class="sr_only">맨 위로 </span>TOP</a>
  </nav>
</div>

<footer class="footer_wrap">
  <div class="foot_links">
    <div class="inner">
      <ul>
        <li><a href="${pageContext.request.contextPath}/jsp/sian_17/about/intro/about.jsp#terms">이용약관</a></li>
        <li><a href="${pageContext.request.contextPath}/jsp/sian_17/about/intro/about.jsp#privacy"><strong>개인정보처리방침</strong></a></li>
        <li><a href="${pageContext.request.contextPath}/jsp/sian_17/about/intro/about.jsp#partner">제휴 · 광고 문의</a></li>
        <li><a href="${pageContext.request.contextPath}/jsp/sian_17/about/intro/about.jsp">상권닥터 소개</a></li>
        <li><a href="${pageContext.request.contextPath}/jsp/sian_17/about/intro/about.jsp#faq">자주 묻는 질문</a></li>
      </ul>
    </div>
  </div>
  <div class="inner foot_in">
    <div class="foot_left">
      <p class="foot_logo"><img src="${pageContext.request.contextPath}/img/sian_17/logo-symbol.png" alt="" width="40" height="40">상권닥터</p>
      <p class="foot_tel"><small>대표 전화</small><a href="tel:053-269-5699">053-269-5699</a></p>
    </div>
    <div class="foot_right">
      <dl class="foot_info">
        <div><dt>상호</dt><dd>상권닥터</dd></div>
        <div><dt>대표자</dt><dd><em class="wait_txt">회신 대기</em></dd></div>
        <div><dt>사업자등록번호</dt><dd class="txt_num">XXX-XX-XXXXX (임시값)</dd></div>
        <div class="foot_broker"><dt>중개사무소 등록번호</dt><dd><em class="wait_txt">회신 대기</em></dd></div>
        <div><dt>주소</dt><dd>대구광역시 중구 동성로 XXX (임시값)</dd></div>
        <div><dt>대표전화</dt><dd class="txt_num">053-269-5699</dd></div>
      </dl>
      <div class="sns_box">
        <a class="sns_btn" href="#" data-wait><i class="bx bxl-instagram" aria-hidden="true"></i>인스타그램 <span class="wait_txt">연결 주소 필요</span></a>
        <a class="sns_btn" href="#" data-wait><i class="bx bx-book-content" aria-hidden="true"></i>블로그 <span class="wait_txt">연결 주소 필요</span></a>
      </div>
    </div>
  </div>
  <div class="foot_pulse" aria-hidden="true"></div>
</footer>

<nav aria-label="시안 도구"><a class="sian_back" href="${pageContext.request.contextPath}/jsp/index.jsp">
  <i class="bx bx-chevron-left" aria-hidden="true"></i>
  시안 목록 <b>17</b>
</a></nav>

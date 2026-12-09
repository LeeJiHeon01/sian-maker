<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 사진 묶음 · 영상 큰 보기 창 (아카이브). 여는 법: const lb = UI.initLightbox(); lb.photos(앨범) / lb.video(영상) --%>
<div class="modal lbox" id="lbox" role="dialog" aria-modal="true" aria-labelledby="lbox-tit">
  <div class="mdl_card">
    <div class="lbox_head">
      <h2 class="lbox_tit" id="lbox-tit" data-lb-tit>사진 보기</h2>
      <button class="lbox_x" type="button" data-modal-close aria-label="닫기">
        <svg viewBox="0 0 20 20" aria-hidden="true"><path d="M5 5l10 10M15 5L5 15" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>
      </button>
    </div>
    <div class="lbox_stage" data-lb-stage>
      <img src="${pageContext.request.contextPath}/img/main/hero-lounge.jpg" alt="">
      <div class="lbox_play" data-lb-play hidden>
        <svg viewBox="0 0 64 64" width="64" height="64" aria-hidden="true"><circle cx="32" cy="32" r="31" fill="#ffffff"/><path d="M26 20v24l19-12z" fill="#10265a"/></svg>
        <p>영상 재생기는 실제 사이트에서 연결됩니다. (자막 · 수어 영상 제공)</p>
      </div>
      <button class="lbox_nav lbox_prev" type="button" data-lb="prev" aria-label="이전 사진">
        <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M10 3.5L5.5 8l4.5 4.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
      </button>
      <button class="lbox_nav lbox_next" type="button" data-lb="next" aria-label="다음 사진">
        <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M6 3.5L10.5 8 6 12.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
      </button>
    </div>
    <div class="lbox_foot"><p data-lb-info aria-live="polite">1 / 1</p><p>← → 키로 넘길 수 있어요</p></div>
  </div>
</div>

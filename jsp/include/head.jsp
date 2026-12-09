<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 공통 <head> 내용. 각 페이지 <head> 안에서 include 한다. --%>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/img/favicon.svg">
<link rel="preconnect" href="https://cdn.jsdelivr.net">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/variable/pretendardvariable-dynamic-subset.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/tokens.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/components.css">
<%-- Swiper: 공공기관 사이트에서 가장 많이 쓰는 슬라이더. 터치·드래그·키보드·관성 이동을 직접 구현하지 않고 맞추기 위해 사용 --%>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css">
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js" defer></script>
<%-- JS가 켜진 경우에만 등장 애니메이션 대기 상태를 쓴다 (JS 꺼져도 내용은 보임) --%>
<script>document.documentElement.classList.add('js');</script>
<script src="${pageContext.request.contextPath}/js/mock-data.js" defer></script>
<script src="${pageContext.request.contextPath}/js/common.js" defer></script>

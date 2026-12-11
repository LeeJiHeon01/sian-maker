<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 16 공통 <head> 내용. 각 페이지 <head> 안에서 include 한다. --%>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/img/favicon.svg">
<link rel="preconnect" href="https://cdn.jsdelivr.net">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/variable/pretendardvariable-dynamic-subset.min.css">
<%-- 제목 글꼴 G마켓 산스는 tokens.css @font-face (jsDelivr) --%>
<%-- 아이콘: boxicons 2.1.4 (MIT) --%>
<link rel="stylesheet" href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css">
<%-- Swiper: 터치 · 드래그 · 키보드 슬라이드를 직접 구현하지 않기 위해 사용 (외부 CSS는 먼저, 시안 CSS가 뒤에서 덮어씀) --%>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_16/tokens.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/legacy/reset.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_16/components.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/legacy/utilities.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/legacy/sian-tools.css">
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js" defer></script>
<script src="${pageContext.request.contextPath}/js/legacy/boot.js"></script>
<script src="${pageContext.request.contextPath}/js/sian_16/mock-data.js" defer></script>
<script src="${pageContext.request.contextPath}/js/legacy/core.js" defer></script>
<script src="${pageContext.request.contextPath}/js/legacy/kit.js" defer></script>
<script src="${pageContext.request.contextPath}/js/sian_16/ui.js" defer></script>

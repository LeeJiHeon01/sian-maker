<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 3 공통 <head>. 각 페이지 <head> 안에서 include 한다. --%>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/img/favicon.svg">
<link rel="preconnect" href="https://cdn.jsdelivr.net">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/variable/pretendardvariable-dynamic-subset.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fontsource/jetbrains-mono@5/500.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fontsource/jetbrains-mono@5/700.css">
<%-- Swiper: 터치·드래그·키보드·관성 이동을 직접 구현하지 않고 맞추기 위해 사용 (외부 CSS는 먼저, 시안 CSS가 뒤에서 덮어씀) --%>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/tokens.css">
<%-- 공통(css/common) → 시안(css/sian_3) 순서. 페이지 전용 css는 각 페이지 <head>에서 추가 --%>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/common/reset.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_3/components.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/common/utilities.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/common/sian-tools.css">
<script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js" defer></script>
<script src="${pageContext.request.contextPath}/js/common/boot.js"></script>
<script src="${pageContext.request.contextPath}/js/sian_3/mock-data.js" defer></script>
<script src="${pageContext.request.contextPath}/js/common/core.js" defer></script>
<script src="${pageContext.request.contextPath}/js/common/kit.js" defer></script>
<script src="${pageContext.request.contextPath}/js/sian_3/ui.js" defer></script>

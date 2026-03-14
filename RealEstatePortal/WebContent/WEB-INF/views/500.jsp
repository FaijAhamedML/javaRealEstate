<%-- /WEB-INF/views/500.jsp --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<c:set var="pageTitle" value="Server Error" xmlns:c="http://java.sun.com/jsp/jstl/core"/>
<%@ include file="/WEB-INF/views/includes/header.jsp" %>
<div style="min-height:80vh;display:flex;align-items:center;justify-content:center;text-align:center;padding:2rem">
  <div>
    <p style="font-family:'Cormorant Garamond',serif;font-size:8rem;font-weight:700;color:var(--danger);line-height:1;margin-bottom:1rem">500</p>
    <h2 style="margin-bottom:1rem">Internal Server Error</h2>
    <p class="muted" style="margin-bottom:2rem">Something went wrong on our end. Please try again later.</p>
    <a href="${pageContext.request.contextPath}/" class="btn btn-primary">← Back to Home</a>
  </div>
</div>
<%@ include file="/WEB-INF/views/includes/footer.jsp" %>

<%-- /WEB-INF/views/login.jsp — Served by LoginServlet --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Sign In" />
<%@ include file="/WEB-INF/views/includes/header.jsp" %>

<div class="auth-page">
  <div class="auth-card fade-up">
    <div class="auth-logo">ES<span>.</span>TATE</div>

    <h2 class="auth-title">Welcome back</h2>
    <p class="auth-sub">Sign in to access your account</p>

    <c:if test="${not empty success}">
      <div class="alert alert-success">✓ ${success}</div>
    </c:if>
    <c:if test="${not empty error}">
      <div class="alert alert-error">⚠ ${error}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/login" method="post" data-validate>
      <div class="form-group">
        <label class="form-label">Email Address *</label>
        <input type="email" name="email" class="form-control" required
               value="${email}" placeholder="you@example.com" autofocus>
      </div>
      <div class="form-group">
        <label class="form-label">Password *</label>
        <input type="password" name="password" class="form-control" required
               placeholder="••••••••">
      </div>
      <button type="submit" class="btn btn-primary btn-full" style="margin-top:0.5rem">
        Sign In →
      </button>
    </form>

    <div class="auth-switch">
      Don't have an account? <a href="${pageContext.request.contextPath}/register">Create one</a>
    </div>
  </div>
</div>

<%@ include file="/WEB-INF/views/includes/footer.jsp" %>

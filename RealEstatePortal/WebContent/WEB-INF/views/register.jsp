<%-- /WEB-INF/views/register.jsp — Served by RegisterServlet --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Register" />
<%@ include file="/WEB-INF/views/includes/header.jsp" %>

<div class="auth-page">
  <div class="auth-card fade-up" style="max-width:520px">
    <div class="auth-logo">ES<span>.</span>TATE</div>

    <h2 class="auth-title">Create an account</h2>
    <p class="auth-sub">Join thousands of property seekers today</p>

    <c:if test="${not empty error}">
      <div class="alert alert-error">⚠ ${error}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/register" method="post" data-validate>
      <div style="display:grid;grid-template-columns:1fr 1fr;gap:1rem">
        <div class="form-group">
          <label class="form-label">Full Name *</label>
          <input type="text" name="full_name" class="form-control" required
                 value="${fullName}" placeholder="Jane Smith">
        </div>
        <div class="form-group">
          <label class="form-label">Phone</label>
          <input type="tel" name="phone" class="form-control"
                 value="${phone}" placeholder="+91 99999 00000">
        </div>
      </div>
      <div class="form-group">
        <label class="form-label">Email Address *</label>
        <input type="email" name="email" class="form-control" required
               value="${email}" placeholder="you@example.com">
      </div>
      <div style="display:grid;grid-template-columns:1fr 1fr;gap:1rem">
        <div class="form-group">
          <label class="form-label">Password *</label>
          <input type="password" name="password" class="form-control" required
                 placeholder="Min. 6 characters">
        </div>
        <div class="form-group">
          <label class="form-label">Confirm Password *</label>
          <input type="password" name="confirm_password" class="form-control" required
                 placeholder="Repeat password">
        </div>
      </div>
      <button type="submit" class="btn btn-primary btn-full" style="margin-top:0.5rem">
        Create Account →
      </button>
    </form>

    <div class="auth-switch">
      Already have an account? <a href="${pageContext.request.contextPath}/login">Sign in</a>
    </div>
  </div>
</div>

<%@ include file="/WEB-INF/views/includes/footer.jsp" %>

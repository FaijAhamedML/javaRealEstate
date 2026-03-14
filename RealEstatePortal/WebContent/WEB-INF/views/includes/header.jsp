<%-- /WEB-INF/views/includes/header.jsp
     Shared top-of-page include: <head>, <link>, navbar
     Usage: <%@ include file="/WEB-INF/views/includes/header.jsp" %>
     Caller must set: pageTitle (String), activeNav (String)
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>${pageTitle != null ? pageTitle : 'Estate'} — Luxury Real Estate</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
  <link rel="preconnect" href="https://fonts.googleapis.com">
</head>
<body>

<nav class="navbar" id="navbar">
  <a href="${pageContext.request.contextPath}/" class="nav-brand">
    ES<span>.</span>TATE
  </a>

  <div class="nav-links" id="navLinks">
    <a href="${pageContext.request.contextPath}/"
       class="${activeNav == 'home' ? 'active' : ''}">Home</a>
    <a href="${pageContext.request.contextPath}/properties"
       class="${activeNav == 'properties' ? 'active' : ''}">Properties</a>
    <a href="${pageContext.request.contextPath}/contact"
       class="${activeNav == 'contact' ? 'active' : ''}">Contact</a>

    <c:choose>
      <c:when test="${sessionScope.loggedInUser != null}">
        <c:if test="${sessionScope.userRole == 'admin'}">
          <a href="${pageContext.request.contextPath}/admin/dashboard">Admin</a>
        </c:if>
        <a href="${pageContext.request.contextPath}/logout">Sign Out</a>
      </c:when>
      <c:otherwise>
        <a href="${pageContext.request.contextPath}/login">Sign In</a>
        <a href="${pageContext.request.contextPath}/register" class="nav-cta">List Property</a>
      </c:otherwise>
    </c:choose>
  </div>

  <button class="hamburger" id="hamburger" aria-label="Toggle menu">
    <span></span><span></span><span></span>
  </button>
</nav>

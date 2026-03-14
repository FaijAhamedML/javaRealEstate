<%-- /WEB-INF/views/includes/admin-header.jsp
     Used by all admin views instead of header.jsp
     Loads style.css + admin.css, no public navbar
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>${pageTitle != null ? pageTitle : 'Admin'} — Estate Admin</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
  <link rel="preconnect" href="https://fonts.googleapis.com">
</head>
<body>

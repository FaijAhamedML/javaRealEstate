<%-- /WEB-INF/views/admin/sidebar.jsp --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<aside class="sidebar">
  <div class="sidebar-brand">ES<span>.</span>TATE <span style="font-size:0.7rem;color:var(--text-dim);font-family:'DM Sans',sans-serif;font-weight:400">Admin</span></div>

  <div class="sidebar-section">
    <div class="sidebar-label">Overview</div>
    <a href="${pageContext.request.contextPath}/admin/dashboard"
       class="${requestScope['javax.servlet.forward.request_uri'].contains('dashboard') ? 'active' : ''}">
      <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="1.5" viewBox="0 0 24 24"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/></svg>
      Dashboard
    </a>
  </div>

  <div class="sidebar-section">
    <div class="sidebar-label">Listings</div>
    <a href="${pageContext.request.contextPath}/admin/properties"
       class="${requestScope['javax.servlet.forward.request_uri'].contains('properties') ? 'active' : ''}">
      <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="1.5" viewBox="0 0 24 24"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg>
      Properties
    </a>
    <a href="${pageContext.request.contextPath}/admin/properties?action=add">
      <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="1.5" viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="16"/><line x1="8" y1="12" x2="16" y2="12"/></svg>
      Add Property
    </a>
  </div>

  <div class="sidebar-section">
    <div class="sidebar-label">Enquiries</div>
    <a href="${pageContext.request.contextPath}/admin/bookings"
       class="${requestScope['javax.servlet.forward.request_uri'].contains('bookings') ? 'active' : ''}">
      <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="1.5" viewBox="0 0 24 24"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
      Bookings
    </a>
  </div>

  <div class="sidebar-section">
    <div class="sidebar-label">People</div>
    <a href="${pageContext.request.contextPath}/admin/users"
       class="${requestScope['javax.servlet.forward.request_uri'].contains('users') ? 'active' : ''}">
      <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="1.5" viewBox="0 0 24 24"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
      Users
    </a>
  </div>

  <div class="sidebar-section" style="margin-top:auto;border-top:1px solid var(--border);padding-top:1rem">
    <a href="${pageContext.request.contextPath}/">
      <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="1.5" viewBox="0 0 24 24"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/></svg>
      View Site
    </a>
    <a href="${pageContext.request.contextPath}/logout">
      <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="1.5" viewBox="0 0 24 24"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/></svg>
      Sign Out
    </a>
  </div>
</aside>

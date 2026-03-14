<%-- /WEB-INF/views/admin/dashboard.jsp — AdminDashboardServlet --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="/WEB-INF/views/includes/admin-header.jsp" %>

<div class="admin-layout">
  <%@ include file="/WEB-INF/views/admin/sidebar.jsp" %>

  <main class="admin-main">
    <div class="admin-topbar">
      <h1>Dashboard</h1>
      <span class="muted" style="font-size:13px">Welcome, ${sessionScope.loggedInUser.fullName}</span>
    </div>

    <c:if test="${not empty error}">
      <div class="alert alert-error" data-dismiss>⚠ ${error}</div>
    </c:if>

    <!-- ── Stat cards ─────────────────────────────────── -->
    <div class="stats-grid" style="margin-bottom:2rem">
      <div class="stat-card">
        <div class="stat-label">Total Properties</div>
        <div class="stat-value" data-target="${totalProperties}">${totalProperties}</div>
        <div class="stat-sub">${availableCount} available</div>
      </div>
      <div class="stat-card">
        <div class="stat-label">Total Bookings</div>
        <div class="stat-value" data-target="${totalBookings}">${totalBookings}</div>
        <div class="stat-sub">${pendingBookings} pending</div>
      </div>
      <div class="stat-card">
        <div class="stat-label">Total Users</div>
        <div class="stat-value" data-target="${totalUsers}">${totalUsers}</div>
      </div>
      <div class="stat-card">
        <div class="stat-label">Confirmed</div>
        <div class="stat-value" data-target="${confirmedBookings}">${confirmedBookings}</div>
        <div class="stat-sub">bookings confirmed</div>
      </div>
      <div class="stat-card">
        <div class="stat-label">Sold / Rented</div>
        <div class="stat-value" data-target="${soldCount + rentedCount}">${soldCount + rentedCount}</div>
        <div class="stat-sub">${soldCount} sold, ${rentedCount} rented</div>
      </div>
    </div>

    <!-- ── Recent Bookings table ──────────────────────── -->
    <div class="info-box">
      <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:1.5rem">
        <h3>Recent Booking Requests</h3>
        <a href="${pageContext.request.contextPath}/admin/bookings" class="btn btn-outline btn-sm">View All</a>
      </div>
      <div class="table-wrap">
        <table>
          <thead>
            <tr>
              <th>#</th><th>Property</th><th>Guest</th>
              <th>Date</th><th>Status</th><th>Action</th>
            </tr>
          </thead>
          <tbody>
            <c:choose>
              <c:when test="${not empty recentBookings}">
                <c:forEach var="b" items="${recentBookings}">
                  <tr>
                    <td class="muted" style="font-size:12px">${b.id}</td>
                    <td>${b.propertyTitle}</td>
                    <td>
                      <div style="font-size:13px">${b.userName}</div>
                      <div class="muted" style="font-size:11px">${b.userEmail}</div>
                    </td>
                    <td style="font-size:13px">${b.bookingDate}</td>
                    <td>
                      <span class="tag tag-${b.status == 'Confirmed' ? 'available' : b.status == 'Cancelled' ? 'sold' : 'rent'}">
                        ${b.status}
                      </span>
                    </td>
                    <td>
                      <a href="${pageContext.request.contextPath}/admin/bookings" class="btn btn-ghost btn-sm">Manage</a>
                    </td>
                  </tr>
                </c:forEach>
              </c:when>
              <c:otherwise>
                <tr><td colspan="6" style="text-align:center;color:var(--text-muted);padding:2rem">No bookings yet.</td></tr>
              </c:otherwise>
            </c:choose>
          </tbody>
        </table>
      </div>
    </div>
  </main>
</div>

<%@ include file="/WEB-INF/views/includes/admin-footer.jsp" %>

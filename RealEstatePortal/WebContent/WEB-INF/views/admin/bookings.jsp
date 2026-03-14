<%-- /WEB-INF/views/admin/bookings.jsp — AdminBookingServlet --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/views/includes/admin-header.jsp" %>

<div class="admin-layout">
  <%@ include file="/WEB-INF/views/admin/sidebar.jsp" %>
  <main class="admin-main">
    <div class="admin-topbar">
      <h1>Booking Requests</h1>
      <span class="muted" style="font-size:13px">${bookings.size()} total</span>
    </div>

    <c:if test="${not empty success}"><div class="alert alert-success" data-dismiss>✓ ${success}</div></c:if>
    <c:if test="${not empty error}">  <div class="alert alert-error"   data-dismiss>⚠ ${error}</div></c:if>

    <div class="info-box">
      <div class="table-wrap">
        <table>
          <thead>
            <tr><th>#</th><th>Property</th><th>Guest</th><th>Visit Date</th><th>Message</th><th>Status</th><th>Actions</th></tr>
          </thead>
          <tbody>
            <c:choose>
              <c:when test="${not empty bookings}">
                <c:forEach var="b" items="${bookings}">
                  <tr>
                    <td class="muted" style="font-size:12px">${b.id}</td>
                    <td style="font-size:13px;max-width:160px">${b.propertyTitle}</td>
                    <td>
                      <div style="font-size:13px;font-weight:500">${b.userName}</div>
                      <div class="muted" style="font-size:11px">${b.userEmail}</div>
                      <div class="muted" style="font-size:11px">${b.userPhone}</div>
                    </td>
                    <td style="font-size:13px">${b.bookingDate}</td>
                    <td style="font-size:12px;color:var(--text-muted);max-width:200px">
                      <c:choose>
                        <c:when test="${not empty b.message}">${b.message}</c:when>
                        <c:otherwise><em>—</em></c:otherwise>
                      </c:choose>
                    </td>
                    <td>
                      <span class="tag tag-${b.status == 'Confirmed' ? 'available' : b.status == 'Cancelled' ? 'sold' : 'rent'}">
                        ${b.status}
                      </span>
                    </td>
                    <td>
                      <div style="display:flex;gap:0.3rem;flex-direction:column">
                        <c:if test="${b.status == 'Pending'}">
                          <form method="post" action="${pageContext.request.contextPath}/admin/bookings" style="display:inline">
                            <input type="hidden" name="action" value="status">
                            <input type="hidden" name="id" value="${b.id}">
                            <input type="hidden" name="status" value="Confirmed">
                            <button type="submit" class="btn btn-sm" style="background:rgba(76,175,80,0.15);color:#4caf50;width:100%">✓ Confirm</button>
                          </form>
                          <form method="post" action="${pageContext.request.contextPath}/admin/bookings" style="display:inline">
                            <input type="hidden" name="action" value="status">
                            <input type="hidden" name="id" value="${b.id}">
                            <input type="hidden" name="status" value="Cancelled">
                            <button type="submit" class="btn btn-sm" style="background:rgba(224,85,85,0.15);color:var(--danger);width:100%">✕ Cancel</button>
                          </form>
                        </c:if>
                        <form method="post" action="${pageContext.request.contextPath}/admin/bookings">
                          <input type="hidden" name="action" value="delete">
                          <input type="hidden" name="id" value="${b.id}">
                          <button type="submit" class="btn btn-ghost btn-sm"
                                  data-confirm="Delete booking #${b.id}?">🗑 Delete</button>
                        </form>
                      </div>
                    </td>
                  </tr>
                </c:forEach>
              </c:when>
              <c:otherwise>
                <tr><td colspan="7" style="text-align:center;padding:2rem;color:var(--text-muted)">No booking requests yet.</td></tr>
              </c:otherwise>
            </c:choose>
          </tbody>
        </table>
      </div>
    </div>
  </main>
</div>
<%@ include file="/WEB-INF/views/includes/admin-footer.jsp" %>

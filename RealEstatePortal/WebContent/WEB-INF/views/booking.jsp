<%-- /WEB-INF/views/booking.jsp — Served by BookingServlet --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Book a Viewing" />
<c:set var="activeNav" value="properties" />
<%@ include file="/WEB-INF/views/includes/header.jsp" %>

<div style="padding-top:90px">
  <div class="container section" style="max-width:800px">
    <p class="section-label">Request a Viewing</p>
    <div class="divider"></div>
    <h1 style="margin-bottom:0.5rem">Book a <em style="color:var(--gold);font-style:italic;">Visit</em></h1>
    <p class="muted" style="margin-bottom:2rem">Fill in the details below and our agent will confirm your viewing shortly.</p>

    <!-- ── Alerts ─────────────────────────────────────── -->
    <c:if test="${not empty success}">
      <div class="alert alert-success" data-dismiss>✓ ${success}</div>
    </c:if>
    <c:if test="${not empty error}">
      <div class="alert alert-error" data-dismiss>⚠ ${error}</div>
    </c:if>

    <!-- ── Property Summary ───────────────────────────── -->
    <c:if test="${not empty property}">
      <div class="info-box" style="margin-bottom:2rem;display:flex;gap:1.5rem;align-items:center;flex-wrap:wrap">
        <c:choose>
          <c:when test="${not empty property.imageUrl}">
            <img src="${pageContext.request.contextPath}/${property.imageUrl}"
                 alt="${property.title}"
                 style="width:120px;height:90px;object-fit:cover;border-radius:6px;flex-shrink:0"
                 onerror="this.src='https://images.unsplash.com/photo-1560518883-ce09059eeffa?w=300&q=70'">
          </c:when>
          <c:otherwise>
            <img src="https://images.unsplash.com/photo-1560518883-ce09059eeffa?w=300&q=70"
                 alt="${property.title}" style="width:120px;height:90px;object-fit:cover;border-radius:6px;flex-shrink:0">
          </c:otherwise>
        </c:choose>
        <div>
          <span class="tag tag-${property.type == 'Sale' ? 'sale' : 'rent'}" style="margin-bottom:0.4rem">${property.type}</span>
          <h3 style="font-size:1.1rem;margin-bottom:0.25rem">${property.title}</h3>
          <p class="muted" style="font-size:13px">${property.location}, ${property.city}</p>
          <p style="color:var(--gold);font-family:'Cormorant Garamond',serif;font-size:1.3rem;font-weight:700;margin-top:0.3rem">
            ₹<fmt:formatNumber value="${property.price}" pattern="#,##,##0"/>
            <c:if test="${property.type == 'Rent'}"><span style="font-size:0.8rem;color:var(--text-muted)">/mo</span></c:if>
          </p>
        </div>
      </div>
    </c:if>

    <!-- ── Booking Form ────────────────────────────────── -->
    <c:if test="${empty success}">
      <div class="info-box">
        <form action="${pageContext.request.contextPath}/booking" method="post" data-validate>
          <input type="hidden" name="property_id" value="${property.id}">

          <div style="display:grid;grid-template-columns:1fr 1fr;gap:1rem">
            <div class="form-group">
              <label class="form-label">Your Name</label>
              <input type="text" class="form-control" value="${sessionScope.loggedInUser.fullName}" readonly style="opacity:0.7">
            </div>
            <div class="form-group">
              <label class="form-label">Email</label>
              <input type="email" class="form-control" value="${sessionScope.loggedInUser.email}" readonly style="opacity:0.7">
            </div>
          </div>

          <div class="form-group">
            <label class="form-label">Preferred Visit Date *</label>
            <input type="date" name="booking_date" class="form-control" required
                   min="${pageContext.request.contextPath}">
          </div>

          <div class="form-group">
            <label class="form-label">Message / Special Requests</label>
            <textarea name="message" class="form-control" placeholder="Any specific requirements or questions for the agent…"></textarea>
          </div>

          <div style="display:flex;gap:1rem;flex-wrap:wrap">
            <button type="submit" class="btn btn-primary">📅 Confirm Booking Request</button>
            <a href="${pageContext.request.contextPath}/properties/detail?id=${property.id}"
               class="btn btn-outline">← Back to Property</a>
          </div>
        </form>
      </div>
    </c:if>
  </div>
</div>

<script>
// Set min date to today
document.querySelector('input[type="date"]').min =
  new Date().toISOString().split('T')[0];
</script>

<%@ include file="/WEB-INF/views/includes/footer.jsp" %>

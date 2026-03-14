<%-- /WEB-INF/views/property-detail.jsp — Served by PropertyServlet GET /properties/detail --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="${property.title}" />
<c:set var="activeNav" value="properties" />
<%@ include file="/WEB-INF/views/includes/header.jsp" %>

<div style="padding-top:90px">
  <div class="container section">

    <!-- ── Breadcrumb ─────────────────────────────────── -->
    <nav style="font-size:13px;color:var(--text-muted);margin-bottom:1.5rem">
      <a href="${pageContext.request.contextPath}/" style="color:var(--gold)">Home</a>
      &nbsp;/&nbsp;
      <a href="${pageContext.request.contextPath}/properties" style="color:var(--gold)">Properties</a>
      &nbsp;/&nbsp; ${property.title}
    </nav>

    <!-- ── Hero Image ─────────────────────────────────── -->
    <c:choose>
      <c:when test="${not empty property.imageUrl}">
        <img class="detail-hero-img" src="${pageContext.request.contextPath}/${property.imageUrl}"
             alt="${property.title}" onerror="this.src='https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=1200&q=80'">
      </c:when>
      <c:otherwise>
        <img class="detail-hero-img" src="https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=1200&q=80" alt="${property.title}">
      </c:otherwise>
    </c:choose>

    <!-- ── Detail Grid ────────────────────────────────── -->
    <div class="detail-grid" style="margin-top:2rem">

      <!-- Left: info -->
      <div>
        <div style="display:flex;gap:0.5rem;margin-bottom:1rem;flex-wrap:wrap">
          <span class="tag tag-${property.type == 'Sale' ? 'sale' : 'rent'}">${property.type}</span>
          <span class="tag tag-${property.status == 'Available' ? 'available' : property.status == 'Sold' ? 'sold' : 'rented'}">${property.status}</span>
          <span class="tag" style="background:var(--bg3);color:var(--text-muted)">${property.category}</span>
        </div>

        <h1 style="font-size:2rem;margin-bottom:0.5rem">${property.title}</h1>
        <p style="color:var(--text-muted);margin-bottom:1.5rem">
          <svg width="15" height="15" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24" style="vertical-align:middle"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg>
          ${property.location}, ${property.city}
        </p>

        <!-- Stats row -->
        <div class="prop-stat-row">
          <c:if test="${property.bedrooms > 0}">
            <div class="prop-stat">
              <div class="val">${property.bedrooms}</div>
              <div class="key">Bedrooms</div>
            </div>
          </c:if>
          <c:if test="${property.bathrooms > 0}">
            <div class="prop-stat">
              <div class="val">${property.bathrooms}</div>
              <div class="key">Bathrooms</div>
            </div>
          </c:if>
          <c:if test="${property.areaSqft > 0}">
            <div class="prop-stat">
              <div class="val"><fmt:formatNumber value="${property.areaSqft}" maxFractionDigits="0"/></div>
              <div class="key">Sq. Ft.</div>
            </div>
          </c:if>
        </div>

        <!-- Description -->
        <div class="info-box" style="margin-top:1.5rem">
          <h3 style="margin-bottom:1rem;font-size:1.2rem">About This Property</h3>
          <p style="color:var(--text-muted);line-height:1.8">
            <c:choose>
              <c:when test="${not empty property.description}">${property.description}</c:when>
              <c:otherwise>No description available for this property.</c:otherwise>
            </c:choose>
          </p>
        </div>

        <!-- Listed -->
        <p style="margin-top:1.5rem;font-size:12px;color:var(--text-dim)">
          Listed on: ${property.createdAt}
        </p>
      </div>

      <!-- Right: price + booking sidebar -->
      <div class="detail-sidebar">
        <div class="info-box">
          <div style="font-size:2.2rem;font-family:'Cormorant Garamond',serif;font-weight:700;color:var(--gold);margin-bottom:0.3rem">
            ₹<fmt:formatNumber value="${property.price}" pattern="#,##,##0"/>
            <c:if test="${property.type == 'Rent'}">
              <span style="font-size:1rem;color:var(--text-muted)">/month</span>
            </c:if>
          </div>
          <p class="muted" style="font-size:13px;margin-bottom:1.5rem">${property.type} — ${property.category}</p>

          <div class="divider"></div>

          <c:choose>
            <c:when test="${sessionScope.loggedInUser != null && property.status == 'Available'}">
              <a href="${pageContext.request.contextPath}/booking?propertyId=${property.id}"
                 class="btn btn-primary btn-full" style="margin-top:1.5rem">
                📅 Book a Viewing
              </a>
            </c:when>
            <c:when test="${property.status != 'Available'}">
              <button class="btn btn-full" style="background:var(--bg3);color:var(--text-muted);cursor:not-allowed;margin-top:1.5rem" disabled>
                ${property.status} — Not Available
              </button>
            </c:when>
            <c:otherwise>
              <a href="${pageContext.request.contextPath}/login"
                 class="btn btn-outline btn-full" style="margin-top:1.5rem">
                Sign in to Book a Viewing
              </a>
            </c:otherwise>
          </c:choose>

          <a href="${pageContext.request.contextPath}/contact" class="btn btn-ghost btn-full" style="margin-top:0.75rem">
            ✉ Contact Agent
          </a>
        </div>

        <div class="info-box" style="margin-top:1rem">
          <p class="form-label" style="margin-bottom:0.8rem">Property ID</p>
          <p style="font-family:'Cormorant Garamond',serif;font-size:1.3rem;color:var(--gold)">#EST-${property.id}</p>
        </div>
      </div>
    </div>
  </div>
</div>

<%@ include file="/WEB-INF/views/includes/footer.jsp" %>

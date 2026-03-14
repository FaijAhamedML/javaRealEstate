<%-- /WEB-INF/views/properties.jsp — Served by PropertyServlet GET /properties --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Properties" />
<c:set var="activeNav" value="properties" />
<%@ include file="/WEB-INF/views/includes/header.jsp" %>

<!-- ── Page Header ───────────────────────────────────────── -->
<div class="page-header">
  <div class="container">
    <p class="section-label">Browse Listings</p>
    <div class="divider"></div>
    <h1>All <em style="color:var(--gold);font-style:italic;">Properties</em></h1>
    <p class="muted" style="margin-top:0.5rem">
      <c:choose>
        <c:when test="${isSearch}">
          Showing ${properties.size()} result(s) for your search
        </c:when>
        <c:otherwise>
          ${properties.size()} available listing(s)
        </c:otherwise>
      </c:choose>
    </p>
  </div>
</div>

<div class="container section">

  <!-- ── Filter Bar ─────────────────────────────────────── -->
  <form action="${pageContext.request.contextPath}/properties" method="get" class="filter-bar" style="margin-bottom:2.5rem">
    <div class="form-group" style="margin:0">
      <label class="form-label">Keyword</label>
      <input type="text" name="keyword" class="form-control"
             placeholder="Title, location…" value="${keyword}">
    </div>
    <div class="form-group" style="margin:0">
      <label class="form-label">Type</label>
      <select name="type" class="form-control">
        <option value="">Any</option>
        <option value="Sale"  ${type == 'Sale'  ? 'selected' : ''}>For Sale</option>
        <option value="Rent"  ${type == 'Rent'  ? 'selected' : ''}>For Rent</option>
      </select>
    </div>
    <div class="form-group" style="margin:0">
      <label class="form-label">City</label>
      <select name="city" class="form-control">
        <option value="">Any City</option>
        <c:forEach var="c" items="${['Mumbai','Delhi','Bangalore','Hyderabad','Chennai','Pune','Noida','Kolkata']}">
          <option value="${c}" ${city == c ? 'selected' : ''}>${c}</option>
        </c:forEach>
      </select>
    </div>
    <div class="form-group" style="margin:0">
      <label class="form-label">Category</label>
      <select name="category" class="form-control">
        <option value="">Any</option>
        <c:forEach var="cat" items="${['House','Apartment','Villa','Land','Commercial']}">
          <option value="${cat}" ${category == cat ? 'selected' : ''}>${cat}</option>
        </c:forEach>
      </select>
    </div>
    <div style="display:flex;gap:0.5rem;align-items:flex-end">
      <button type="submit" class="btn btn-primary">Search</button>
      <a href="${pageContext.request.contextPath}/properties" class="btn btn-outline">Clear</a>
    </div>
  </form>

  <!-- ── Alerts ─────────────────────────────────────────── -->
  <c:if test="${not empty error}">
    <div class="alert alert-error" data-dismiss>⚠ ${error}</div>
  </c:if>

  <!-- ── Grid ───────────────────────────────────────────── -->
  <c:choose>
    <c:when test="${not empty properties}">
      <div class="property-grid">
        <c:forEach var="p" items="${properties}">
          <div class="card">
            <div class="card-img-wrap">
              <c:choose>
                <c:when test="${not empty p.imageUrl}">
                  <img class="card-img" src="${pageContext.request.contextPath}/${p.imageUrl}"
                       alt="${p.title}" onerror="this.src='https://images.unsplash.com/photo-1560518883-ce09059eeffa?w=600&q=70'">
                </c:when>
                <c:otherwise>
                  <img class="card-img" src="https://images.unsplash.com/photo-1560518883-ce09059eeffa?w=600&q=70" alt="${p.title}">
                </c:otherwise>
              </c:choose>
              <div class="card-img-overlay">
                <span class="tag tag-${p.type == 'Sale' ? 'sale' : 'rent'}">${p.type}</span>
                <span class="tag tag-${p.status == 'Available' ? 'available' : p.status == 'Sold' ? 'sold' : 'rented'}">${p.status}</span>
              </div>
            </div>
            <div class="card-body">
              <div class="card-price">
                ₹<fmt:formatNumber value="${p.price}" pattern="#,##,##0"/>
                <c:if test="${p.type == 'Rent'}"><span style="font-size:0.8rem;color:var(--text-muted)">/mo</span></c:if>
              </div>
              <div class="card-title">${p.title}</div>
              <div class="card-location">
                <svg width="13" height="13" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg>
                ${p.location}, ${p.city}
              </div>
              <div class="card-stats">
                <c:if test="${p.bedrooms > 0}">
                  <span class="card-stat">🛏 ${p.bedrooms} Bed</span>
                </c:if>
                <c:if test="${p.bathrooms > 0}">
                  <span class="card-stat">🚿 ${p.bathrooms} Bath</span>
                </c:if>
                <c:if test="${p.areaSqft > 0}">
                  <span class="card-stat">📐 <fmt:formatNumber value="${p.areaSqft}" maxFractionDigits="0"/> sqft</span>
                </c:if>
              </div>
            </div>
            <div style="padding:0 1.4rem 1.4rem;display:flex;gap:0.5rem">
              <a href="${pageContext.request.contextPath}/properties/detail?id=${p.id}"
                 class="btn btn-outline btn-sm" style="flex:1;justify-content:center">Details</a>
              <c:if test="${sessionScope.loggedInUser != null}">
                <a href="${pageContext.request.contextPath}/booking?propertyId=${p.id}"
                   class="btn btn-primary btn-sm" style="flex:1;justify-content:center">Book Visit</a>
              </c:if>
            </div>
          </div>
        </c:forEach>
      </div>
    </c:when>
    <c:otherwise>
      <div class="empty-state">
        <svg width="56" height="56" fill="none" stroke="var(--text-dim)" stroke-width="1" viewBox="0 0 24 24"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg>
        <h3>No Properties Found</h3>
        <p>Try adjusting your search filters or <a href="${pageContext.request.contextPath}/properties" style="color:var(--gold)">clear all</a>.</p>
      </div>
    </c:otherwise>
  </c:choose>
</div>

<%@ include file="/WEB-INF/views/includes/footer.jsp" %>

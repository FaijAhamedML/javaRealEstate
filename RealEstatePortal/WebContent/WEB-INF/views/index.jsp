<%-- /WEB-INF/views/index.jsp — Served by IndexServlet --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Home" />
<c:set var="activeNav" value="home" />
<%@ include file="/WEB-INF/views/includes/header.jsp" %>

<!-- ── HERO ─────────────────────────────────────────────── -->
<section class="hero">
  <div class="hero-bg"></div>
  <div class="hero-pattern"></div>

  <div class="hero-content">
    <p class="hero-label fade-up">Premium Real Estate Portal</p>
    <h1 class="fade-up delay-1">
      Find Your <em style="color:var(--gold);font-style:italic;">Dream</em><br>Property Today
    </h1>
    <p class="fade-up delay-2">
      Curated luxury homes, apartments and commercial spaces across India's finest cities.
    </p>

    <!-- Search box — submits to PropertyServlet -->
    <div class="search-hero fade-up delay-3">
      <form action="${pageContext.request.contextPath}/properties" method="get">
        <div class="search-row">
          <div class="form-group" style="margin:0">
            <label class="form-label">Search</label>
            <input type="text" name="keyword" class="form-control" placeholder="Location, title…">
          </div>
          <div class="form-group" style="margin:0">
            <label class="form-label">Type</label>
            <select name="type" class="form-control">
              <option value="">Any</option>
              <option value="Sale">For Sale</option>
              <option value="Rent">For Rent</option>
            </select>
          </div>
          <div class="form-group" style="margin:0">
            <label class="form-label">City</label>
            <select name="city" class="form-control">
              <option value="">Any City</option>
              <option>Mumbai</option><option>Delhi</option>
              <option>Bangalore</option><option>Hyderabad</option>
              <option>Chennai</option><option>Pune</option><option>Noida</option>
            </select>
          </div>
          <div style="padding-top:1.5rem">
            <button type="submit" class="btn btn-primary btn-full">
              <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/></svg>
              Search
            </button>
          </div>
        </div>
      </form>
    </div>

    <div class="hero-stats fade-up delay-4">
      <div class="hero-stat">
        <div class="num" data-target="${totalAvailable}">${totalAvailable}</div>
        <div class="label">Active Listings</div>
      </div>
      <div class="hero-stat">
        <div class="num" data-target="12">12</div>
        <div class="label">Cities Covered</div>
      </div>
      <div class="hero-stat">
        <div class="num" data-target="500">500</div>
        <div class="label">Happy Clients</div>
      </div>
    </div>
  </div>

  <div class="hero-img-col">
    <img src="https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=900&q=80" alt="Luxury property">
  </div>
</section>

<!-- ── FEATURED LISTINGS ──────────────────────────────── -->
<section class="section">
  <div class="container">
    <p class="section-label scroll-fade">Latest Properties</p>
    <div class="divider"></div>
    <div style="display:flex;justify-content:space-between;align-items:flex-end;margin-bottom:2.5rem">
      <h2 class="scroll-fade">Featured <em style="color:var(--gold);font-style:italic;">Listings</em></h2>
      <a href="${pageContext.request.contextPath}/properties" class="btn btn-outline btn-sm">
        View All &rarr;
      </a>
    </div>

    <c:choose>
      <c:when test="${not empty featuredProperties}">
        <div class="property-grid">
          <c:forEach var="p" items="${featuredProperties}">
            <div class="card scroll-fade">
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
                  <span class="tag tag-available">${p.status}</span>
                </div>
              </div>
              <div class="card-body">
                <div class="card-price">
                  <c:choose>
                    <c:when test="${p.type == 'Rent'}">
                      ₹<fmt:formatNumber value="${p.price}" pattern="#,##,##0"/>/mo
                    </c:when>
                    <c:otherwise>
                      ₹<fmt:formatNumber value="${p.price}" pattern="#,##,##0"/>
                    </c:otherwise>
                  </c:choose>
                </div>
                <div class="card-title">${p.title}</div>
                <div class="card-location">
                  <svg width="13" height="13" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg>
                  ${p.location}, ${p.city}
                </div>
                <div class="card-stats">
                  <c:if test="${p.bedrooms > 0}">
                    <span class="card-stat">
                      <svg width="15" height="15" fill="none" stroke="currentColor" stroke-width="1.5" viewBox="0 0 24 24"><path d="M3 12h18M3 6h18M3 18h18"/></svg>
                      ${p.bedrooms} Bed
                    </span>
                  </c:if>
                  <c:if test="${p.bathrooms > 0}">
                    <span class="card-stat">
                      <svg width="15" height="15" fill="none" stroke="currentColor" stroke-width="1.5" viewBox="0 0 24 24"><path d="M4 12h16v4a4 4 0 0 1-4 4H8a4 4 0 0 1-4-4v-4z"/><path d="M6 12V6a2 2 0 0 1 4 0"/></svg>
                      ${p.bathrooms} Bath
                    </span>
                  </c:if>
                  <c:if test="${p.areaSqft > 0}">
                    <span class="card-stat">
                      <svg width="15" height="15" fill="none" stroke="currentColor" stroke-width="1.5" viewBox="0 0 24 24"><rect x="3" y="3" width="18" height="18" rx="2"/></svg>
                      <fmt:formatNumber value="${p.areaSqft}" maxFractionDigits="0"/> sqft
                    </span>
                  </c:if>
                </div>
              </div>
              <div style="padding:0 1.4rem 1.4rem">
                <a href="${pageContext.request.contextPath}/properties/detail?id=${p.id}"
                   class="btn btn-outline btn-full btn-sm">View Details</a>
              </div>
            </div>
          </c:forEach>
        </div>
      </c:when>
      <c:otherwise>
        <div class="empty-state">
          <h3>No listings yet</h3>
          <p>Check back soon for new properties.</p>
        </div>
      </c:otherwise>
    </c:choose>
  </div>
</section>

<!-- ── WHY CHOOSE US ──────────────────────────────────── -->
<section class="section" style="background:var(--bg2);border-top:1px solid var(--border);border-bottom:1px solid var(--border)">
  <div class="container">
    <p class="section-label" style="text-align:center">Why Estate</p>
    <div class="divider center"></div>
    <h2 style="text-align:center;margin-bottom:3rem">
      Crafted for <em style="color:var(--gold);font-style:italic;">Discerning</em> Buyers
    </h2>
    <div style="display:grid;grid-template-columns:repeat(auto-fill,minmax(220px,1fr));gap:1.5rem">
      <c:forEach var="feat" items="${[['Verified Listings','Every property is manually verified by our team.',
        'M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z'],
        ['Instant Booking','Request a viewing online in under 60 seconds.',
        'M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z'],
        ['Expert Agents','Dedicated agents guide you through every step.',
        'M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0'],
        ['Best Price Match','We guarantee market-best pricing on all listings.',
        'M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z']]}">
        <div class="info-box scroll-fade" style="text-align:center">
          <svg width="36" height="36" fill="none" stroke="var(--gold)" stroke-width="1.5" viewBox="0 0 24 24" style="margin:0 auto 1rem">
            <path d="${feat[2]}"/>
          </svg>
          <h3 style="font-size:1.1rem;margin-bottom:0.5rem">${feat[0]}</h3>
          <p style="font-size:13px;color:var(--text-muted)">${feat[1]}</p>
        </div>
      </c:forEach>
    </div>
  </div>
</section>

<%@ include file="/WEB-INF/views/includes/footer.jsp" %>

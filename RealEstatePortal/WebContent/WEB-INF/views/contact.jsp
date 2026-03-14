<%-- /WEB-INF/views/contact.jsp — Served by ContactServlet --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Contact Us" />
<c:set var="activeNav" value="contact" />
<%@ include file="/WEB-INF/views/includes/header.jsp" %>

<div class="page-header">
  <div class="container">
    <p class="section-label">Get in Touch</p>
    <div class="divider"></div>
    <h1>Contact <em style="color:var(--gold);font-style:italic;">Our Team</em></h1>
  </div>
</div>

<div class="container section">
  <div style="display:grid;grid-template-columns:1fr 1.5fr;gap:3rem;align-items:start">

    <!-- ── Info ─────────────────────────────────────────── -->
    <div>
      <h2 style="margin-bottom:1rem">We'd love to <em style="color:var(--gold);font-style:italic;">hear</em> from you</h2>
      <p class="muted" style="line-height:1.8;margin-bottom:2rem">
        Whether you have questions about a listing, need help finding the right property, or simply want expert advice — our team is here for you.
      </p>
      <div style="display:flex;flex-direction:column;gap:1.2rem">
        <c:forEach var="info" items="${[
          ['📍','Address','24 Marine Drive, Mumbai 400020'],
          ['📞','Phone','+91 98765 43210'],
          ['✉','Email','hello@estate.in'],
          ['🕐','Hours','Mon–Sat, 9:00 AM – 7:00 PM']
        ]}">
          <div style="display:flex;gap:1rem;align-items:flex-start">
            <span style="font-size:1.3rem;width:32px;flex-shrink:0">${info[0]}</span>
            <div>
              <div style="font-size:11px;text-transform:uppercase;letter-spacing:0.1em;color:var(--text-muted);margin-bottom:2px">${info[1]}</div>
              <div style="font-size:14px">${info[2]}</div>
            </div>
          </div>
        </c:forEach>
      </div>
    </div>

    <!-- ── Form ──────────────────────────────────────────── -->
    <div class="info-box">
      <c:if test="${not empty success}">
        <div class="alert alert-success" data-dismiss>✓ ${success}</div>
      </c:if>
      <c:if test="${not empty error}">
        <div class="alert alert-error" data-dismiss>⚠ ${error}</div>
      </c:if>

      <form action="${pageContext.request.contextPath}/contact" method="post" data-validate>
        <div style="display:grid;grid-template-columns:1fr 1fr;gap:1rem">
          <div class="form-group">
            <label class="form-label">Full Name *</label>
            <input type="text" name="name" class="form-control" required
                   value="${name}" placeholder="Jane Smith">
          </div>
          <div class="form-group">
            <label class="form-label">Email *</label>
            <input type="email" name="email" class="form-control" required
                   value="${email}" placeholder="jane@email.com">
          </div>
        </div>
        <div style="display:grid;grid-template-columns:1fr 1fr;gap:1rem">
          <div class="form-group">
            <label class="form-label">Phone</label>
            <input type="tel" name="phone" class="form-control"
                   value="${phone}" placeholder="+91 99999 00000">
          </div>
          <div class="form-group">
            <label class="form-label">Subject</label>
            <input type="text" name="subject" class="form-control"
                   value="${subject}" placeholder="Property enquiry…">
          </div>
        </div>
        <div class="form-group">
          <label class="form-label">Message *</label>
          <textarea name="message" class="form-control" required
                    placeholder="Tell us how we can help…">${message}</textarea>
        </div>
        <button type="submit" class="btn btn-primary">✉ Send Message</button>
      </form>
    </div>
  </div>
</div>

<%@ include file="/WEB-INF/views/includes/footer.jsp" %>

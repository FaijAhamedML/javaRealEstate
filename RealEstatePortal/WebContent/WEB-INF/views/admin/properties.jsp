<%-- /WEB-INF/views/admin/properties.jsp — AdminPropertyServlet GET --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="/WEB-INF/views/includes/admin-header.jsp" %>

<div class="admin-layout">
  <%@ include file="/WEB-INF/views/admin/sidebar.jsp" %>
  <main class="admin-main">
    <div class="admin-topbar">
      <h1>Properties</h1>
      <a href="${pageContext.request.contextPath}/admin/properties?action=add" class="btn btn-primary btn-sm">+ Add Property</a>
    </div>

    <c:if test="${not empty param.added}">   <div class="alert alert-success" data-dismiss>✓ Property added.</div></c:if>
    <c:if test="${not empty param.updated}"> <div class="alert alert-success" data-dismiss>✓ Property updated.</div></c:if>
    <c:if test="${not empty param.deleted}"> <div class="alert alert-success" data-dismiss>✓ Property deleted.</div></c:if>
    <c:if test="${not empty error}">         <div class="alert alert-error" data-dismiss>⚠ ${error}</div></c:if>

    <div class="info-box">
      <div class="table-wrap">
        <table>
          <thead>
            <tr><th>#</th><th>Title</th><th>Type</th><th>City</th><th>Price</th><th>Status</th><th>Actions</th></tr>
          </thead>
          <tbody>
            <c:choose>
              <c:when test="${not empty properties}">
                <c:forEach var="p" items="${properties}">
                  <tr>
                    <td class="muted" style="font-size:12px">${p.id}</td>
                    <td>
                      <div style="font-weight:500">${p.title}</div>
                      <div class="muted" style="font-size:11px">${p.category}</div>
                    </td>
                    <td><span class="tag tag-${p.type == 'Sale' ? 'sale' : 'rent'}">${p.type}</span></td>
                    <td style="font-size:13px">${p.city}</td>
                    <td style="color:var(--gold);font-family:'Cormorant Garamond',serif;font-size:1rem">
                      ₹<fmt:formatNumber value="${p.price}" pattern="#,##,##0"/>
                    </td>
                    <td>
                      <span class="tag tag-${p.status == 'Available' ? 'available' : p.status == 'Sold' ? 'sold' : 'rented'}">${p.status}</span>
                    </td>
                    <td>
                      <div style="display:flex;gap:0.4rem;flex-wrap:wrap">
                        <a href="${pageContext.request.contextPath}/properties/detail?id=${p.id}"
                           class="btn btn-ghost btn-sm" target="_blank">View</a>
                        <a href="${pageContext.request.contextPath}/admin/properties?action=edit&id=${p.id}"
                           class="btn btn-outline btn-sm">Edit</a>
                        <form method="post" action="${pageContext.request.contextPath}/admin/properties" style="display:inline">
                          <input type="hidden" name="action" value="delete">
                          <input type="hidden" name="id" value="${p.id}">
                          <button type="submit" class="btn btn-danger btn-sm"
                                  data-confirm="Delete '${p.title}'? This cannot be undone.">Delete</button>
                        </form>
                      </div>
                    </td>
                  </tr>
                </c:forEach>
              </c:when>
              <c:otherwise>
                <tr><td colspan="7" style="text-align:center;padding:2rem;color:var(--text-muted)">No properties found. <a href="${pageContext.request.contextPath}/admin/properties?action=add" style="color:var(--gold)">Add one</a>.</td></tr>
              </c:otherwise>
            </c:choose>
          </tbody>
        </table>
      </div>
    </div>
  </main>
</div>
<%@ include file="/WEB-INF/views/includes/admin-footer.jsp" %>

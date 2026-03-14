<%-- /WEB-INF/views/admin/users.jsp — AdminUserServlet --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/views/includes/admin-header.jsp" %>

<div class="admin-layout">
  <%@ include file="/WEB-INF/views/admin/sidebar.jsp" %>
  <main class="admin-main">
    <div class="admin-topbar">
      <h1>Users</h1>
      <span class="muted" style="font-size:13px">${users.size()} registered</span>
    </div>

    <c:if test="${not empty success}"><div class="alert alert-success" data-dismiss>✓ ${success}</div></c:if>
    <c:if test="${not empty error}">  <div class="alert alert-error"   data-dismiss>⚠ ${error}</div></c:if>

    <div class="info-box">
      <div class="table-wrap">
        <table>
          <thead>
            <tr><th>#</th><th>Name</th><th>Email</th><th>Phone</th><th>Role</th><th>Joined</th><th>Actions</th></tr>
          </thead>
          <tbody>
            <c:choose>
              <c:when test="${not empty users}">
                <c:forEach var="u" items="${users}">
                  <tr>
                    <td class="muted" style="font-size:12px">${u.id}</td>
                    <td style="font-weight:500">${u.fullName}</td>
                    <td class="muted" style="font-size:13px">${u.email}</td>
                    <td class="muted" style="font-size:13px">${u.phone}</td>
                    <td>
                      <span class="tag tag-${u.role == 'admin' ? 'sold' : u.role == 'agent' ? 'sale' : 'rent'}" style="text-transform:capitalize">
                        ${u.role}
                      </span>
                    </td>
                    <td class="muted" style="font-size:12px">${u.createdAt}</td>
                    <td>
                      <c:if test="${u.id != sessionScope.loggedInUser.id}">
                        <div style="display:flex;gap:0.4rem;align-items:center">
                          <!-- Role switcher -->
                          <form method="post" action="${pageContext.request.contextPath}/admin/users" style="display:flex;gap:0.3rem">
                            <input type="hidden" name="action" value="role">
                            <input type="hidden" name="id" value="${u.id}">
                            <select name="role" class="form-control" style="padding:5px 8px;font-size:12px;height:auto">
                              <option value="user"  ${u.role == 'user'  ? 'selected' : ''}>User</option>
                              <option value="agent" ${u.role == 'agent' ? 'selected' : ''}>Agent</option>
                              <option value="admin" ${u.role == 'admin' ? 'selected' : ''}>Admin</option>
                            </select>
                            <button type="submit" class="btn btn-outline btn-sm">Set</button>
                          </form>
                          <!-- Delete -->
                          <form method="post" action="${pageContext.request.contextPath}/admin/users">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="id" value="${u.id}">
                            <button type="submit" class="btn btn-danger btn-sm"
                                    data-confirm="Delete user '${u.fullName}'?">Delete</button>
                          </form>
                        </div>
                      </c:if>
                      <c:if test="${u.id == sessionScope.loggedInUser.id}">
                        <span class="muted" style="font-size:12px">(you)</span>
                      </c:if>
                    </td>
                  </tr>
                </c:forEach>
              </c:when>
              <c:otherwise>
                <tr><td colspan="7" style="text-align:center;padding:2rem;color:var(--text-muted)">No users found.</td></tr>
              </c:otherwise>
            </c:choose>
          </tbody>
        </table>
      </div>
    </div>
  </main>
</div>
<%@ include file="/WEB-INF/views/includes/admin-footer.jsp" %>

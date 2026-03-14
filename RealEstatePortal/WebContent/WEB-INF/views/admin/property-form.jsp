<%-- /WEB-INF/views/admin/property-form.jsp — AdminPropertyServlet add/edit --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/views/includes/admin-header.jsp" %>

<div class="admin-layout">
  <%@ include file="/WEB-INF/views/admin/sidebar.jsp" %>
  <main class="admin-main">
    <div class="admin-topbar">
      <h1>${editMode ? 'Edit' : 'Add'} Property</h1>
      <a href="${pageContext.request.contextPath}/admin/properties" class="btn btn-outline btn-sm">← Back</a>
    </div>

    <c:if test="${not empty error}">
      <div class="alert alert-error" data-dismiss>⚠ ${error}</div>
    </c:if>

    <div class="info-box" style="max-width:900px">
      <form action="${pageContext.request.contextPath}/admin/properties" method="post" data-validate>
        <input type="hidden" name="action" value="${editMode ? 'edit' : 'add'}">
        <c:if test="${editMode}">
          <input type="hidden" name="id" value="${property.id}">
        </c:if>

        <div style="display:grid;grid-template-columns:1fr 1fr;gap:1rem">
          <div class="form-group" style="grid-column:1/-1">
            <label class="form-label">Property Title *</label>
            <input type="text" name="title" class="form-control" required
                   value="${property.title}" placeholder="e.g. Luxury 3BHK Apartment with Sea View">
          </div>
          <div class="form-group">
            <label class="form-label">Type *</label>
            <select name="type" class="form-control" required>
              <option value="Sale"  ${property.type == 'Sale'  ? 'selected' : ''}>For Sale</option>
              <option value="Rent"  ${property.type == 'Rent'  ? 'selected' : ''}>For Rent</option>
            </select>
          </div>
          <div class="form-group">
            <label class="form-label">Category *</label>
            <select name="category" class="form-control" required>
              <c:forEach var="cat" items="${['House','Apartment','Villa','Land','Commercial']}">
                <option value="${cat}" ${property.category == cat ? 'selected' : ''}>${cat}</option>
              </c:forEach>
            </select>
          </div>
          <div class="form-group">
            <label class="form-label">Price (₹) *</label>
            <input type="number" name="price" class="form-control" required min="0" step="0.01"
                   value="${property.price}" placeholder="e.g. 5000000">
          </div>
          <div class="form-group">
            <label class="form-label">Status</label>
            <select name="status" class="form-control">
              <option value="Available" ${property.status == 'Available' ? 'selected' : ''}>Available</option>
              <option value="Sold"      ${property.status == 'Sold'      ? 'selected' : ''}>Sold</option>
              <option value="Rented"    ${property.status == 'Rented'    ? 'selected' : ''}>Rented</option>
            </select>
          </div>
          <div class="form-group">
            <label class="form-label">Location / Address *</label>
            <input type="text" name="location" class="form-control" required
                   value="${property.location}" placeholder="e.g. 24 Marine Drive">
          </div>
          <div class="form-group">
            <label class="form-label">City *</label>
            <select name="city" class="form-control" required>
              <c:forEach var="c" items="${['Mumbai','Delhi','Bangalore','Hyderabad','Chennai','Pune','Noida','Kolkata','Ahmedabad','Jaipur']}">
                <option value="${c}" ${property.city == c ? 'selected' : ''}>${c}</option>
              </c:forEach>
            </select>
          </div>
          <div class="form-group">
            <label class="form-label">Bedrooms</label>
            <input type="number" name="bedrooms" class="form-control" min="0" max="20"
                   value="${property.bedrooms}" placeholder="0">
          </div>
          <div class="form-group">
            <label class="form-label">Bathrooms</label>
            <input type="number" name="bathrooms" class="form-control" min="0" max="20"
                   value="${property.bathrooms}" placeholder="0">
          </div>
          <div class="form-group">
            <label class="form-label">Area (sq. ft.)</label>
            <input type="number" name="area_sqft" class="form-control" min="0" step="0.01"
                   value="${property.areaSqft}" placeholder="e.g. 1200">
          </div>
          <div class="form-group">
            <label class="form-label">Image URL / Path</label>
            <input type="text" name="image_url" class="form-control"
                   value="${property.imageUrl}" placeholder="img/property.jpg or https://…">
          </div>
          <div class="form-group" style="grid-column:1/-1">
            <label class="form-label">Description</label>
            <textarea name="description" class="form-control" style="min-height:140px"
                      placeholder="Describe the property features, amenities, neighbourhood…">${property.description}</textarea>
          </div>
        </div>

        <div style="display:flex;gap:1rem;margin-top:0.5rem">
          <button type="submit" class="btn btn-primary">
            ${editMode ? '💾 Save Changes' : '+ Add Property'}
          </button>
          <a href="${pageContext.request.contextPath}/admin/properties" class="btn btn-outline">Cancel</a>
        </div>
      </form>
    </div>
  </main>
</div>
<%@ include file="/WEB-INF/views/includes/admin-footer.jsp" %>

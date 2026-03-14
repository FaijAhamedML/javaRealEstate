<%-- /WEB-INF/views/includes/footer.jsp --%>
<footer>
  <div class="container">
    <div class="footer-grid">
      <div>
        <div class="footer-brand">ES<span>.</span>TATE</div>
        <p class="footer-desc">Premium real estate listings for discerning buyers and renters. Find your perfect property with our curated selection.</p>
      </div>
      <div>
        <div class="footer-heading">Navigate</div>
        <ul class="footer-links">
          <li><a href="${pageContext.request.contextPath}/">Home</a></li>
          <li><a href="${pageContext.request.contextPath}/properties">Properties</a></li>
          <li><a href="${pageContext.request.contextPath}/contact">Contact</a></li>
        </ul>
      </div>
      <div>
        <div class="footer-heading">Account</div>
        <ul class="footer-links">
          <li><a href="${pageContext.request.contextPath}/login">Sign In</a></li>
          <li><a href="${pageContext.request.contextPath}/register">Register</a></li>
        </ul>
      </div>
      <div>
        <div class="footer-heading">Legal</div>
        <ul class="footer-links">
          <li><a href="#">Privacy Policy</a></li>
          <li><a href="#">Terms of Use</a></li>
        </ul>
      </div>
    </div>
    <div class="footer-bottom">
      <span>&copy; 2025 Estate Real Estate Portal. All rights reserved.</span>
      <span>Built with Java Servlets &amp; JSP</span>
    </div>
  </div>
</footer>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>

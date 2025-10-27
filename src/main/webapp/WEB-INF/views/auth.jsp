<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Đăng nhập / Đăng ký</title>
  <link rel="stylesheet" href="<c:url value='/assets/css/styles.css'/>">
</head>
<body>
  <%@ include file="_layout/header.jspf" %>

  <section class="container" style="max-width:880px; padding:32px 0;">
    <div class="auth-tabs">
      <a href="#" class="tab ${param.tab=='register' || requestScope.tab=='register' ? '' : 'active'}" onclick="show('login');return false;">Đăng nhập</a>
      <a href="#" class="tab ${param.tab=='register' || requestScope.tab=='register' ? 'active' : ''}" onclick="show('register');return false;">Đăng ký</a>
    </div>

    <c:if test="${not empty error}">
      <div class="alert">${error}</div>
    </c:if>

    <div class="auth-forms">
      <!-- LOGIN -->
      <form id="form-login" class="card ${param.tab=='register' || requestScope.tab=='register' ? 'hidden' : ''}"
            method="post" action="<c:url value='/login'/>">
        <h2>Đăng nhập</h2>
        <label>Email</label>
        <input type="email" name="email" required>
        <label>Mật khẩu</label>
        <input type="password" name="password" required minlength="6">
        <button class="btn primary" type="submit">Đăng nhập</button>
        <input type="hidden" name="next" value="${param.next}">
        
      </form>

      <!-- REGISTER -->
      <form id="form-register" class="card ${param.tab=='register' || requestScope.tab=='register' ? '' : 'hidden'}"
            method="post" action="<c:url value='/register'/>">
        <h2>Đăng ký</h2>
        <label>Họ và tên</label>
        <input type="text" name="name" required>
        <label>Email</label>
        <input type="email" name="email" required>
        <label>Mật khẩu</label>
        <input type="password" name="password" required minlength="6">
        <label>Nhập lại mật khẩu</label>
        <input type="password" name="repassword" required minlength="6">
        <button class="btn primary" type="submit">Tạo tài khoản</button>
        <input type="hidden" name="next" value="${param.next}">
        
      </form>
    </div>
  </section>

  <script>
    function show(which){
      document.getElementById('form-login').classList.toggle('hidden', which!=='login');
      document.getElementById('form-register').classList.toggle('hidden', which!=='register');
    }
  </script>

  <%@ include file="_layout/footer.jspf" %>
</body>
</html>

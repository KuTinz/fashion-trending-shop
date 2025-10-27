<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<fmt:setLocale value="vi_VN"/>

<%@ include file="_layout/header.jspf" %>

<main class="container checkout-success">
  <h1>Đặt hàng thành công</h1>
  <p>
    Cảm ơn bạn! Mã đơn hàng của bạn là
    <strong>
      <c:choose>
        <c:when test="${not empty orderNo}"> ${orderNo} </c:when>
        <c:when test="${not empty param.maHd}"> HD${param.maHd} </c:when>
        <c:otherwise>(không xác định)</c:otherwise>
      </c:choose>
    </strong>.
  </p>

  <c:choose>
    <c:when test="${not empty dbItems}">
      <table class="cart-table">
        <thead>
        <tr>
          <th>Sản phẩm</th>
          <th class="right">Đơn giá</th>
          <th class="right">Số lượng</th>
          <th class="right">Thành tiền</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${dbItems}" var="it">
          <tr>
            <td>${it.tenSp}</td>
            <td class="right">
              <fmt:formatNumber value="${it.donGia}" type="number"/> đ
            </td>
            <td class="right">${it.soLuong}</td>
            <td class="right">
              <fmt:formatNumber value="${it.thanhTien}" type="number"/> đ
            </td>
          </tr>
        </c:forEach>
        </tbody>
      </table>

      <div class="total-row">
        <span>Tổng cộng:</span>
        <strong class="money">
          <fmt:formatNumber value="${dbTotal}" type="number"/> đ
        </strong>
      </div>
    </c:when>

    <%-- Trường hợp cũ: nếu forward trực tiếp và còn giữ items/total trong request --%>
    <c:when test="${not empty items}">
      <table class="cart-table">
        <thead>
        <tr>
          <th>Sản phẩm</th>
          <th class="right">Đơn giá</th>
          <th class="right">Số lượng</th>
          <th class="right">Thành tiền</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${items}" var="it">
          <tr>
            <td>${it.product.name}</td>
            <td class="right">
              <fmt:formatNumber value="${it.product.price}" type="number"/> đ
            </td>
            <td class="right">${it.quantity}</td>
            <td class="right">
              <fmt:formatNumber value="${it.lineTotal}" type="number"/> đ
            </td>
          </tr>
        </c:forEach>
        </tbody>
      </table>

      <div class="total-row">
        <span>Tổng cộng:</span>
        <strong class="money">
          <fmt:formatNumber value="${total}" type="number"/> đ
        </strong>
      </div>
    </c:when>

    <c:otherwise>
      <p>Không tìm thấy chi tiết đơn hàng để hiển thị.</p>
    </c:otherwise>
  </c:choose>

  <div class="btns" style="margin-top:16px;">
    <a class="btn" href="${pageContext.request.contextPath}/home">Tiếp tục mua sắm</a>
    <a class="btn primary" href="${pageContext.request.contextPath}/cart">Xem giỏ hàng</a>
  </div>

  <hr>

  <section class="thanks">
    <h2>Cảm ơn bạn đã đặt hàng!</h2>
    <p>Chúng tôi sẽ liên hệ để xác nhận đơn hàng trong thời gian sớm nhất.</p>
    <p><a href="${pageContext.request.contextPath}/">Quay về trang chủ</a></p>
  </section>
</main>

<%@ include file="_layout/footer.jspf" %>

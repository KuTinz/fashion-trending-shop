<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt" %>
<fmt:setLocale value="vi_VN"/>

<%@ include file="_layout/header.jspf" %>

<section class="container cart">
  <h1>Giỏ hàng</h1>

  <c:choose>
    <c:when test="${empty items}">
      <p>Giỏ hàng của bạn đang trống.</p>
      <p><a class="btn" href="${pageContext.request.contextPath}/home">Tiếp tục mua sắm</a></p>
    </c:when>

    <c:otherwise>
      <!-- FORM DUY NHẤT: cập nhật nhiều dòng -->
      <form method="post" action="${pageContext.request.contextPath}/cart/update">
        <table class="cart-table">
          <thead>
          <tr>
            <th style="width:72px"></th>
            <th>Sản phẩm</th>
            <th>Đơn giá</th>
            <th>Số lượng</th>
            <th>Thành tiền</th>
            <th></th>
          </tr>
          </thead>
          <tbody>
          <c:forEach items="${items}" var="it">
            <tr>
              <td>
                <img class="thumb-sm"
                     src="${pageContext.request.contextPath}${it.product.imageUrl}"
                     alt="${it.product.name}">
              </td>
              <td>
                <div class="name">${it.product.name}</div>
                <div class="brand">${it.product.brand}</div>
                <input type="hidden" name="id" value="${it.product.id}"/>
              </td>
              <td><strong><fmt:formatNumber value="${it.product.price}" type="number"/> đ</strong></td>
              <td>
                <input class="qty" type="number" name="qty" value="${it.quantity}" min="1"/>
              </td>
              <td><strong><fmt:formatNumber value="${it.lineTotal}" type="number"/> đ</strong></td>
              <td>
                <a class="link danger"
                   href="${pageContext.request.contextPath}/cart/remove?id=${it.product.id}">Xóa</a>
              </td>
            </tr>
          </c:forEach>
          </tbody>
        </table>

        <div class="cart-actions">
          <a class="btn" href="${pageContext.request.contextPath}/home">← Tiếp tục mua sắm</a>
          <div class="spacer"></div>

          <div class="total">Tạm tính:
            <strong><fmt:formatNumber value="${subtotal}" type="number"/> đ</strong>
          </div>

          <button class="btn" type="submit">Cập nhật giỏ</button>

          <!-- THAY đổi: dùng LINK GET để đi tới trang checkout -->
          <a class="btn primary" href="${pageContext.request.contextPath}/checkout">Thanh toán</a>
        </div>
      </form>
    </c:otherwise>
  </c:choose>
</section>

<%@ include file="_layout/footer.jspf" %>

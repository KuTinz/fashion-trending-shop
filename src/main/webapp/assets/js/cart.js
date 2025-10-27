// cart.js (ES5 compatible) — Giữ CartDrawer + cập nhật giỏ bằng AJAX, không dùng ES6/ES2020
(function () {
  var ctx = window.APP_CTX || '';

  // ===== Cart Drawer (được gọi sau khi add to cart trong home.jsp) =====
  window.CartDrawer = window.CartDrawer || {};

  if (typeof window.CartDrawer.open !== 'function') {
    window.CartDrawer.open = function () {
      var drawer = document.querySelector('.cart-drawer');
      if (drawer) drawer.classList.add('open');
      var overlay = document.querySelector('.cart-overlay');
      if (overlay) overlay.classList.add('show');
    };
  }

  if (typeof window.CartDrawer.load !== 'function') {
    window.CartDrawer.load = function () {
      // Nếu bạn có endpoint mini-cart thì fetch và thay nội dung ở đây.
      // Để trống cũng không sao.
    };
  }

  // ===== Cập nhật giỏ bằng AJAX trên trang /cart =====
  document.addEventListener('DOMContentLoaded', function () {
    var form = document.getElementById('cartForm');
    if (!form) return; // chỉ chạy trên trang giỏ

    var btnUpdate = document.getElementById('btnUpdate');

    function formatMoney(n) {
      try {
        return new Intl.NumberFormat('vi-VN').format(n);
      } catch (e) {
        return n;
      }
    }

    form.addEventListener('submit', function (e) {
      e.preventDefault();

      if (btnUpdate) btnUpdate.disabled = true;

      var fd = new FormData(form);
      var params = new URLSearchParams(fd);

      fetch(ctx + '/cart/update', {
        method: 'POST',
        headers: { 'X-Requested-With': 'XMLHttpRequest' },
        body: params
      })
      .then(function (res) {
        if (!res.ok) throw new Error('HTTP ' + res.status);
        return res.json();
      })
      .then(function (data) {
        // Cập nhật từng dòng
        if (data.items && data.items.constructor === Array) {
          for (var i = 0; i < data.items.length; i++) {
            var it = data.items[i];
            var selector = 'tr[data-id="' + it.id + '"]';
            var row = document.querySelector(selector);
            if (!row) continue;

            var qtyInput = row.querySelector('input.qty');
            if (qtyInput) qtyInput.value = it.qty;

            var lineEl = row.querySelector('.line-money');
            if (lineEl) lineEl.textContent = formatMoney(it.line) + ' đ';
          }
        }

        // Cập nhật tạm tính
        var subtotalEl = document.getElementById('subtotal');
        if (subtotalEl) subtotalEl.textContent = formatMoney(data.total) + ' đ';
      })
      .catch(function (err) {
        console.error('Update cart failed, fallback submit:', err);
        // Fallback submit thường nếu AJAX lỗi
        form.submit();
      })
      .finally(function () {
        if (btnUpdate) btnUpdate.disabled = false;
      });
    });

    // Bấm Enter trong ô số lượng => submit cập nhật
    var qtyInputs = form.querySelectorAll('input.qty');
    for (var i = 0; i < qtyInputs.length; i++) {
      qtyInputs[i].addEventListener('keydown', function (ev) {
        if (ev.key === 'Enter') {
          ev.preventDefault();
          // Tương thích trình duyệt cũ: thử requestSubmit, nếu không có thì submit thường
          if (typeof form.requestSubmit === 'function') {
            form.requestSubmit();
          } else {
            form.submit();
          }
        }
      });
    }
  });
})();

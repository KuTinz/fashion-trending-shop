<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"  %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <title>Lookbook – Fashop</title>
  <link rel="stylesheet" href="<c:url value='/assets/css/styles.css'/>">

  <!-- Giữ nguyên style cũ + BỔ SUNG nhẹ cho các block mới -->
  <style>
    /* ====== Giữ nguyên style cũ của bạn ====== */
    .lb-hero img { width:100%; height:68vh; object-fit:cover; border-radius:16px; filter:brightness(0.72); }
    .lb-hero .overlay { position:absolute; inset:0; display:flex; align-items:center; justify-content:center; text-align:center; color:#fff; padding:0 2rem; }
    .lb-hero h1 { font-size: clamp(32px, 6vw, 64px); line-height:1.05; margin:0 0 .5rem; font-weight:800; }
    .lb-hero p.lead { opacity:.9; font-size:clamp(14px, 2.2vw, 18px); margin:0; }
    .lb-intro { max-width:900px; margin:48px auto 12px; padding:0 16px; line-height:1.9; font-size:18px; color:var(--text, #e7e7e7); }
    .lb-intro.light { color:#333; }
    .lb-gallery { display:grid; gap:16px; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); margin:28px auto 56px; padding:0 16px; max-width:1100px; }
    .lb-gallery .card { overflow:hidden; border-radius:14px; background:rgba(255,255,255,.04); box-shadow: 0 1px 8px rgba(0,0,0,.08); }
    .lb-gallery img { width:100%; height:320px; object-fit:cover; display:block; transition:transform .35s ease; }
    .lb-gallery .card:hover img { transform: scale(1.03);}
    .lb-quote { max-width:900px; margin:12px auto 48px; padding:0 16px; text-align:center; font-style:italic; opacity:.85; }

    /* ====== Bổ sung cho các block mới (rất mỏng, không ảnh hưởng cũ) ====== */
    .container-narrow { max-width:1100px; margin:0 auto; padding:0 16px; }
    .eyebrow { font-size:10px; letter-spacing:.18em; text-transform:uppercase; opacity:.7; }

    /* OUR PRICES */
    .lb-prices { display:grid; grid-template-columns: 1fr 1fr; gap:40px; align-items:center; margin:56px auto; }
    .bar-wrap { display:flex; align-items:flex-end; gap:56px; padding:12px 0; }
    .bar { width:110px; background:#ddd; border-radius:8px 8px 0 0; position:relative; }
    .bar:before { content:attr(data-price); position:absolute; top:-28px; left:50%; transform:translateX(-50%); font-size:14px; opacity:.7; }
    .bar--brand { height:220px; background:#d6cfc9; }
    .bar--retail{ height:360px; background:#bfb8b2; }
    .bar-label { text-align:center; margin-top:10px; opacity:.7; font-size:13px; }
    .lb-copy h3 { font-size:28px; margin:.25rem 0 .75rem; }

    /* EXPLORE */
    .lb-explore { margin:56px 0 64px; }
    .lb-explore h3 { text-align:center; margin:0 0 16px; font-size:22px; }
    .tile-grid { display:grid; gap:16px; grid-template-columns:repeat(3,1fr); }
    .tile { position:relative; overflow:hidden; border-radius:14px; background:#f5f5f5; }
    .tile img { width:100%; height:220px; object-fit:cover; display:block; transition:transform .35s ease; }
    .tile:hover img { transform:scale(1.03); }
    .tile .tlabel { position:absolute; bottom:0; left:0; right:0; padding:12px 14px; background:linear-gradient(180deg, transparent, rgba(0,0,0,.55)); color:#fff; font-weight:600; font-size:14px; }

    /* SPLIT sections */
    .split { display:grid; grid-template-columns:1.2fr 1fr; gap:32px; align-items:center; margin:56px auto; }
    .split.reverse { grid-template-columns:1fr 1.2fr; }
    .split img { width:100%; height:420px; object-fit:cover; border-radius:14px; display:block; }
    .split .copy h3 { font-size:28px; margin:4px 0 10px; }
    .split .copy p { line-height:1.85; opacity:.9; }

    @media (max-width: 960px){
      .lb-prices { grid-template-columns: 1fr; }
      .split, .split.reverse { grid-template-columns:1fr; }
      .split img { height:320px; }
      .tile-grid{ grid-template-columns:1fr; }
      .bar-wrap{ justify-content:center; gap:48px; }
    }
  </style>
</head>
<body>
<fmt:setLocale value="vi_VN"/>

<%@ include file="_layout/header.jspf" %>

<!-- ====== HERO (GIỮ NGUYÊN) ====== -->
<section class="hero lb-hero" style="position:relative;">
  <img src="<c:url value='/assets/img/lookbook/lookbook-banner.jpg'/>" alt="Lookbook banner">
  <div class="overlay">
    <div>
      <h1>Tin tưởng tạo nên khác biệt.</h1>
      <p class="lead">Exceptional quality · Ethical factories · Radical Transparency</p>
    </div>
  </div>
</section>

<!-- ====== INTRO (GIỮ NGUYÊN) ====== -->
<section class="lb-intro <c:out value='${requestScope.theme == "light" ? "light" : ""}'/>">
  <p>
    Tại <strong>Fashop</strong>, chúng tôi tin rằng lựa chọn đúng đắn cũng nên dễ dàng như khoác lên mình một chiếc áo vừa vặn.
    Vì thế, chúng tôi hợp tác với những nhà máy có đạo đức, chỉ chọn vật liệu tinh tuyển và chia sẻ minh bạch câu chuyện
    đằng sau từng sản phẩm – kể cả chi phí thực.
  </p>
  <p>Đó là cách làm mới. Chúng tôi gọi đó là <em>Minh bạch triệt để</em>.</p>
</section>

<!-- ====== (MỚI) OUR PRICES – giống block biểu đồ trong ảnh mẫu ====== -->
<section class="container-narrow lb-prices">
  <div>
    <div class="bar-wrap">
      <div>
        <div class="bar bar--brand" data-price="$30"></div>
        <div class="bar-label">Everlane T-shirt</div>
      </div>
      <div>
        <div class="bar bar--retail" data-price="$55"></div>
        <div class="bar-label">Traditional Retail</div>
      </div>
    </div>
  </div>
  <div class="lb-copy">
    <div class="eyebrow">OUR PRICES</div>
    <h3>Minh bạch tuyệt đối.</h3>
    <p>
      Chúng tôi tin khách hàng có quyền biết chi phí để làm ra quần áo.
      Vì vậy, Fashop công khai chi phí thực phía sau mỗi sản phẩm — vật liệu, nhân công, vận chuyển —
      rồi bán cho bạn không cộng mức đội giá truyền thống.
    </p>
  </div>
</section>

<!-- ====== (MỚI) EXPLORE MORE – 3 ô khám phá ====== -->
<section class="container-narrow lb-explore">
  <h3>Khám Phá Thêm</h3>
  <div class="tile-grid">
    <a class="tile" href="<c:url value='/home'/>">
      <img src="<c:url value='/assets/img/lookbook/explore-products.jpg'/>" alt="Sản phẩm">
      <div class="tlabel">Our Products</div>
    </a>
    <a class="tile" href="#">
      <img src="<c:url value='/assets/img/lookbook/explore-stores.jpg'/>" alt="Cửa hàng">
      <div class="tlabel">Our Stores</div>
    </a>
    <a class="tile" href="#">
      <img src="<c:url value='/assets/img/lookbook/explore-careers.jpg'/>" alt="Tuyển dụng">
      <div class="tlabel">Careers</div>
    </a>
  </div>
</section>



<!-- ====== (MỚI) SPLIT 2 – INSIDE / QUALITY ====== -->
<section class="container-narrow split reverse">
  <div class="copy">
    <div class="eyebrow">OUR QUALITY</div>
    <h3>Thiết kế bền bỉ theo thời gian.</h3>
    <p>
      Chúng tôi không chạy theo xu hướng ngắn hạn. Sản phẩm Fashop tập trung
      vào phom dáng tối giản và chất liệu cao cấp để bạn sử dụng bền bỉ qua nhiều năm.
    </p>
  </div>
  <img src="<c:url value='/assets/img/lookbook/quality.jpg'/>" alt="Chất lượng & chất liệu">
</section>



<!-- ====== QUOTE (GIỮ NGUYÊN) ====== -->
<p class="lb-quote">“Đẹp, tối giản và bền vững – đó là tinh thần của mỗi bộ sưu tập Fashop.”</p>

<%@ include file="_layout/footer.jspf" %>
</body>
</html>

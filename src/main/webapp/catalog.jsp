<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Каталог - Магазин БТ</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f5f5f5; }
        .header { background: #2c3e50; color: white; padding: 20px; text-align: center; }
        .nav { background: #34495e; padding: 10px; text-align: center; }
        .nav a { color: white; text-decoration: none; margin: 0 15px; padding: 5px 10px; }
        .nav a:hover { background: #2c3e50; border-radius: 5px; }
        .container { max-width: 1200px; margin: 20px auto; padding: 0 20px; }
        .filters { background: white; padding: 15px; border-radius: 10px; margin-bottom: 20px; box-shadow: 0 1px 3px rgba(0,0,0,0.1); }
        .filters a { display: inline-block; margin: 5px 10px 5px 0; padding: 8px 15px; background: #ecf0f1; text-decoration: none; color: #333; border-radius: 5px; }
        .filters a:hover { background: #3498db; color: white; }
        .products { display: grid; grid-template-columns: repeat(auto-fill, minmax(250px, 1fr)); gap: 20px; }
        .product-card { background: white; border-radius: 10px; overflow: hidden; box-shadow: 0 2px 5px rgba(0,0,0,0.1); transition: transform 0.3s; }
        .product-card:hover { transform: translateY(-5px); }
        .product-image { background: #ecf0f1; height: 200px; display: flex; align-items: center; justify-content: center; overflow: hidden; }
        .product-image img { width: 100%; height: 100%; object-fit: cover; }
        .product-info { padding: 15px; }
        .product-name { font-size: 18px; font-weight: bold; margin-bottom: 10px; }
        .product-price { color: #e74c3c; font-size: 22px; font-weight: bold; margin: 10px 0; }
        .product-desc { color: #666; font-size: 14px; margin-bottom: 15px; }
        .btn { display: inline-block; background: #3498db; color: white; padding: 10px 15px; text-decoration: none; border-radius: 5px; width: 100%; text-align: center; transition: background 0.3s; }
        .btn:hover { background: #2980b9; }
        .footer { background: #2c3e50; color: white; text-align: center; padding: 20px; margin-top: 30px; }
        .category-title { font-size: 28px; margin-bottom: 20px; color: #2c3e50; }
    </style>
</head>
<body>
    <div class="header">
        <h1>🏪 Магазин бытовой техники</h1>
    </div>

    <div class="nav">
        <a href="/shop/">Главная</a>
        <a href="/shop/catalog">Каталог</a>
        <a href="/shop/cart">🛒 Корзина</a>
    </div>

    <div class="container">
        <h1 class="category-title">
            <c:choose>
                <c:when test="${category == 'fridges'}">Холодильники</c:when>
                <c:when test="${category == 'washers'}">Стиральные машины</c:when>
                <c:when test="${category == 'microwaves'}">Микроволновки</c:when>
                <c:when test="${category == 'vacuums'}">Пылесосы</c:when>
                <c:otherwise>Все товары</c:otherwise>
            </c:choose>
        </h1>

        <div class="filters">
            <strong>Категории:</strong>
            <a href="/shop/catalog">Все</a>
            <a href="/shop/catalog?category=fridges">Холодильники</a>
            <a href="/shop/catalog?category=washers">Стиральные машины</a>
            <a href="/shop/catalog?category=microwaves">Микроволновки</a>
            <a href="/shop/catalog?category=vacuums">Пылесосы</a>
        </div>

        <div class="products">
            <c:forEach var="product" items="${products}">
                <div class="product-card">
                    <div class="product-image">
                        <img src="/shop/images/${product.image}"
                             alt="${product.name}"
                             style="width: 100%; height: 100%; object-fit: cover;">
                    </div>
                    <div class="product-info">
                        <div class="product-name">${product.name}</div>
                        <div class="product-price">${product.price} Br</div>
                        <div class="product-desc">${product.description}</div>
                        <a href="/shop/addToCart?id=${product.id}" class="btn">➕ В корзину</a>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>

    <div class="footer">
        <p>© 2026 Магазин бытовой техники</p>
    </div>
</body>
</html>
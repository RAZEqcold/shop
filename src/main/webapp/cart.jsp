<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Корзина - Магазин БТ</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f5f5f5; }
        .header { background: #2c3e50; color: white; padding: 20px; text-align: center; }
        .nav { background: #34495e; padding: 10px; text-align: center; }
        .nav a { color: white; text-decoration: none; margin: 0 15px; padding: 5px 10px; }
        .nav a:hover { background: #2c3e50; border-radius: 5px; }
        .container { max-width: 1000px; margin: 20px auto; padding: 0 20px; }
        .cart-table { width: 100%; background: white; border-radius: 10px; overflow: hidden; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        .cart-table th, .cart-table td { padding: 15px; text-align: left; border-bottom: 1px solid #ddd; }
        .cart-table th { background: #34495e; color: white; }
        .cart-table td:last-child { text-align: center; }
        .cart-total { background: white; padding: 20px; margin-top: 20px; border-radius: 10px; text-align: right; font-size: 24px; font-weight: bold; }
        .cart-total span { color: #e74c3c; }
        .empty-cart { text-align: center; padding: 50px; background: white; border-radius: 10px; }
        .btn { display: inline-block; background: #e74c3c; color: white; padding: 8px 12px; text-decoration: none; border-radius: 5px; font-size: 12px; }
        .btn:hover { background: #c0392b; }
        .btn-checkout { background: #27ae60; padding: 15px 30px; font-size: 18px; margin-left: 20px; }
        .btn-checkout:hover { background: #219a52; }
        .footer { background: #2c3e50; color: white; text-align: center; padding: 20px; margin-top: 30px; }
        .cart-actions { text-align: right; margin-top: 20px; }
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
        <h1>🛒 Корзина</h1>

        <c:choose>
            <c:when test="${empty cart}">
                <div class="empty-cart">
                    <h2>Корзина пуста</h2>
                    <p>Добавьте товары в корзину из <a href="/shop/catalog">каталога</a></p>
                </div>
            </c:when>
            <c:otherwise>
                <table class="cart-table">
                    <tr>
                        <th>Товар</th>
                        <th>Цена</th>
                        <th>Количество</th>
                        <th>Сумма</th>
                        <th></th>
                    </tr>
                    <c:forEach var="item" items="${cart}">
                        <tr>
                            <td>${item.product.name}</td>
                            <td>${item.product.price} Br</td>
                            <td>${item.quantity}</td>
                            <td>${item.total} Br</td>
                            <td><a href="/shop/removeFromCart?id=${item.product.id}" class="btn">❌ Удалить</a></td>
                        </tr>
                    </c:forEach>
                </table>

                <div class="cart-total">
                    Итого: <span>${total} Br</span>
                </div>

                <div class="cart-actions">
                    <a href="/shop/catalog" class="btn-checkout" style="background:#3498db">➕ Продолжить покупки</a>
                    <a href="#" class="btn-checkout" onclick="alert('Спасибо за покупку! (Демо-режим)'); return false;">✅ Оформить заказ</a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <div class="footer">
        <p>© 2026 Магазин бытовой техники</p>
    </div>
</body>
</html>
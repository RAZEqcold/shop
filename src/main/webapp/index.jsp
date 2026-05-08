<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Магазин БТ - Главная</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f5f5f5; }
        .header { background: #2c3e50; color: white; padding: 20px; text-align: center; }
        .nav { background: #34495e; padding: 10px; text-align: center; }
        .nav a { color: white; text-decoration: none; margin: 0 15px; padding: 5px 10px; }
        .nav a:hover { background: #2c3e50; border-radius: 5px; }
        .container { max-width: 1200px; margin: 20px auto; padding: 0 20px; }
        .hero { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 60px; text-align: center; border-radius: 10px; margin-bottom: 30px; }
        .hero h1 { font-size: 48px; margin-bottom: 20px; }
        .hero p { font-size: 20px; }
        .categories { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; margin-top: 30px; }
        .category-card { background: white; padding: 30px; text-align: center; border-radius: 10px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); text-decoration: none; color: #333; transition: transform 0.3s; display: block; }
        .category-card:hover { transform: translateY(-5px); box-shadow: 0 5px 15px rgba(0,0,0,0.2); }
        .category-card h3 { font-size: 24px; margin-bottom: 10px; }
        .category-card p { color: #666; }
        .footer { background: #2c3e50; color: white; text-align: center; padding: 20px; margin-top: 30px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>🏪 Магазин бытовой техники</h1>
        <p>Лучшая техника по лучшим ценам</p>
    </div>

    <div class="nav">
        <a href="/shop/">Главная</a>
        <a href="/shop/catalog">Каталог</a>
        <a href="/shop/cart">🛒 Корзина</a>
    </div>

    <div class="container">
        <div class="hero">
            <h1>Добро пожаловать!</h1>
            <p>Лучшая бытовая техника для вашего дома</p>
        </div>

        <h2>Категории товаров</h2>
        <div class="categories">
            <a href="/shop/catalog?category=fridges" class="category-card">
                <h3>🧊 Холодильники</h3>
                <p>Свежесть и сохранность продуктов</p>
            </a>
            <a href="/shop/catalog?category=washers" class="category-card">
                <h3>👕 Стиральные машины</h3>
                <p>Чистота без хлопот</p>
            </a>
            <a href="/shop/catalog?category=microwaves" class="category-card">
                <h3>🍿 Микроволновки</h3>
                <p>Быстрый разогрев и приготовление</p>
            </a>
            <a href="/shop/catalog?category=vacuums" class="category-card">
                <h3>🧹 Пылесосы</h3>
                <p>Чистота в каждом углу</p>
            </a>
        </div>
    </div>

    <div class="footer">
        <p>© 2026 Магазин бытовой техники | Все права защищены</p>
    </div>
</body>
</html>
package util;

import model.Product;
import java.util.ArrayList;
import java.util.List;

public class ProductData {
    private static List<Product> products = new ArrayList<>();

    static {
        // Холодильники
        products.add(new Product(1, "Холодильник Samsung", "fridges", 499, "samsung_fridge.jpg", "Объем 350л, No Frost, LED подсветка"));
        products.add(new Product(2, "Холодильник LG", "fridges", 459, "lg_fridge.jpg", "Инверторный компрессор, 320л"));
        products.add(new Product(3, "Холодильник Bosch", "fridges", 629, "bosch_fridge.jpg", "FreshSense, 400л, суперзаморозка"));

        // Стиральные машины
        products.add(new Product(4, "Стиральная машина Samsung", "washers", 349, "samsung_wash.jpg", "8кг, 1200 об/мин, инвертор"));
        products.add(new Product(5, "Стиральная машина LG", "washers", 329, "lg_wash.jpg", "9кг, TurboWash, 1400 об/мин"));
        products.add(new Product(6, "Стиральная машина Indesit", "washers", 249, "indesit_wash.jpg", "6кг, быстрая стирка 30мин"));

        // Микроволновки
        products.add(new Product(7, "Микроволновка Samsung", "microwaves", 89, "samsung_microwave.jpg", "23л, гриль, разморозка"));
        products.add(new Product(8, "Микроволновка LG", "microwaves", 79, "lg_microwave.jpg", "20л, сенсорное управление"));
        products.add(new Product(9, "Микроволновка Panasonic", "microwaves", 119, "panasonic_microwave.jpg", "27л, инверторная, пароварка"));

        // Пылесосы
        products.add(new Product(10, "Пылесос Samsung", "vacuums", 159, "samsung_vacuum.jpg", "2000Вт, HEPA фильтр, турбощетка"));
        products.add(new Product(11, "Пылесос Thomas", "vacuums", 199, "thomas_vacuum.jpg", "Aqua Box, для влажной уборки"));
    }

    public static List<Product> getAllProducts() {
        return new ArrayList<>(products);
    }

    public static Product getProductById(int id) {
        for (Product p : products) {
            if (p.getId() == id) return p;
        }
        return null;
    }

    public static List<Product> getProductsByCategory(String category) {
        List<Product> result = new ArrayList<>();
        for (Product p : products) {
            if (p.getCategory().equals(category)) result.add(p);
        }
        return result;
    }

    public static List<String> getAllCategories() {
        List<String> categories = new ArrayList<>();
        for (Product p : products) {
            if (!categories.contains(p.getCategory())) categories.add(p.getCategory());
        }
        return categories;
    }
}
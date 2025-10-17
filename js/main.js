(function () {
    'use strict';

    function getCart() {
        try {
            return JSON.parse(localStorage.getItem('cart')) || [];
        } catch (_) {
            return [];
        }
    }

    function saveCart(cart) {
        localStorage.setItem('cart', JSON.stringify(cart));
    }

    function addToCart(name, price) {
        var cart = getCart();
        var existing = cart.find(function (item) { return item.name === name; });
        if (existing) {
            existing.quantity += 1;
        } else {
            cart.push({ name: name, price: price, quantity: 1 });
        }
        saveCart(cart);
        try {
            alert(name + ' added to cart!');
        } catch (_) {}
        updateCartCount();
    }

    function updateCartCount() {
        var cart = getCart();
        var total = cart.reduce(function (sum, item) { return sum + (item.quantity || 0); }, 0);
        var cartLink = document.querySelector('a[href="cart.html"]');
        if (!cartLink) return;
        if (total > 0) {
            cartLink.innerHTML = '<i class="fas fa-shopping-cart"></i> Cart (' + total + ')';
        } else {
            cartLink.innerHTML = '<i class="fas fa-shopping-cart"></i> Cart';
        }
    }

    function showCategory(category) {
        var productsData = window.products;
        if (!productsData || !productsData[category]) return;

        var categoryProducts = document.getElementById('category-products');
        var categoryTitle = document.getElementById('category-title');
        var categoryItems = document.getElementById('category-items');
        if (!categoryProducts || !categoryTitle || !categoryItems) return;

        categoryTitle.textContent = category.charAt(0).toUpperCase() + category.slice(1);
        categoryItems.innerHTML = '';

        productsData[category].forEach(function (product) {
            var productCard = document.createElement('div');
            productCard.className = 'product-card';
            productCard.innerHTML =
                '<img src="' + (product.image && product.image.indexOf('images/') === 0 ? product.image : ('images/' + product.image)) + '" alt="' + product.name + '" class="product-image" onerror="this.src=\'images/placeholder.jpg\'">' +
                '<div class="product-info">' +
                '<h3>' + product.name + '</h3>' +
                '<p>' + (product.description || '') + '</p>' +
                '<div class="product-price">$' + Number(product.price).toFixed(2) + '</div>' +
                '<button class="btn" onclick="addToCart(\'' + String(product.name).replace(/'/g, "\\'") + '\',' + Number(product.price) + ')">Add to Cart</button>' +
                '</div>';
            categoryItems.appendChild(productCard);
        });

        categoryProducts.style.display = 'block';
        try { categoryProducts.scrollIntoView({ behavior: 'smooth' }); } catch (_) {}
    }

    function hideCategory() {
        var el = document.getElementById('category-products');
        if (el) el.style.display = 'none';
    }

    document.addEventListener('DOMContentLoaded', function () {
        updateCartCount();
    });

    window.addToCart = addToCart;
    window.updateCartCount = updateCartCount;
    window.showCategory = showCategory;
    window.hideCategory = hideCategory;
})();



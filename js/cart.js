(function () {
    'use strict';

    var cart = [];

    function loadCart() {
        try {
            cart = JSON.parse(localStorage.getItem('cart')) || [];
        } catch (_) {
            cart = [];
        }
    }

    function saveCart() {
        localStorage.setItem('cart', JSON.stringify(cart));
    }

    function updateCartCount() {
        var totalItems = cart.reduce((sum, item) => sum + (item.quantity || 0), 0);
        var cartLink = document.querySelector('a[href="cart.html"]');
        if (cartLink && totalItems > 0) {
            cartLink.innerHTML = '<i class="fas fa-shopping-cart"></i> Cart (' + totalItems + ')';
        } else if (cartLink) {
            cartLink.innerHTML = '<i class="fas fa-shopping-cart"></i> Cart';
        }
    }

    function renderCart() {
        var emptyCart = document.getElementById('empty-cart');
        var cartItems = document.getElementById('cart-items');
        var cartSummary = document.getElementById('cart-summary');

        if (!emptyCart || !cartItems || !cartSummary) return;

        if (cart.length === 0) {
            emptyCart.style.display = 'block';
            cartItems.style.display = 'none';
            cartSummary.style.display = 'none';
            return;
        }

        emptyCart.style.display = 'none';
        cartItems.style.display = 'block';
        cartSummary.style.display = 'block';

        cartItems.innerHTML = '';
        cart.forEach(function (item, index) {
            var cartItem = document.createElement('div');
            cartItem.className = 'cart-items';

            cartItem.innerHTML = `
                <img src="${item.image || 'images/l5.jpg'}" 
                    alt="${item.name}" 
                    class="cart-item-image"
                    onerror="this.onerror=null; this.src='images/l5.jpg';">
                <div class="cart-item-info">
                    <h4>${item.name}</h4>
                    <p>Quantity: ${item.quantity}</p>
                </div>
                <div class="cart-item-price">$${(item.price * item.quantity).toFixed(2)}</div>
                <div class="cart-qty-controls">
                    <button class="cart-qty-btn" onclick="updateQuantity(${index}, ${item.quantity - 1})">-</button>
                    <span>${item.quantity}</span>
                    <button class="cart-qty-btn" onclick="updateQuantity(${index}, ${item.quantity + 1})">+</button>
                    <button class="cart-remove-btn" onclick="removeItem(${index})">
                        <i class="fas fa-trash"></i>
                    </button>
                </div>
            `;

            cartItems.appendChild(cartItem);
        });

        var subtotal = cart.reduce((sum, item) => sum + (Number(item.price) * Number(item.quantity)), 0);
        var shipping = subtotal > 500 ? 0 : 25;
        var total = subtotal + shipping;

        var subtotalEl = document.getElementById('subtotal');
        var shippingEl = document.getElementById('shipping');
        var totalEl = document.getElementById('total');

        if (subtotalEl) subtotalEl.textContent = '$' + subtotal.toFixed(2);
        if (shippingEl) shippingEl.textContent = shipping === 0 ? 'FREE' : '$' + shipping.toFixed(2);
        if (totalEl) totalEl.textContent = '$' + total.toFixed(2);
    }

    function updateQuantity(index, newQuantity) {
        if (newQuantity <= 0) {
            removeItem(index);
            return;
        }
        cart[index].quantity = newQuantity;
        saveCart();
        renderCart();
        updateCartCount();
    }

    function removeItem(index) {
        cart.splice(index, 1);
        saveCart();
        renderCart();
        updateCartCount();
    }

    function proceedToCheckout() {
        if (cart.length === 0) {
            alert('Your cart is empty!');
            return;
        }
        var user;
        try { user = JSON.parse(localStorage.getItem('currentUser')); } catch (_) { user = null; }
        if (!user) {
            alert('Please login to proceed with checkout');
            window.location.href = 'login.html';
            return;
        }
        alert('Thank you for your order! Your items will be shipped within 2-3 business days.');
        cart = [];
        saveCart();
        renderCart();
        updateCartCount();
    }

    document.addEventListener('DOMContentLoaded', function () {
        loadCart();
        renderCart();
        updateCartCount();
    });

    // Expose functions for inline HTML event handlers
    window.updateQuantity = updateQuantity;
    window.removeItem = removeItem;
    window.proceedToCheckout = proceedToCheckout;
})();


    

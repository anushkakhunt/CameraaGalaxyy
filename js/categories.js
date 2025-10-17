// Categories page script
// Provides: products, showCategory, hideCategory, addToCart, updateCartCount

// Product data organized by categories
window.products = {
    cameras: [
         { name: "Canon EOS R5", price: 3899, image: "images/c1.webp", description: "Professional mirrorless camera with 45MP sensor" },
         { name: "Sony A7 IV", price: 2498, image: "images/c2.jpg", description: "Full-frame mirrorless camera with 33MP sensor" },
         { name: "Nikon Z9", price: 5499, image: "images/c3.jpg", description: "Flagship mirrorless camera with 45.7MP sensor" },
        //  { name: "Canon EOS 5D Mark IV", price: 2499, image: "images/c4.jpg", description: "Professional DSLR with 30.4MP sensor" },
        //  { name: "Sony A7R V", price: 3898, image: "images/c5.webp", description: "High-resolution mirrorless with 61MP sensor" },
        //  { name: "Fujifilm X-T5", price: 1699, image: "images/c6.webp", description: "Compact mirrorless with 40.2MP sensor" }
    ],
    lenses: [
        { name: "Canon RF 24-70mm f/2.8L", price: 2299, image: "images/l1.webp", description: "Professional zoom lens with constant f/2.8 aperture" },
        { name: "Sony FE 85mm f/1.4 GM", price: 1798, image: "images/l2.jpg", description: "Premium portrait lens with exceptional bokeh" },
        { name: "Nikon Z 70-200mm f/2.8 VR S", price: 2596, image: "images/l3.jpg", description: "Professional telephoto zoom lens" },
        // { name: "Canon RF 50mm f/1.2L", price: 2299, image: "images/l4.webp", description: "Ultra-fast prime lens for portraits" },
        // { name: "Sony FE 24-105mm f/4 G OSS", price: 1198, image: "images/l5.jpg", description: "Versatile zoom lens with image stabilization" },
        // { name: "Sigma 35mm f/1.4 Art", price: 899, image: "images/l6.jpeg", description: "Sharp wide-angle prime lens" }
    ],
    accessories: [
        { name: "Manfrotto Carbon Fiber Tripod", price: 599, image: "images/ac1.webp", description: "Professional carbon fiber tripod with ball head" },
        { name: "Peak Design Camera Strap", price: 59, image: "images/ac2.webp", description: "Comfortable and secure camera strap" },
        { name: "SanDisk 128GB CFexpress Card", price: 199, image: "images/ac3.webp", description: "High-speed memory card for professional cameras" },
        // { name: "Lowepro ProTactic 450 AW", price: 249, image: "images/ac4.jpg", description: "Professional camera backpack" },
        // { name: "B+W UV Filter 77mm", price: 89, image: "images/ac5.jpg", description: "High-quality UV protection filter" },
        // { name: "Canon Battery Pack LP-E6NH", price: 79, image: "images/ac6.webp", description: "High-capacity rechargeable battery" }
    ],
    lighting: [
        { name: "Godox AD600Pro", price: 599, image: "images/li1.jpg", description: "Professional studio strobe light" },
        { name: "Canon Speedlite 600EX II-RT", price: 549, image: "images/li2.webp", description: "Professional camera flash" },
        { name: "Westcott 5-in-1 Reflector", price: 49, image: "images/li3.jpg", description: "Versatile lighting modifier" },
        // { name: "Aputure Light Storm 300D", price: 399, image: "images/li4.jpg", description: "LED continuous light" },
        // { name: "Manfrotto Light Stand", price: 89, image: "images/light5.jpg", description: "Heavy-duty light stand" },
        // { name: "Rogue FlashBender", price: 79, image: "images/light6.jpg", description: "Portable light modifier" }
    ],
    audio: [
        { name: "Rode VideoMic Pro Plus", price: 329, image: "images/au3.webp", description: "Professional on-camera microphone" },
        { name: "Zoom H6 Handy Recorder", price: 399, image: "images/au2.webp", description: "6-track portable audio recorder" },
        //{ name: "Sennheiser MKE 600", price: 199, image: "images/audio3.jpg", description: "Shotgun microphone for video" },
        { name: "Rode Wireless GO II", price: 249, image: "images/au1.jpg", description: "Wireless microphone system" },
        // { name: "Audio-Technica ATR2100x-USB", price: 99, image: "images/audio5.jpg", description: "Dynamic USB microphone" },
        // { name: "Deity V-Mic D3", price: 149, image: "images/audio6.jpg", description: "Directional on-camera microphone" }
    ],
    storage: [
        //{ name: "SanDisk 256GB SDXC Card", price: 89, image: "images/storage1.jpg", description: "High-speed SD memory card" },
        { name: "Samsung T7 Portable SSD 1TB", price: 149, image: "images/s1.jpeg", description: "Fast portable solid state drive" },
        //{ name: "Lexar 128GB CFexpress Card", price: 299, image: "images/storage3.jpg", description: "Professional CFexpress memory card" },
         { name: "LaCie 2TB External HDD", price: 79, image: "images/s2.webp", description: "Rugged external hard drive" },
        // { name: "ProGrade 64GB UHS-II Card", price: 59, image: "images/storage5.jpg", description: "High-performance SD card" },
        { name: "OWC ThunderBay 4 Mini", price: 399, image: "images/s3.jpg", description: "4-bay external storage enclosure" }
    ]
};

function showCategory(category) {
    const categoryProducts = document.getElementById('category-products');
    const categoryTitle = document.getElementById('category-title');
    const categoryItems = document.getElementById('category-items');
    if (!window.products || !window.products[category] || !categoryProducts || !categoryTitle || !categoryItems) return;

    categoryTitle.textContent = category.charAt(0).toUpperCase() + category.slice(1);
    categoryItems.innerHTML = '';

    window.products[category].forEach(product => {
        const productCard = document.createElement('div');
        productCard.className = 'product-card';
        const imgSrc = product.image || 'images/c1.webp'; // fallback if not defined
        productCard.innerHTML = `
            <img src="${imgSrc}" alt="${product.name}" class="product-image" onerror="this.src='images/c1.webp'">
            <div class="product-info">
                <h3>${product.name}</h3>

            <div class="product-info">
                <h3>${product.name}</h3>

                <p>${product.description || ''}</p>
                <div class="product-price">$${Number(product.price).toFixed(2)}</div>
                <button class="btn" onclick="addToCart('${String(product.name).replace(/'/g, "\\'")}', ${Number(product.price)})">Add to Cart</button>
            </div>
        `;
        categoryItems.appendChild(productCard);
    });

    categoryProducts.style.display = 'block';
    try { categoryProducts.scrollIntoView({ behavior: 'smooth' }); } catch (_) {}
}

function hideCategory() {
    const el = document.getElementById('category-products');
    if (el) el.style.display = 'none';
}

function addToCart(name, price) {
    let cart;
    try {
        cart = JSON.parse(localStorage.getItem('cart')) || [];
    } catch (_) {
        cart = [];
    }
    const existingItem = cart.find(item => item.name === name);
    if (existingItem) {
        existingItem.quantity += 1;
    } else {
        cart.push({ name, price, quantity: 1 });
    }
    localStorage.setItem('cart', JSON.stringify(cart));
    try { alert(`${name} added to cart!`); } catch (_) {}
    updateCartCount();
}

function updateCartCount() {
    let cart = [];
    try { cart = JSON.parse(localStorage.getItem('cart')) || []; } catch (_) {}
    const totalItems = cart.reduce((sum, item) => sum + (item.quantity || 0), 0);
    const cartLink = document.querySelector('a[href="cart.html"]');
    if (cartLink && totalItems > 0) {
        cartLink.innerHTML = `<i class="fas fa-shopping-cart"></i> Cart (${totalItems})`;
    } else if (cartLink) {
        cartLink.innerHTML = `<i class="fas fa-shopping-cart"></i> Cart`;
    }
}

// Initialize cart count on page load
if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', updateCartCount);
} else {
    updateCartCount();
}
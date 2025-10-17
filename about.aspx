<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="about.aspx.cs" Inherits="CameraaGalaxyy.about" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content5" runat="server" contentplaceholderid="ContentPlaceHolder1">
                <!DOCTYPE html>
                <html>
                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0"><title>Camera Galaxy - Premium Camera Store</title>
                    <link rel="stylesheet" href="css/style.css">
                    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
                </head>
                <body>
                    <header>
                        <nav>
                            <a href="index.html" class="logo"><i class="fas fa-camera"></i>Camera Galaxy </a>
                            <ul class="nav-links">
                                <li><a href="Home.aspx">Home</a></li>
                                <li><a href="about.aspx">About</a></li>
                                <li><a href="Categories.aspx">Product</a></li>
                                <li><a href="services.aspx">Services</a></li>
                                <li><a href="contact.aspx">Contact</a></li>
                                <li><a href="Cart.aspx"><i class="fas fa-shopping-cart"></i>Cart</a></li>
                                <li><a href="login.aspx"><i class="fas fa-user"></i>Login</a></li>
                            </ul>
                        </nav>
                    </header>
</asp:Content>
<asp:Content ID="Content6" runat="server" contentplaceholderid="ContentPlaceHolder2">
    <main>
        <section class="hero" style="height: 40vh;">
            <div class="hero-content">
                <h1>About Camera Galaxy</h1>
                <p>Your trusted partner in photography excellence</p>
            </div>
        </section>

        <section style="margin: 3rem 0;">
            <div style="max-width: 800px; margin: 0 auto; text-align: center;">
                <h2 style="margin-bottom: 2rem; color: #333;">Our Story</h2>
                <p style="font-size: 1.1rem; line-height: 1.8; margin-bottom: 2rem;">
                    Founded in 2010, Camera Galaxy has been at the forefront of photography equipment retail, 
                    serving both amateur photographers and professional studios worldwide. We started with a 
                    simple mission: to provide photographers with access to the finest cameras, lenses, and 
                    accessories while offering unparalleled customer service and expertise.
                </p>
                <p style="font-size: 1.1rem; line-height: 1.8; margin-bottom: 2rem;">
                    Over the years, we've built strong relationships with leading manufacturers like Canon, 
                    Sony, Nikon, and many others, ensuring our customers always have access to the latest 
                    and most innovative photography equipment. Our team of photography experts is passionate 
                    about helping you capture the perfect shot.
                </p>
            </div>
        </section>

        <section style="margin: 3rem 0;">
            <h2 style="text-align: center; margin-bottom: 2rem; color: #333;">Our Values</h2>
            <div class="products-grid">
                <div class="product-card" style="text-align: center;">
                    <i class="fas fa-star" style="font-size: 3rem; color: #ffd700; margin-bottom: 1rem;"></i>
                    <h3>Quality First</h3>
                    <p>We only stock authentic, high-quality products from reputable manufacturers. Every item is carefully inspected before reaching our customers.</p>
                </div>
                <div class="product-card" style="text-align: center;">
                    <i class="fas fa-users" style="font-size: 3rem; color: #667eea; margin-bottom: 1rem;"></i>
                    <h3>Customer Focus</h3>
                    <p>Our customers are at the heart of everything we do. We provide personalized service and expert advice to help you make the right choice.</p>
                </div>
                <div class="product-card" style="text-align: center;">
                    <i class="fas fa-lightbulb" style="font-size: 3rem; color: #ff6b6b; margin-bottom: 1rem;"></i>
                    <h3>Innovation</h3>
                    <p>We stay ahead of the curve, constantly updating our inventory with the latest photography technology and trends.</p>
                </div>
            </div>
        </section>

        <section style="margin: 3rem 0;">
            <h2 style="text-align: center; margin-bottom: 2rem; color: #333;">Our Team</h2>
            <div class="products-grid">
                <div class="product-card" style="text-align: center;">
                    <img src="images/John Smith.jpg" alt="John Smith" style="width: 150px; height: 150px; border-radius: 50%; object-fit: cover; margin: 0 auto 1rem;">
                    <h3>John Smith</h3>
                    <p style="color: #667eea; font-weight: bold;">CEO & Founder</p>
                    <p>Professional photographer with 20+ years of experience. Passionate about helping others discover their creative potential.</p>
                </div>
                <div class="product-card" style="text-align: center;">
                    <img src="images/Sarah Johnson.jpg" alt="Sarah Johnson" style="width: 150px; height: 150px; border-radius: 50%; object-fit: cover; margin: 0 auto 1rem;">
                    <h3>Sarah Johnson</h3>
                    <p style="color: #667eea; font-weight: bold;">Head of Sales</p>
                    <p>Expert in camera technology and customer relations. Always ready to help you find the perfect equipment for your needs.</p>
                </div>
                <div class="product-card" style="text-align: center;">
                    <img src="images/Mike Chen.jpg" alt="Mike Chen" style="width: 150px; height: 150px; border-radius: 50%; object-fit: cover; margin: 0 auto 1rem;">
                    <h3>Mike Chen</h3>
                    <p style="color: #667eea; font-weight: bold;">Technical Specialist</p>
                    <p>Camera repair and maintenance expert. Ensures all our products meet the highest standards of quality and performance.</p>
                </div>
            </div>
        </section>

        <%--<section style="margin: 3rem 0; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 3rem; border-radius: 10px; text-align: center;">
            <h2 style="margin-bottom: 1rem;">Join Our Community</h2>
            <p style="font-size: 1.1rem; margin-bottom: 2rem;">
                Be part of a community of passionate photographers. Get exclusive deals, photography tips, 
                and early access to new products.
            </p>
            <a href="contact.html" class="btn" style="background: white; color: #667eea;">Get in Touch</a>
        </section>--%>
    </main>

</asp:Content>
<asp:Content ID="Content7" runat="server" contentplaceholderid="ContentPlaceHolder3">
    <footer>
        <p>
            &copy; 2024 Camera Galaxy. All rights reserved. | Premium Camera Store</p>
    </footer>

                <script>
        // Simple cart functionality
        let cart = JSON.parse(localStorage.getItem('cart')) || [];

        function addToCart(name, price) {
            const item = { name, price, quantity: 1 };
            const existingItem = cart.find(item => item.name === name);
            
            if (existingItem) {
                existingItem.quantity += 1;
            } else {
                cart.push(item);
            }
            
            localStorage.setItem('cart', JSON.stringify(cart));
            alert(`${name} added to cart!`);
        }

        // Update cart count in navigation
        function updateCartCount() {
            const totalItems = cart.reduce((sum, item) => sum + item.quantity, 0);
            const cartLink = document.querySelector('a[href="cart.html"]');
            if (cartLink && totalItems > 0) {
                cartLink.innerHTML = `<i class="fas fa-shopping-cart"></i> Cart (${totalItems})`;
            }
        }

        // Initialize cart count on page load
        updateCartCount();

        // Show welcome message if user is logged in and toggle Login/Logout
        function updateUserGreeting() {
            const currentUser = JSON.parse(localStorage.getItem('currentUser')) || null;
            const navLinks = document.querySelector('.nav-links');
            if (!navLinks) return;

            // Remove existing greeting if any (to avoid duplicates on re-run)
            const existingGreeting = navLinks.querySelector('li[data-greeting="true"]');
            if (existingGreeting) {
                existingGreeting.remove();
            }

            const loginAnchor = navLinks.querySelector('a[href="login.html"]');
            const loginLi = loginAnchor ? loginAnchor.parentElement : null;

            if (currentUser) {
                // Add greeting
                const greetingLi = document.createElement('li');
                greetingLi.setAttribute('data-greeting', 'true');
                const firstName = currentUser.firstName || 'User';
                greetingLi.innerHTML = `<span style="font-weight: 600; color: #333;">Welcome, ${firstName}</span>`;
                // Insert greeting just before the login/logout item
                if (loginLi && loginLi.parentElement) {
                    loginLi.parentElement.insertBefore(greetingLi, loginLi);
                } else {
                    navLinks.appendChild(greetingLi);
                }

                // Turn Login into Logout
                if (loginLi) {
                    loginLi.innerHTML = `<a href="#" onclick="logoutUser()"><i class="fas fa-sign-out-alt"></i> Logout</a>`;
                }
            } else {
                // Ensure Login link exists when logged out
                if (loginLi) {
                    loginLi.innerHTML = `<a href="login.html"><i class="fas fa-user"></i> Login</a>`;
                }
            }
        }

        function logoutUser() {
            localStorage.removeItem('currentUser');
            // Optionally keep cart; if you want to clear, uncomment next line
            // localStorage.removeItem('cart');
            updateUserGreeting();
            window.location.href = 'login.html';
        }

        // Initialize greeting on page load
        updateUserGreeting();
                </script>
</body>
</html>
</asp:Content>


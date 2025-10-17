<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="contact.aspx.cs" Inherits="CameraaGalaxyy.contact" %>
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
        <section class="hero" style="height: 30vh;">
            <div class="hero-content">
                <h1>Contact Us</h1>
                <p>Get in touch with our photography experts</p>
            </div>
        </section>

        <section style="margin: 3rem 0;">
            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 3rem; max-width: 1200px; margin: 0 auto;">
                <!-- Contact Form -->
                <div class="form-container">
                    <h2 style="margin-bottom: 1.5rem; color: #333;">Send us a Message</h2>
                    <form id="contact-form">
                        <div class="form-group">
                            <label for="name">Full Name *</label>
                            <input type="text" id="name" name="name" required>
                        </div>
                        <div class="form-group">
                            <label for="email">Email Address *</label>
                            <input type="email" id="email" name="email" required>
                        </div>
                        <div class="form-group">
                            <label for="phone">Phone Number</label>
                            <input type="tel" id="phone" name="phone">
                        </div>
                        <div class="form-group">
                            <label for="subject">Subject *</label>
                            <select id="subject" name="subject" required>
                                <option value="">Select a subject</option>
                                <option value="general">General Inquiry</option>
                                <option value="product">Product Question</option>
                                <option value="support">Technical Support</option>
                                <option value="warranty">Warranty Claim</option>
                                <option value="return">Return/Exchange</option>
                                <option value="wholesale">Wholesale Inquiry</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="message">Message *</label>
                            <textarea id="message" name="message" rows="5" required placeholder="Please describe your inquiry in detail..."></textarea>
                        </div>
                        <button type="submit" class="btn" style="width: 100%;">Send Message</button>
                    </form>
                </div>

                <!-- Contact Information -->
                <div>
                    <h2 style="margin-bottom: 1.5rem; color: #333;">Get in Touch</h2>
                    
                    <div style="background: white; padding: 2rem; border-radius: 10px; box-shadow: 0 5px 15px rgba(0,0,0,0.1); margin-bottom: 2rem;">
                        <h3 style="margin-bottom: 1rem; color: #667eea;"><i class="fas fa-map-marker-alt"></i> Visit Our Store</h3>
                        <p style="margin-bottom: 0.5rem;"><strong>Address:</strong></p>
                        <p style="margin-bottom: 1rem;">123 Photography Street<br>
                        Camera District, NY 10001<br>
                        United States</p>
                        
                        <p style="margin-bottom: 0.5rem;"><strong>Store Hours:</strong></p>
                        <p>Monday - Friday: 9:00 AM - 8:00 PM<br>
                        Saturday: 10:00 AM - 6:00 PM<br>
                        Sunday: 12:00 PM - 5:00 PM</p>
                    </div>

                    <div style="background: white; padding: 2rem; border-radius: 10px; box-shadow: 0 5px 15px rgba(0,0,0,0.1); margin-bottom: 2rem;">
                        <h3 style="margin-bottom: 1rem; color: #667eea;"><i class="fas fa-phone"></i> Phone Support</h3>
                        <p style="margin-bottom: 0.5rem;"><strong>Sales:</strong> +1 (555) 123-4567</p>
                        <p style="margin-bottom: 0.5rem;"><strong>Support:</strong> +1 (555) 123-4568</p>
                        <p><strong>Wholesale:</strong> +1 (555) 123-4569</p>
                    </div>

                    <div style="background: white; padding: 2rem; border-radius: 10px; box-shadow: 0 5px 15px rgba(0,0,0,0.1);">
                        <h3 style="margin-bottom: 1rem; color: #667eea;"><i class="fas fa-envelope"></i> Email Support</h3>
                        <p style="margin-bottom: 0.5rem;"><strong>General:</strong> info@cameragalaxy.com</p>
                        <p style="margin-bottom: 0.5rem;"><strong>Support:</strong> support@cameragalaxy.com</p>
                        <p style="margin-bottom: 0.5rem;"><strong>Sales:</strong> sales@cameragalaxy.com</p>
                        <p><strong>Returns:</strong> returns@cameragalaxy.com</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- FAQ Section -->
        <section style="margin: 3rem 0;">
            <h2 style="text-align: center; margin-bottom: 2rem; color: #333;">Frequently Asked Questions</h2>
            <div style="max-width: 800px; margin: 0 auto;">
                <div class="product-card" style="margin-bottom: 1rem;">
                    <h3 style="color: #667eea; margin-bottom: 0.5rem;">What is your return policy?</h3>
                    <p>We offer a 30-day return policy for all unused items in original packaging. Items must be returned within 30 days of purchase with a valid receipt.</p>
                </div>
                <div class="product-card" style="margin-bottom: 1rem;">
                    <h3 style="color: #667eea; margin-bottom: 0.5rem;">Do you offer international shipping?</h3>
                    <p>Yes, we ship worldwide. Shipping costs and delivery times vary by location. Free shipping is available on orders over $500 within the continental US.</p>
                </div>
                <div class="product-card" style="margin-bottom: 1rem;">
                    <h3 style="color: #667eea; margin-bottom: 0.5rem;">Do you provide product warranties?</h3>
                    <p>All products come with manufacturer warranties. We also offer extended warranty options for most items. Contact us for specific warranty information.</p>
                </div>
                <div class="product-card" style="margin-bottom: 1rem;">
                    <h3 style="color: #667eea; margin-bottom: 0.5rem;">Can I get expert advice on camera equipment?</h3>
                    <p>Absolutely! Our team of photography experts is available to help you choose the right equipment for your needs. Contact us via phone, email, or visit our store.</p>
                </div>
            </div>
        </section>

        <!-- Map Section -->
        <section style="margin: 3rem 0;">
            <h2 style="text-align: center; margin-bottom: 2rem; color: #333;">Find Us</h2>
            <div style="background: white; padding: 2rem; border-radius: 10px; box-shadow: 0 5px 15px rgba(0,0,0,0.1); text-align: center;">
                <div style="background: #f0f0f0; height: 300px; border-radius: 10px; display: flex; align-items: center; justify-content: center; color: #666;">
                    <div>
                        <i class="fas fa-map" style="font-size: 3rem; margin-bottom: 1rem;"></i>
                        <p>Interactive Map</p>
                        <p style="font-size: 0.9rem;">123 Photography Street, Camera District, NY 10001</p>
                    </div>
                </div>
            </div>
        </section>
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


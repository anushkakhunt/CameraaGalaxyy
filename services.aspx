<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="services.aspx.cs" Inherits="CameraaGalaxyy.services" %>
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
                                <li><a href="Categories.aspx">Categories</a></li>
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
                <h1>Our Services</h1>
                <p>Professional photography services and support</p>
            </div>
        </section>

        <section style="margin: 3rem 0;">
            <h2 style="text-align: center; margin-bottom: 2rem; color: #333;">Professional Services</h2>
            <div class="products-grid">
                <!-- Camera Repair Service -->
                <div class="product-card" style="text-align: center;">
                    <i class="fas fa-tools" style="font-size: 3rem; color: #667eea; margin-bottom: 1rem;"></i>
                    <h3>Camera Repair & Maintenance</h3>
                    <p>Professional repair services for all major camera brands. Our certified technicians provide expert maintenance and repair for DSLRs, mirrorless cameras, and lenses.</p>
                    <ul style="text-align: left; margin: 1rem 0; color: #666;">
                        <li>Sensor cleaning</li>
                        <li>Lens calibration</li>
                        <li>Shutter replacement</li>
                        <li>Water damage repair</li>
                        <li>General maintenance</li>
                    </ul>
                    <div style="color: #e74c3c; font-weight: bold; margin: 1rem 0;">Starting at $99</div>
                    <button class="btn" onclick="bookService('repair')">Book Service</button>
                </div>

                <!-- Photography Classes -->
                <div class="product-card" style="text-align: center;">
                    <i class="fas fa-graduation-cap" style="font-size: 3rem; color: #667eea; margin-bottom: 1rem;"></i>
                    <h3>Photography Classes</h3>
                    <p>Learn photography from industry professionals. We offer classes for all skill levels, from beginner basics to advanced techniques.</p>
                    <ul style="text-align: left; margin: 1rem 0; color: #666;">
                        <li>Beginner photography basics</li>
                        <li>Advanced lighting techniques</li>
                        <li>Portrait photography</li>
                        <li>Landscape photography</li>
                        <li>Post-processing workshops</li>
                    </ul>
                    <div style="color: #e74c3c; font-weight: bold; margin: 1rem 0;">Starting at $149</div>
                    <button class="btn" onclick="bookService('classes')">Book Class</button>
                </div>

                <!-- Equipment Rental -->
                <div class="product-card" style="text-align: center;">
                    <i class="fas fa-handshake" style="font-size: 3rem; color: #667eea; margin-bottom: 1rem;"></i>
                    <h3>Equipment Rental</h3>
                    <p>Rent professional photography equipment for your projects. Perfect for special events, professional shoots, or trying before buying.</p>
                    <ul style="text-align: left; margin: 1rem 0; color: #666;">
                        <li>Professional cameras</li>
                        <li>Specialty lenses</li>
                        <li>Lighting equipment</li>
                        <li>Studio accessories</li>
                        <li>Video equipment</li>
                    </ul>
                    <div style="color: #e74c3c; font-weight: bold; margin: 1rem 0;">Starting at $49/day</div>
                    <button class="btn" onclick="bookService('rental')">Rent Equipment</button>
                </div>

                <!-- Photo Editing -->
                <div class="product-card" style="text-align: center;">
                    <i class="fas fa-paint-brush" style="font-size: 3rem; color: #667eea; margin-bottom: 1rem;"></i>
                    <h3>Photo Editing Services</h3>
                    <p>Professional photo editing and retouching services. Our skilled editors can enhance your images to perfection.</p>
                    <ul style="text-align: left; margin: 1rem 0; color: #666;">
                        <li>Color correction</li>
                        <li>Retouching</li>
                        <li>Background removal</li>
                        <li>HDR processing</li>
                        <li>Batch processing</li>
                    </ul>
                    <div style="color: #e74c3c; font-weight: bold; margin: 1rem 0;">Starting at $25/image</div>
                    <button class="btn" onclick="bookService('editing')">Get Quote</button>
                </div>

                <!-- Studio Rental -->
                <div class="product-card" style="text-align: center;">
                    <i class="fas fa-home" style="font-size: 3rem; color: #667eea; margin-bottom: 1rem;"></i>
                    <h3>Studio Rental</h3>
                    <p>Professional photography studio available for rent. Fully equipped with lighting, backdrops, and all necessary equipment.</p>
                    <ul style="text-align: left; margin: 1rem 0; color: #666;">
                        <li>Professional lighting setup</li>
                        <li>Multiple backdrop options</li>
                        <li>Changing rooms</li>
                        <li>Equipment included</li>
                        <li>Flexible scheduling</li>
                    </ul>
                    <div style="color: #e74c3c; font-weight: bold; margin: 1rem 0;">Starting at $99/hour</div>
                    <button class="btn" onclick="bookService('studio')">Book Studio</button>
                </div>

                <!-- Consultation -->
                <div class="product-card" style="text-align: center;">
                    <i class="fas fa-comments" style="font-size: 3rem; color: #667eea; margin-bottom: 1rem;"></i>
                    <h3>Expert Consultation</h3>
                    <p>Get personalized advice from our photography experts. Perfect for choosing the right equipment or planning your photography projects.</p>
                    <ul style="text-align: left; margin: 1rem 0; color: #666;">
                        <li>Equipment recommendations</li>
                        <li>Project planning</li>
                        <li>Technical advice</li>
                        <li>Workflow optimization</li>
                        <li>Business consultation</li>
                    </ul>
                    <div style="color: #e74c3c; font-weight: bold; margin: 1rem 0;">Starting at $75/hour</div>
                    <button class="btn" onclick="bookService('consultation')">Book Consultation</button>
                </div>
            </div>
        </section>

        <!-- Service Booking Form -->
        <section id="service-booking" style="display: none; margin: 3rem 0;">
            <div class="form-container" style="max-width: 600px;">
                <h2 id="service-title" style="margin-bottom: 1.5rem; color: #333;">Book Service</h2>
                <form id="booking-form">
                    <div class="form-group">
                        <label for="service-type">Service Type</label>
                        <input type="text" id="service-type" name="service-type" readonly>
                    </div>
                    <div class="form-group">
                        <label for="customer-name">Full Name *</label>
                        <input type="text" id="customer-name" name="customer-name" required>
                    </div>
                    <div class="form-group">
                        <label for="customer-email">Email Address *</label>
                        <input type="email" id="customer-email" name="customer-email" required>
                    </div>
                    <div class="form-group">
                        <label for="customer-phone">Phone Number *</label>
                        <input type="tel" id="customer-phone" name="customer-phone" required>
                    </div>
                    <div class="form-group">
                        <label for="preferred-date">Preferred Date</label>
                        <input type="date" id="preferred-date" name="preferred-date">
                    </div>
                    <div class="form-group">
                        <label for="service-details">Service Details</label>
                        <textarea id="service-details" name="service-details" rows="4" placeholder="Please provide details about your service needs..."></textarea>
                    </div>
                    <div style="display: flex; gap: 1rem;">
                        <button type="submit" class="btn" style="flex: 1;">Book Service</button>
                        <button type="button" class="btn btn-secondary" onclick="closeBookingForm()" style="flex: 1;">Cancel</button>
                    </div>
                </form>
            </div>
        </section>

        <!-- Why Choose Our Services -->
        <section style="margin: 3rem 0; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 3rem; border-radius: 10px; text-align: center;">
            <h2 style="margin-bottom: 2rem;">Why Choose Our Services?</h2>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 2rem;">
                <div>
                    <i class="fas fa-certificate" style="font-size: 2rem; margin-bottom: 1rem;"></i>
                    <h3>Certified Professionals</h3>
                    <p>Our team consists of certified technicians and professional photographers with years of experience.</p>
                </div>
                <div>
                    <i class="fas fa-clock" style="font-size: 2rem; margin-bottom: 1rem;"></i>
                    <h3>Fast Turnaround</h3>
                    <p>Quick service delivery without compromising on quality. Most repairs completed within 3-5 business days.</p>
                </div>
                <div>
                    <i class="fas fa-shield-alt" style="font-size: 2rem; margin-bottom: 1rem;"></i>
                    <h3>Quality Guarantee</h3>
                    <p>All our services come with a satisfaction guarantee. We stand behind our work with comprehensive warranties.</p>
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


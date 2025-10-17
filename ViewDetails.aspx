<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="ViewDetails.aspx.cs" Inherits="CameraaGalaxyy.ViewDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content5" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
    <!DOCTYPE html>
    <html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Camera Galaxy - Premium Camera Store</title>
        <link rel="stylesheet" href="css/style.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    </head>

        <style>

            /* Center the entire section */
center {
    display: block;
    text-align: center;
    margin: 20px 0;
    font-family: Arial, sans-serif;
}

/* Page title */
center h1 {
    font-size: 2rem;
    color: #333;
    margin-bottom: 30px;
}

/* DataList container */
#DataList1 {
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    gap: 20px; /* spacing between cards */
}

/* Each camera card */
#DataList1 .datalist-item {
    border: 1px solid #e0e0e0;
    border-radius: 10px;
    padding: 15px;
    width: 300px;
    background-color: #fff;
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    transition: transform 0.3s, box-shadow 0.3s;
}

#DataList1 .datalist-item:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 20px rgba(0,0,0,0.15);
}

/* Camera image */
#DataList1 .datalist-item img {
    width: 100%;
    height: 300px;
    object-fit: cover;
    border-radius: 8px;
}

/* Camera details */
#DataList1 .datalist-item label {
    display: block;
    margin: 8px 0;
    font-size: 1rem;
    color: #333;
}

/* Price label styling */
#DataList1 .datalist-item label:nth-of-type(2) {
    color: #667eea;
    font-weight: bold;
    font-size: 1.1rem;
}

/* Status label styling */
#DataList1 .datalist-item label:nth-of-type(3) {
    font-size: 0.9rem;
    color: #888;
}

        </style>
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
                    <li><a href="cart.aspx"><i class="fas fa-shopping-cart"></i>Cart</a></li>
                    <li><a href="login.aspx"><i class="fas fa-user"></i>Login</a></li>
                </ul>
            </nav>
        </header>
</asp:Content>
<asp:Content ID="Content6" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <main>
        <section class="hero">
            <div class="hero-content">
                <h1>Welcome to Camera Galaxy</h1>
                <p>
                    Discover the world's finest cameras and photography equipment
                </p>
                <a href="Categories.aspx" class="btn">Shop Now</a> <a href="about.aspx" class="btn btn-secondary">Learn More</a>
            </div>
        </section>
        <center>
            <h1>Camera Galaxy Products..</h1>
            <table>
                <tr>
                    <td>
                        <asp:DataList ID="DataList1" runat="server" OnSelectedIndexChanged="DataList1_SelectedIndexChanged" RepeatDirection="Horizontal">
                            <ItemTemplate>
                                <asp:Image ID="Image1" runat="server" Height="300px" ImageUrl='<%# Eval("Image") %>' Width="300px" />
                                <br />
                                <asp:Label ID="Label1" runat="server" Text='<%# Eval("Name") %>'></asp:Label>
                                <br />
                                <asp:Label ID="Label2" runat="server" Text='<%# Eval("Price") %>'></asp:Label>
                                <br />
                                <asp:Label ID="Label3" runat="server" Text='<%# Eval("Status") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:DataList>
                    </td>
                </tr>
            </table>
        </center>
       <%-- <center>
            <h1>Camera Galaxy Products..</h1>
            <br />

            <asp:DataList ID="DataList1" runat="server"
                CellPadding="10" CellSpacing="30" RepeatDirection="Horizontal"
                RepeatColumns="3" CssClass="menu_items" OnSelectedIndexChanged="DataList1_SelectedIndexChanged">
                <ItemTemplate>
                    <div class="box">
                        <div class="img-box">
                            <asp:Image ID="Image1" runat="server" CssClass="img-fluid"
                                Height="90px" Width="136px" ImageUrl='<%# Eval("Image") %>' />
                            <br />
                            <br />
                            <asp:Label ID="Label1" runat="server" Text='<%# Eval("CategoryId") %>'></asp:Label>
                            <br />
                            <asp:Label ID="Label2" runat="server" Text='<%# Eval("Name") %>'></asp:Label>
                            <br />
                            <asp:Label ID="Label3" runat="server" Text='<%# Eval("Price") %>'></asp:Label>
                            <br />
                            <asp:Label ID="Label4" runat="server" Text='<%# Eval("Status") %>'></asp:Label>
                        </div>
                    </div>
                </ItemTemplate>--%>
                <%--    <section class="featured-products">
        <h2 style="text-align: center; margin-bottom: 2rem; color: #333;">Featured Products</h2>
        <div class="products-grid">
            <div class="product-card">
                <img src="images/Canon EOS R5 index.jpg" alt="Canon EOS R5" class="product-image">
                <div class="product-info">
                    <h3>Canon EOS R5</h3>
                    <p>
                        Professional mirrorless camera with 45MP sensor and 8K video recording</p>
                    <div class="product-price">
                        $3,899.00</div>
                    <button class="btn" onclick="addToCart('Canon EOS R5', 3899)">
                        Add to Cart
                    </button>
                </div>
            </div>
            <div class="product-card">
                <img src="images/Sony A7 IV index2.jpeg" alt="Sony A7 IV" class="product-image">
                <div class="product-info">
                    <h3>Sony A7 IV</h3>
                    <p>
                        Full-frame mirrorless camera with 33MP sensor and advanced autofocus</p>
                    <div class="product-price">
                        $2,498.00</div>
                    <button class="btn" onclick="addToCart('Sony A7 IV', 2498)">
                        Add to Cart
                    </button>
                </div>
            </div>
            <div class="product-card">
                <img src="images/Nikon Z9 index.jpeg" alt="Nikon Z9" class="product-image">
                <div class="product-info">
                    <h3>Nikon Z9</h3>
                    <p>
                        Flagship mirrorless camera with 45.7MP sensor and 8K video</p>
                    <div class="product-price">
                        $5,499.00</div>
                    <button class="btn" onclick="addToCart('Nikon Z9', 5499)">
                        Add to Cart
                    </button>
                </div>
            </div>
            <div class="product-card">
                <img src="images/Canon RF 24-70mm  index.jpg" alt="Canon RF 24-70mm" class="product-image">
                <div class="product-info">
                    <h3>Canon RF 24-70mm f/2.8L</h3>
                    <p>
                        Professional zoom lens with constant f/2.8 aperture</p>
                    <div class="product-price">
                        $2,299.00</div>
                    <button class="btn" onclick="addToCart('Canon RF 24-70mm', 2299)">
                        Add to Cart
                    </button>
                </div>
            </div>
            <div class="product-card">
                <img src="images/Sony FE 85mm.avif" alt="Sony FE 85mm" class="product-image">
                <div class="product-info">
                    <h3>Sony FE 85mm f/1.4 GM</h3>
                    <p>
                        Premium portrait lens with exceptional bokeh and sharpness</p>
                    <div class="product-price">
                        $1,798.00</div>
                    <button class="btn" onclick="addToCart('Sony FE 85mm', 1798)">
                        Add to Cart
                    </button>
                </div>
            </div>
            <div class="product-card">
                <img src="images/Manfrotto Carbon Fiber Tripod.webp" alt="Manfrotto Tripod" class="product-image">
                <div class="product-info">
                    <h3>Manfrotto Carbon Fiber Tripod</h3>
                    <p>
                        Professional carbon fiber tripod with ball head</p>
                    <div class="product-price">
                        $599.00</div>
                    <button class="btn" onclick="addToCart('Manfrotto Tripod', 599)">
                        Add to Cart
                    </button>
                </div>
            </div>
        </div>
    </section>--%>
                <section class="features" style="margin-top: 4rem;">
                    <h2 style="text-align: center; margin-bottom: 2rem; color: #333;">Why Choose Camera Galaxy?</h2>
                    <div class="products-grid">
                        <div class="product-card" style="text-align: center;">
                            <i class="fas fa-shipping-fast" style="font-size: 3rem; color: #667eea; margin-bottom: 1rem;"></i>
                            <h3>Free Shipping</h3>
                            <p>
                                Free shipping on orders over $500. Fast and reliable delivery worldwide.
                            </p>
                        </div>
                        <div class="product-card" style="text-align: center;">
                            <i class="fas fa-award" style="font-size: 3rem; color: #667eea; margin-bottom: 1rem;"></i>
                            <h3>Premium Quality</h3>
                            <p>
                                Only authentic products from top brands. Quality guaranteed.
                            </p>
                        </div>
                        <div class="product-card" style="text-align: center;">
                            <i class="fas fa-headset" style="font-size: 3rem; color: #667eea; margin-bottom: 1rem;"></i>
                            <h3>Expert Support</h3>
                            <p>
                                24/7 customer support from photography experts.
                            </p>
                        </div>
                    </div>
                </section>
    </main>
</asp:Content>
<asp:Content ID="Content7" runat="server" ContentPlaceHolderID="ContentPlaceHolder3">
    <footer>
        <p>
            &copy; 2024 Camera Galaxy. All rights reserved. | Premium Camera Store
        </p>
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
            const cartLink = document.querySelector('a[href="cart.aspx"]');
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

            const loginAnchor = navLinks.querySelector('a[href="login.aspx"]');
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
                    loginLi.innerHTML = `<a href="login.aspx"><i class="fas fa-user"></i> Login</a>`;
                }
            }
        }

        function logoutUser() {
            localStorage.removeItem('currentUser');
            // Optionally keep cart; if you want to clear, uncomment next line
            // localStorage.removeItem('cart');
            updateUserGreeting();
            window.location.href = 'login.aspx';
        }

        // Initialize greeting on page load
        updateUserGreeting();
    </script>
    </body>
</html>
</asp:Content>


<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="Categories.aspx.cs" Inherits="CameraaGalaxyy.Categories" %>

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

/* Container for cameras */
.Camera-box {
    width: 300px;
    display: inline-block;
    vertical-align: top;
    margin: 10px;
    border: 1px solid #e0e0e0;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    transition: transform 0.3s, box-shadow 0.3s;
    background-color: #fff;
    text-align: center;
}

.Camera-box:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 20px rgba(0,0,0,0.15);
}

/* Camera image */
.Camera-img {
    width: 100%;
    height: 200px;
    object-fit: cover;
}

/* Camera details */
.Camera-detail {
    padding: 15px;
}

.Camera-detail h5 {
    font-size: 1.1rem;
    color: #333;
    margin-bottom: 8px;
}

.Camera-detail p {
    font-size: 0.95rem;
    color: #666;
    margin: 0;
}

/* Action buttons */
.btn-action {
    display: inline-block;
    padding: 8px 12px;
    margin: 10px 5px;
    border-radius: 6px;
    border: none;
    font-size: 0.95rem;
    cursor: pointer;
    text-decoration: none;
    transition: all 0.3s ease;
}

.btn-edit {
    background-color: #667eea;
    color: #fff;
}

.btn-edit:hover {
    background-color: #556cd6;
}

.btn-delete {
    background-color: #f56565;
    color: #fff;
}

.btn-delete:hover {
    background-color: #e53e3e;
}

/* Pagination container */
.pagination {
    display: flex;
    justify-content: center;
    align-items: center;
    margin: 30px 0;
    gap: 15px;
}

/* Pagination buttons */
.pagination asp\\:linkbutton {
    padding: 10px 20px;
    font-size: 1rem;
    font-weight: 500;
    border-radius: 6px;
    background-color: #667eea;
    color: #fff;
    border: none;
    cursor: pointer;
    transition: all 0.3s ease;
    text-decoration: none;
}

.pagination asp\\:linkbutton:hover {
    background-color: #556cd6;
    transform: translateY(-2px);
}

        </style>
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
<asp:Content ID="Content6" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <div>

              <center>
            <p>
          <asp:Button ID="Button1" runat="server" Text="View Cart" OnClick="Button1_Click" />
          <asp:Label ID="Label3" runat="server"></asp:Label>
      </p>


<asp:DataList ID="dlCamera" runat="server" RepeatDirection="Horizontal" RepeatColumns="3"
    CellPadding="10" CellSpacing="20" OnItemCommand="dlCamera_ItemCommand">
        <ItemTemplate>
            <div class="Camera-box">
                <asp:Image ID="imgCamera" runat="server" Height="300" Width="300"
                    CssClass="Camera-img"
                    ImageUrl='<%# Eval("Image") %>' AlternateText="Camera Image" />

                <div class="Camera-detail">
                    <h5><%# Eval("Name") %>
                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("CategoryId") %>'></asp:Label>

                    </h5>
                    <p>
                        <asp:Label ID="Label2" runat="server" Text='<%# Eval("Stock") %>'></asp:Label>
                    </p>
                    </div>
                </div>

                <!-- Action Buttons -->
                <asp:LinkButton ID="lnkCart" runat="server"
                    CommandName="AddToCart" CommandArgument='<%# Eval("Id") %>'
                    CssClass="btn-action btn-edit">🛒 Add to Cart</asp:LinkButton>

                <asp:LinkButton ID="lnkView" runat="server"
                    CommandName="cmd_view" CommandArgument='<%# Eval("Id") %>'
                    CssClass="btn-action btn-delete">👁 View Details</asp:LinkButton>
            </div>
        </ItemTemplate>
    </asp:DataList>
      <br />
    <br />
    <asp:LinkButton ID="LinkButton1" runat="server" OnClick="LinkButton1_Click">Previous</asp:LinkButton>
    &nbsp&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:LinkButton ID="LinkButton2" runat="server" OnClick="LinkButton2_Click">Next</asp:LinkButton>

</center>
        

        <%--<main>
        <section class="hero" style="height: 30vh;">
            <div class="hero-content">
                <h1>Product Categories</h1>
                <p>Explore our wide range of photography equipment</p>
            </div>
        </section>

        <section style="margin: 3rem 0;">
            <div class="products-grid">
                <!-- Cameras Category -->
                <div class="product-card" onclick="showCategory('cameras')" style="cursor: pointer;">
                    <img src="images/cameras.jpg" alt="Cameras" class="product-image">
                    <div class="product-info">
                        <h3><i class="fas fa-camera"></i> Cameras</h3>
                        <p>Professional DSLR, mirrorless, and compact cameras from top brands</p>
                        <div style="color: #667eea; font-weight: bold;">Shop Cameras →</div>
                    </div>
                </div>

                <!-- Lenses Category -->
                <div class="product-card" onclick="showCategory('lenses')" style="cursor: pointer;">
                    <img src="images/lenses.jpg" alt="Lenses" class="product-image">
                    <div class="product-info">
                        <h3><i class="fas fa-search"></i> Lenses</h3>
                        <p>Prime, zoom, macro, and specialty lenses for every photography need</p>
                        <div style="color: #667eea; font-weight: bold;">Shop Lenses →</div>
                    </div>
                </div>

                <!-- Accessories Category -->
                <div class="product-card" onclick="showCategory('accessories')" style="cursor: pointer;">
                    <img src="images/Accessories.jpg" alt="Accessories" class="product-image">
                    <div class="product-info">
                        <h3><i class="fas fa-cogs"></i> Accessories</h3>
                        <p>Tripods, bags, filters, memory cards, and more essential gear</p>
                        <div style="color: #667eea; font-weight: bold;">Shop Accessories →</div>
                    </div>
                </div>

                <!-- Lighting Category -->
                <div class="product-card" onclick="showCategory('lighting')" style="cursor: pointer;">
                    <img src="images/Lighting.jpg" alt="Lighting" class="product-image">
                    <div class="product-info">
                        <h3><i class="fas fa-lightbulb"></i> Lighting</h3>
                        <p>Studio lights, flashes, reflectors, and lighting modifiers</p>
                        <div style="color: #667eea; font-weight: bold;">Shop Lighting →</div>
                    </div>
                </div>

                <!-- Audio Category -->
                <div class="product-card" onclick="showCategory('audio')" style="cursor: pointer;">
                    <img src="images/audio.webp" alt="Audio" class="product-image">
                    <div class="product-info">
                        <h3><i class="fas fa-microphone"></i> Audio</h3>
                        <p>Microphones, recorders, and audio accessories for video production</p>
                        <div style="color: #667eea; font-weight: bold;">Shop Audio →</div>
                    </div>
                </div>

                <!-- Storage Category -->
                <div class="product-card" onclick="showCategory('storage')" style="cursor: pointer;">
                    <img src="images/storage.png" alt="Storage" class="product-image">
                    <div class="product-info">
                        <h3><i class="fas fa-hdd"></i> Storage</h3>
                        <p>Memory cards, external drives, and backup solutions</p>
                        <div style="color: #667eea; font-weight: bold;">Shop Storage →</div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Category Products Section -->
        <section id="category-products" style="display: none; margin: 3rem 0;">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem;">
                <h2 id="category-title" style="color: #333;"></h2>
                <button onclick="hideCategory()" class="btn btn-secondary">Back to Categories</button>
            </div>
            <div id="category-items" class="products-grid">
                <!-- Products will be populated by JavaScript -->
            </div>
        </section>
    </main>--%>
    </div>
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


<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="Cart.aspx.cs" Inherits="CameraaGalaxyy.Cart" %>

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
<asp:Content ID="Content6" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <div>
        <h3>Your Cart</h3>
        <br />
        <asp:GridView ID="gvCart" runat="server" AutoGenerateColumns="False" DataKeyNames="prod_cart_id">
            <columns>
                <asp:TemplateField HeaderText="Name">
                    <itemtemplate>
                        <asp:Label ID="Label2" runat="server" Text='<%# Eval("Name") %>'></asp:Label>
                    </itemtemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Price">
                    <itemtemplate>
                        <asp:Label ID="Label4" runat="server" Text='<%# Eval("Price") %>'></asp:Label>
                    </itemtemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Quantity">
                    <itemtemplate>
                        <asp:TextBox ID="txtQuantity" runat="server"
                            Text='<%# Eval("Quantity") %>'
                            Width="50px">
                        </asp:TextBox>
                    </itemtemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Stock">
                    <itemtemplate>
                        <asp:Label ID="Label5" runat="server" Text='<%# Eval("Stock") %>'></asp:Label>
                    </itemtemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Image">
                    <itemtemplate>
                        <asp:Image ID="Image1" runat="server" Height="50" Width="50" ImageUrl='<%# Eval("Image") %>' />
                    </itemtemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Action">
                    <itemtemplate>
                        <asp:LinkButton ID="btnRemove" runat="server"
                            CommandName="Remove"
                            CommandArgument='<%# Eval("prod_cart_id") %>'
                            Text="Remove" ForeColor="Red" />
                    </itemtemplate>
                </asp:TemplateField>
            </columns>
        </asp:GridView>

        <br />
        <asp:Button ID="btnUpdateCart" runat="server" Text="Update Cart" OnClick="btnUpdateCart_Click" />
        <asp:Button ID="btnCheckout" runat="server" Text="Checkout" />

        <br />
        <br />
        <asp:Label ID="lblFinalTotal" runat="server"
            Text="Total: ₹0.00"
            Font-Bold="True"
            ForeColor="Green"
            Font-Size="Large"></asp:Label>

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


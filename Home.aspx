<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="CameraaGalaxyy.Home" %>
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

                    <style>
                        /* Center the DataList content */
center {
    display: block;
    text-align: center;
    margin: 30px 0;
    font-family: Arial, sans-serif;
}

/* Camera DataList grid */
#dlCamera {
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    gap: 30px; /* spacing between cards */
}

/* Individual camera card */
.Camera-box {
    background-color: #fff;
    border: 1px solid #ddd;
    border-radius: 10px;
    width: 300px;
    padding: 15px;
    text-align: center;
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    transition: transform 0.3s, box-shadow 0.3s;
}

.Camera-box:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 20px rgba(0,0,0,0.15);
}

/* Camera image */
.Camera-img {
    width: 100%;
    height: 300px;
    object-fit: cover;
    border-radius: 8px;
    margin-bottom: 10px;
}

/* Camera details */
.Camera-detail h5 {
    font-size: 1.1rem;
    color: #333;
    margin: 10px 0 5px;
}

.Camera-detail p {
    font-size: 0.95rem;
    color: #555;
}

/* Action buttons inside camera card */
.btn-action {
    display: inline-block;
    margin: 5px 10px;
    padding: 8px 15px;
    font-size: 0.95rem;
    border-radius: 5px;
    cursor: pointer;
    text-decoration: none;
    transition: background 0.3s, color 0.3s;
    border: none;
}

/* Add to Cart button style */
.btn-edit {
    background-color: #667eea;
    color: #fff;
}

.btn-edit:hover {
    background-color: #5560d8;
}

/* View Details button style */
.btn-delete {
    background-color: #f56565;
    color: #fff;
}

.btn-delete:hover {
    background-color: #e53e3e;
}

/* Pagination buttons (Previous / Next) */
#LinkButton1,
#LinkButton2 {
    display: inline-block;
    margin: 20px 10px;
    padding: 10px 20px;
    font-size: 1rem;
    border-radius: 5px;
    background-color: #667eea;
    color: #fff;
    text-decoration: none;
    cursor: pointer;
    transition: background 0.3s;
}

#LinkButton1:hover,
#LinkButton2:hover {
    background-color: #5560d8;
}

                    </style>
                <body>
                    <header>
                        <nav>
                            <a href="index.aspx" class="logo"><i class="fas fa-camera"></i>Camera Galaxy </a>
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
    <section class="hero">
        <div class="hero-content">
            <h1>Welcome to Camera Galaxy</h1>
            <p>
                Discover the world's finest cameras and photography equipment</p>
            <a href="categories.aspx" class="btn">Shop Now</a> <a href="about.aspx" class="btn btn-secondary">Learn More</a>
        </div>
    </section>

        <center>
      <asp:DataList ID="dlCamera" runat="server"
          RepeatDirection="Horizontal" RepeatColumns="3"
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
    <%--<section class="featured-products">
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
                <img src="images/Sony FE 85mm.avif.jpg" alt="Sony FE 85mm" class="product-image">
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
                <img src="images/Manfrotto Carbon Fiber Tripod.webp.jpg" alt="Manfrotto Tripod" class="product-image">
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
                    Free shipping on orders over $500. Fast and reliable delivery worldwide.</p>
            </div>
            <div class="product-card" style="text-align: center;">
                <i class="fas fa-award" style="font-size: 3rem; color: #667eea; margin-bottom: 1rem;"></i>
                <h3>Premium Quality</h3>
                <p>
                    Only authentic products from top brands. Quality guaranteed.</p>
            </div>
            <div class="product-card" style="text-align: center;">
                <i class="fas fa-headset" style="font-size: 3rem; color: #667eea; margin-bottom: 1rem;"></i>
                <h3>Expert Support</h3>
                <p>
                    24/7 customer support from photography experts.</p>
            </div>
        </div>
    </section>
    </main>
</asp:Content>


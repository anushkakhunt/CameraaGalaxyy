<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Index.Master" AutoEventWireup="true" CodeFile="Order.aspx.cs" Inherits="CameraaGalaxyy.Admin.Order" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content5" runat="server" contentplaceholderid="ContentPlaceHolder1">


                <!doctype html>
                <html>
                <head>
                    <meta charset="utf-8" />
                    <meta name="viewport" content="width=device-width, initial-scale=1" /><title>Admin Dashboard · Camera Shop</title>
                    <link rel="stylesheet" href="assets/styles.css" />
                </head>
                <body>
                    <div class="app">
                        <aside class="sidebar">
                            <div class="brand">
                                <span class="logo"></span>Camera Shop Admin</div>
                            <div class="search">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none">
                                    <path d="M21 21l-4.35-4.35" stroke="#9ca3af" stroke-width="2" stroke-linecap="round" />
                                    <circle cx="11" cy="11" r="7" stroke="#9ca3af" stroke-width="2" />
                                </svg>
                                <input placeholder="Search..." />
                            </div>
                            <nav class="nav">
                                <a class="active" href="index.aspx">Dashboard</a> <a href="Product.aspx">Manage Products</a> <a href="Category.aspx">Manage Categories</a> <a href="Order.aspx">Manage Orders</a> <a href="Customer.aspx">Manage Customers</a>  <a href="11logout.aspx">Logout</a>
                            </nav>
                        </aside>
                        <div>
                            <header class="header">
                                <div>
                                    <div class="page-title" data-welcome>
                                        Dashboard</div>
                                    <div class="breadcrumbs">
                                        Admin / Dashboard</div>
                                </div>
                                <div class="actions">
                                    <a class="btn" href="Login.aspx">Login</a> <a class="btn primary" href="Admin_Reg.aspx">Register</a>
                                </div>
                            </header>
                    </div>
                    </div>

</asp:Content>
<asp:Content ID="Content6" runat="server" contentplaceholderid="ContentPlaceHolder2">

     <main class="main">
   <section class="section">
     <table class="table">
       <thead>
         <tr>
           <th>Order ID</th>
           <th>Customer</th>
           <th>Date</th>
           <th>Status</th>
           <th>Total</th>
           <th></th>
         </tr>
       </thead>
       <tbody>
         <tr>
           <td>#10234</td>
           <td>Aditi Sharma</td>
           <td>11 Sep 2025</td>
           <td><select><option>Paid</option><option>Processing</option><option>Pending</option></select></td>
           <td>$899.00</td>
           <td class="text-right"><div class="btn-row"><a class="btn" href="#">View</a><button class="btn primary">Update</button></div></td>
         </tr>
         <tr>
           <td>#10233</td>
           <td>John Miller</td>
           <td>11 Sep 2025</td>
           <td><select><option>Processing</option><option>Paid</option><option>Pending</option></select></td>
           <td>$299.00</td>
           <td class="text-right"><div class="btn-row"><a class="btn" href="#">View</a><button class="btn primary">Update</button></div></td>
         </tr>
       </tbody>
     </table>
   </section>
 </main>
              <%--  <main class="main">
                    <section class="cards">
                        <div class="card">
                            <h3>Total Sales</h3>
                            <div class="value">$42,380</div>
                        </div>
                        <div class="card">
                            <h3>Orders</h3>
                            <div class="value">1,248</div>
                        </div>
                        <div class="card">
                            <h3>Customers</h3>
                            <div class="value">5,102</div>
                        </div>
                        <div class="card">
                            <h3>Products</h3>
                            <div class="value">324</div>
                        </div>
                    </section>

                    <section class="section">
                        <h2>Recent Orders</h2>
                        <table class="table">
                            <thead>
                                <tr>
                                    <th>Order ID</th>
                                    <th>Customer</th>
                                    <th>Date</th>
                                    <th>Status</th>
                                    <th>Total</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td>#10234</td>
                                    <td>Aditi Sharma</td>
                                    <td>11 Sep 2025</td>
                                    <td><span class="badge success">Paid</span></td>
                                    <td>$899.00</td>
                                </tr>
                                <tr>
                                    <td>#10233</td>
                                    <td>John Miller</td>
                                    <td>11 Sep 2025</td>
                                    <td><span class="badge info">Processing</span></td>
                                    <td>$299.00</td>
                                </tr>
                                <tr>
                                    <td>#10232</td>
                                    <td>Liu Wei</td>
                                    <td>10 Sep 2025</td>
                                    <td><span class="badge warning">Pending</span></td>
                                    <td>$1,299.00</td>
                                </tr>
                            </tbody>
                        </table>
                    </section>
                </main>--%>
            </asp:Content>
<asp:Content ID="Content7" runat="server" contentplaceholderid="ContentPlaceHolder3">
    <footer class="footer">
        © 2025 Camera Shop Admin. All rights reserved.</footer>
        </div>
        </div>
  <script src="assets/app.js"></script>
</body>
</html>
</asp:Content>


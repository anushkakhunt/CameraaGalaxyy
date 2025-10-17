<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Index.Master" AutoEventWireup="true" CodeFile="Product.aspx.cs" Inherits="CameraaGalaxyy.Admin.Product" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content5" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">


    <!doctype html>
    <html>
    <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <title>Admin Dashboard · Camera Shop</title>
        <link rel="stylesheet" href="assets/styles.css" />
    </head>

    <style>
          
        /* ==========================
   FORM STYLING
========================== */

body {
    font-family: "Segoe UI", Arial, sans-serif;
    background-color: #f5f6fa;
    color: #333;
}

center {
    display: flex;
    flex-direction: column;
    align-items: center;
    padding: 30px;
}

/* Form container */
.form-group {
    margin-bottom: 18px;
    width: 400px;
    text-align: left;
}

label {
    display: block;
    margin-bottom: 6px;
    font-weight: 600;
    color: #1f2937;
}

/* Inputs, Dropdowns, Textareas */
input[type="text"],
input[type="number"],
textarea,
select,
.input-text {
    width: 100%;
    padding: 10px;
    border: 1px solid #cbd5e1;
    border-radius: 6px;
    font-size: 15px;
    outline: none;
    transition: border-color 0.2s, box-shadow 0.2s;
}

input[type="text"]:focus,
input[type="number"]:focus,
textarea:focus,
select:focus {
    border-color: #3b82f6;
    box-shadow: 0 0 3px rgba(59, 130, 246, 0.4);
}

/* File Upload */
input[type="file"] {
    border: none;
    font-size: 14px;
    margin-top: 5px;
}

/* Save Button */
.btn {
    background-color: #3b82f6;
    color: white;
    border: none;
    padding: 10px 18px;
    border-radius: 6px;
    cursor: pointer;
    font-size: 16px;
    transition: background 0.3s ease;
    margin-top: 10px;
}

.btn:hover {
    background-color: #2563eb;
}

/* Success Label */
asp\\:Label {
    display: block;
    margin-top: 8px;
    font-weight: 500;
    color: green;
}

/* ==========================
   GRIDVIEW TABLE STYLING
========================== */
.table-container {
    margin-top: 40px;
    width: 90%;
    overflow-x: auto;
}

.data-table {
    width: 100%;
    border-collapse: collapse;
    background-color: #ffffff;
    border-radius: 6px;
    box-shadow: 0 1px 4px rgba(0, 0, 0, 0.1);
}

.data-table th,
.data-table td {
    padding: 12px 15px;
    border-bottom: 1px solid #e5e7eb;
    text-align: left;
    font-size: 15px;
}

.data-table th {
    background-color: #f1f5f9;
    color: #1e293b;
    font-weight: 600;
}

.data-table tr:hover {
    background-color: #f9fafb;
}

/* Image styling */
.data-table img {
    width: 70px;
    height: 70px;
    object-fit: cover;
    border-radius: 5px;
}

/* Edit/Delete Buttons */
.btn-sm {
    padding: 5px 10px;
    font-size: 0.85rem;
    border: none;
    border-radius: 4px;
    color: #fff;
    cursor: pointer;
    transition: background 0.2s;
}

.btn-primary {
    background-color: #3b82f6;
}

.btn-primary:hover {
    background-color: #2563eb;
}

.btn-danger {
    background-color: #ef4444;
}

.btn-danger:hover {
    background-color: #dc2626;
}

/* ==========================
   RESPONSIVE DESIGN
========================== */
@media (max-width: 768px) {
    .form-group {
        width: 90%;
    }

    .data-table {
        font-size: 14px;
    }
}


    </style>
    <body>
        <div class="app">
            <aside class="sidebar">
                <div class="brand">
                    <span class="logo"></span>Camera Shop Admin
                </div>
                <div class="search">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none">
                        <path d="M21 21l-4.35-4.35" stroke="#9ca3af" stroke-width="2" stroke-linecap="round" />
                        <circle cx="11" cy="11" r="7" stroke="#9ca3af" stroke-width="2" />
                    </svg>
                    <input placeholder="Search..." />
                </div>
                <nav class="nav">
                    <a class="active" href="index.aspx">Dashboard</a> <a href="Product.aspx">Manage Products</a> <a href="Category.aspx">Manage Categories</a> <a href="pages/orders.aspx">Manage Orders</a> <a href="pages/customers.aspx">Manage Customers</a>  <a href="logout.aspx">Logout</a>
                </nav>
            </aside>
            <div>
                <header class="header">
                    <div>
                        <div class="page-title" data-welcome>
                            Dashboard
                        </div>
                        <div class="breadcrumbs">
                            Admin / Dashboard
                        </div>
                    </div>
                    <div class="actions">
                        <a class="btn" href="pages/Login.aspx">Login</a> <a class="btn primary" href="pages/.Admin_Reg.aspx">Register</a>
                    </div>
                </header>
            </div>
        </div>
</asp:Content>
<asp:Content ID="Content6" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <main class="main">

        <!-- Camera Form -->
        <center>
            <div class="form-group">
                <label>Category:</label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="input-text" AutoPostBack="True"></asp:DropDownList>
            </div>

            <div class="form-group">
                <label>
                    Camera Name:        
                    <asp:TextBox ID="txtcnm" runat="server" placeholder="Enter camera name"></asp:TextBox>
            </div>

            <div class="form-group">
                <label>Description:</label>
                <asp:TextBox ID="txtdn" runat="server" TextMode="MultiLine" Rows="3" placeholder="Enter description"></asp:TextBox>
            </div>

            <div class="form-group">
                <label>Price (₹):</label>
                <asp:TextBox ID="txtpc" runat="server" TextMode="Number" placeholder="Enter price"></asp:TextBox>
            </div>

            <div class="form-group">
                <label>Stock Quantity:</label>
                <asp:TextBox ID="txtStock" runat="server" TextMode="Number" placeholder="Enter stock quantity"></asp:TextBox>
            </div>

            <div class="form-group">
                <label>Status:</label>
                <asp:DropDownList ID="ddlStatus" runat="server">
                    <asp:ListItem Text="Available" Value="Available" />
                    <asp:ListItem Text="Out of Stock" Value="Out of Stock" />
                    <asp:ListItem Text="Discontinued" Value="Discontinued" />
                </asp:DropDownList>
            </div>

            <div class="form-group">
                <label>Image:</label>
                <asp:FileUpload ID="fldimg" runat="server" />
            </div>
            <asp:Button ID="btnSave" runat="server" Text="Save " CssClass="btn" OnClick="btnSave_Click" />
            <asp:Label runat="server" ForeColor="Green"></asp:Label>

            <!-- GridView to display camera -->
            <div class="table-container" style="margin-top: 40px;">
                <asp:GridView ID="GridView1" runat="server" Height="100px" Width="100px" AutoGenerateColumns="False" CssClass="data-table" OnRowCommand="GridView1_RowCommand">
                    <columns>
                        <asp:TemplateField HeaderText="ID">
                            <itemtemplate>
                                <asp:Label ID="lblId" runat="server" Text='<%# Eval("Id") %>'></asp:Label>
                            </itemtemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Name">
                            <itemtemplate>
                                <asp:Label ID="lblName" runat="server" Text='<%# Eval("Name") %>'></asp:Label>
                            </itemtemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Price (₹)">
                            <itemtemplate>
                                <asp:Label ID="lblPrice" runat="server" Text='<%# Eval("Price") %>'></asp:Label>
                            </itemtemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Stock">
                            <itemtemplate>
                                <asp:Label ID="lblStock" runat="server" Text='<%# Eval("Stock") %>'></asp:Label>
                            </itemtemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Status">
                            <itemtemplate>
                                <asp:Label ID="lblStatus" runat="server" Text='<%# Eval("Status") %>'></asp:Label>
                            </itemtemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Image">
                            <itemtemplate>
                                <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("Image") %>' />
                            </itemtemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Edit">
                            <itemtemplate>
                                <asp:LinkButton ID="lnkEdit" runat="server" Text="Edit" CommandName="cmd_edt" CommandArgument='<%# Eval("Id") %>' CssClass="btn btn-sm btn-primary"></asp:LinkButton>
                            </itemtemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Delete">
                            <itemtemplate>
                                <asp:LinkButton ID="lnkDelete" runat="server" Text="Delete" CommandName="cmd_dlt" CommandArgument='<%# Eval("Id") %>' CssClass="btn btn-sm btn-danger"></asp:LinkButton>
                            </itemtemplate>
                        </asp:TemplateField>
                    </columns>
                </asp:GridView>
        </center>
        </div>
    </main>
    </div>
                    <%--<section class="cards">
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
                    </section>--%>
                </main>
    </label>
</asp:Content>
<asp:Content ID="Content7" runat="server" ContentPlaceHolderID="ContentPlaceHolder3">
    <footer class="footer">
        © 2025 Camera Shop Admin. All rights reserved.
    </footer>
    </div>
        </div>
  <script src="assets/app.js"></script>
    </body>
</html>
</asp:Content>


<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Index.Master" AutoEventWireup="true" CodeFile="Category.aspx.cs" Inherits="CameraaGalaxyy.Admin.Category" %>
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
                    
     <style>

/* ==========================
   GENERAL STYLES
========================== */
body {
    font-family: "Segoe UI", Roboto, Arial, sans-serif;
    background-color: #f5f6fa;
    color: #333;
    margin: 0;
    padding: 0;
}

/* Container setup */
.admin-buses {
    display: flex;
    justify-content: center;
    align-items: flex-start;
    padding: 40px 0;
}

.container {
    width: 90%;
    max-width: 800px;
}

/* ==========================
   CARD STYLING
========================== */
.card {
    background-color: #ffffff;
    border-radius: 10px;
    padding: 25px 30px;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
    text-align: center;
    transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.card:hover {
    transform: translateY(-3px);
    box-shadow: 0 3px 10px rgba(0, 0, 0, 0.12);
}

.title {
    font-size: 1.5rem;
    font-weight: 700;
    color: #1f2937;
    margin-bottom: 25px;
}

/* ==========================
   FORM ELEMENTS
========================== */
.form-box {
    margin-bottom: 20px;
    text-align: left;
}

.label-text {
    display: block;
    font-weight: 600;
    color: #374151;
    margin-bottom: 8px;
}

/* Text input */
.input-text {
    width: 100%;
    padding: 10px 12px;
    border: 1px solid #cbd5e1;
    border-radius: 6px;
    font-size: 1rem;
    outline: none;
    transition: border-color 0.25s, box-shadow 0.25s;
}

.input-text:focus {
    border-color: #3b82f6;
    box-shadow: 0 0 3px rgba(59, 130, 246, 0.4);
}

/* Add button */
.btn {
    background-color: #3b82f6;
    color: #ffffff;
    border: none;
    border-radius: 6px;
    padding: 10px 20px;
    cursor: pointer;
    font-size: 1rem;
    transition: background-color 0.25s ease;
    width: 100%;
}

.btn:hover {
    background-color: #2563eb;
}

/* ==========================
   GRIDVIEW TABLE
========================== */
.gridview-container {
    margin-top: 30px;
    overflow-x: auto;
}

.table {
    width: 100%;
    border-collapse: collapse;
    background: #ffffff;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0 1px 5px rgba(0, 0, 0, 0.08);
}

.table th,
.table td {
    padding: 12px 15px;
    border-bottom: 1px solid #e5e7eb;
    text-align: left;
    font-size: 15px;
}

.table th {
    background-color: #f1f5f9;
    color: #111827;
    font-weight: 600;
}

.table tr:hover {
    background-color: #f9fafb;
}

/* ==========================
   EDIT & DELETE LINKS
========================== */
.LinkButtonEdit,
.LinkButtonDelete {
    display: inline-block;
    padding: 6px 12px;
    border-radius: 4px;
    font-size: 0.9rem;
    text-decoration: none;
    color: #fff;
    transition: background 0.3s ease;
}

.LinkButtonEdit {
    background-color: #3b82f6;
}

.LinkButtonEdit:hover {
    background-color: #2563eb;
}

.LinkButtonDelete {
    background-color: #ef4444;
}

.LinkButtonDelete:hover {
    background-color: #dc2626;
}

/* ==========================
   RESPONSIVE DESIGN
========================== */
@media (max-width: 600px) {
    .card {
        padding: 20px;
    }

    .title {
        font-size: 1.2rem;
    }

    .input-text {
        font-size: 0.95rem;
    }

    .table {
        font-size: 0.9rem;
    }

    .LinkButtonEdit,
    .LinkButtonDelete {
        padding: 5px 10px;
    }
}


    </style>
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
          <section class="admin-buses">
          <div class="container">
              <div class="card">
                  <h2 class="title">Add Camera Category</h2>
                  <div class="form-box">
                      <label class="label-text">Category Name</label>
                      <asp:TextBox ID="txtmct" runat="server" CssClass="input-text"></asp:TextBox>
                  </div>
                  <div class="form-box">
                      <asp:Button ID="Button1" runat="server" Text="Add" CssClass="btn" OnClick="Button1_Click"  />
                  </div>
              </div>

              <!-- GridView to display categories -->
              <div class="gridview-container" style="margin-top: 30px;">
                  <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table" OnRowCommand="GridView1_RowCommand">
                      <Columns>
                          <asp:TemplateField HeaderText="Category ID">
                              <ItemTemplate>
                                  <asp:Label ID="Label1" runat="server" Text='<%# Eval("Id") %>'></asp:Label>
                              </ItemTemplate>
                          </asp:TemplateField>
                          <asp:TemplateField HeaderText="Category Name">
                              <ItemTemplate>
                                  <asp:Label ID="Label2" runat="server" Text='<%# Eval("CategoryName") %>'></asp:Label>
                              </ItemTemplate>
                          </asp:TemplateField>
                          <asp:TemplateField HeaderText="Edit">
                              <ItemTemplate>
                                  <asp:LinkButton ID="LinkButtonEdit" runat="server" CommandArgument='<%# Eval("Id") %>' CommandName="cmd_edt" CssClass="LinkButtonEdit">Edit</asp:LinkButton>
                              </ItemTemplate>
                          </asp:TemplateField>
                          <asp:TemplateField HeaderText="Delete">
                              <ItemTemplate>
                                  <asp:LinkButton ID="LinkButtonDelete" runat="server" CommandArgument='<%# Eval("Id") %>' CommandName="cmd_dlt" CssClass="LinkButtonDelete">Delete</asp:LinkButton>
                              </ItemTemplate>
                          </asp:TemplateField>
                      </Columns>
                  </asp:GridView>
              </div>
          </div>
      </section>

</asp:Content>
<asp:Content ID="Content6" runat="server" contentplaceholderid="ContentPlaceHolder2">
                <%--<main class="main">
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


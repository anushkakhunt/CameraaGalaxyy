<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Index.Master" AutoEventWireup="true" CodeBehind="Index.aspx.cs" Inherits="CameraaGalaxyy.Admin.Index" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">

    <!doctype html>
    <html>
    <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <title>Admin Dashboard · Camera Shop</title>
        <link rel="stylesheet" href="../Admin/assets/styles.css" />
    </head>
    <style> 
        /* Global Reset */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
        }

        body {
            background-color: #f8f9fc;
            color: #333;
        }

        /* Layout */
        .dashboard-container {
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar */
        .sidebar {
            background-color: #0f172a;
            color: white;
            width: 250px;
            padding: 20px;
            display: flex;
            flex-direction: column;
        }

            .sidebar h1 {
                font-size: 20px;
                margin-bottom: 30px;
            }

            .sidebar a {
                color: #cbd5e1;
                text-decoration: none;
                padding: 10px 15px;
                border-radius: 5px;
                margin-bottom: 10px;
                display: block;
                transition: 0.3s;
            }

                .sidebar a:hover {
                    background-color: #1e293b;
                    color: white;
                }

        /* Main Content */
        .main-content {
            flex-grow: 1;
            padding: 30px;
        }

        /* Top Bar */
        .topbar {
            display: flex;
            justify-content: flex-end;
            align-items: center;
            margin-bottom: 20px;
        }

            .topbar button {
                margin-left: 10px;
                padding: 10px 15px;
                border: none;
                border-radius: 5px;
                cursor: pointer;
            }

            .topbar .login {
                background-color: white;
                border: 1px solid #ccc;
            }

            .topbar .register {
                background-color: #0f172a;
                color: white;
            }

        /* Dashboard Cards */
        .dashboard-cards {
            display: flex;
            gap: 20px;
            margin-bottom: 30px;
        }

        .card {
            background-color: white;
            padding: 20px;
            border-radius: 10px;
            flex: 1;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        }

            .card h3 {
                font-size: 16px;
                color: #666;
                margin-bottom: 10px;
            }

            .card p {
                font-size: 24px;
                font-weight: bold;
            }

        /* Orders Table */
        .orders-table {
            background-color: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        }

            .orders-table h2 {
                margin-bottom: 20px;
            }

            .orders-table table {
                width: 100%;
                border-collapse: collapse;
            }

            .orders-table th, .orders-table td {
                padding: 12px 15px;
                border-bottom: 1px solid #eee;
                text-align: left;
            }

            .orders-table th {
                background-color: #f1f5f9;
            }

        .status {
            padding: 5px 10px;
            border-radius: 5px;
            font-size: 0.9rem;
            display: inline-block;
        }

            .status.paid {
                background-color: #d1fae5;
                color: #065f46;
            }

            .status.processing {
                background-color: #e0f2fe;
                color: #0369a1;
            }

            .status.pending {
                background-color: #fef9c3;
                color: #92400e;
            }

        /* Footer */
        .footer {
            text-align: center;
            padding: 20px;
            font-size: 14px;
            color: #888;
        }
    </style>
    <body>
        <div class="app">
            <aside class="sidebar">
                <div class="brand"><span class="logo"></span>Camera Shop Admin</div>
                <div class="search">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none">
                        <path d="M21 21l-4.35-4.35" stroke="#9ca3af" stroke-width="2" stroke-linecap="round" />
                        <circle cx="11" cy="11" r="7" stroke="#9ca3af" stroke-width="2" />
                    </svg>
                    <input placeholder="Search..." />
                </div>
                <nav class="nav">
                    <a class="active" href="index.aspx">Dashboard</a>
                    <a href="Product.aspx">Manage Products</a>
                    <a href="Category.aspx">Manage Categories</a>
                    <a href="orders.aspx">Manage Orders</a>
                    <a href="Customer.aspx">Manage Customers</a>
                    <a href="logout.aspx">Logout</a>
                </nav>
            </aside>

            <div>
                <header class="header">
                    <div>
                        <div class="page-title" data-welcome>Dashboard</div>
                        <div class="breadcrumbs">Admin / Dashboard</div>
                    </div>
                    <div class="actions">
                        <a class="btn" href="Login.aspx">Login</a>
                        <a class="btn primary" href="Admin_Reg.aspx">Register</a>
                    </div>
                </header>
            </div>

        </div>
</asp:Content>

<asp:Content ID="Content3" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <main class="main">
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
    </main>
</asp:Content>



<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="CameraaGalaxyy.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ContentPlaceHolder3" runat="server">
    <!doctype html>
    <html>
    <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <title>Login · Camera Shop User</title>
        <link rel="stylesheet" href="../assets/styles.css" />
    </head>
    <body>
        <div class="auth">
            <div>
                <div class="auth-card">
                    <div class="brand"><span class="logo"></span>Camera Shop User</div>
                    <h1 class="auth-title">Welcome back</h1>
                    <p class="auth-sub">Sign in to manage your store.</p>
                    <form class="form" data-login-form>

                        <div class="field">
                            <label>Name (optional)</label>
                            <%--<input class="input" name="name" placeholder="Your name" />--%>
                            <asp:TextBox ID="txtanme" class="input"  runat="server"></asp:TextBox>

                        </div>
                        <div class="field">
                            <label>Email</label>
                            <%--<input class="input" name="email" type="email" placeholder="you@example.com" required />--%>
                            <asp:TextBox ID="txteml" class="input"  runat="server"></asp:TextBox>

                        </div>
                        <div class="field">
                            <label>Password</label>
                            <%--<input class="input" name="password" type="password" placeholder="••••••••" required />--%>
                            <asp:TextBox ID="txtpsw" class="input" runat="server"></asp:TextBox>

                        </div>
                        <%--<button class="btn primary mt-12" type="submit">Sign In</button>--%>
                        <asp:Button ID="btnsign" runat="server" class="btn primary mt-12" Text="Sign In" OnClick="btnsign_Click" />
                    </form>
                    <p class="mt-16">No account? <a href="Registor.aspx">Register</a></p>
                </div>
                <div class="auth-footer">© 2025 Camera Shop User</div>
            </div>
        </div>
        <script src="../assets/app.js"></script>
    </body>
    </html>
</asp:Content>

<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Index.Master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="CameraaGalaxyy.Admin.WebForm1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ContentPlaceHolder3" runat="server">
</asp:Content>
<asp:Content ID="Content5" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">

    <!doctype html>
    <html>
    <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <title>Login · Camera Shop Admin</title>
        <link rel="stylesheet" href="../assets/styles.css" />
    </head>


    <body>
        <div class="auth">
            <div>
                <div class="auth-card">
                    <div class="brand"><span class="logo"></span>Camera Shop Admin</div>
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
                            <asp:TextBox ID="txtpsw"  class="input" runat="server"></asp:TextBox>

                        </div>
                        <%--<button class="btn primary mt-12" type="submit">Sign In</button>--%>
                        <asp:Button ID="btnsign" runat="server" class="btn primary mt-12" Text="Sign In" OnClick="btnsign_Click" />
                    </form>
                    <p class="mt-16">No account? <a href="Admin_Reg.aspx">Register</a></p>
                </div>
                <div class="auth-footer">© 2025 Camera Shop Admin</div>
            </div>
        </div>
        <script src="../assets/app.js"></script>
    </body>
    </html>

</asp:Content>


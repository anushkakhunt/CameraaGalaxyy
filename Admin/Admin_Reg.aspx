<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Index.Master" AutoEventWireup="true" CodeFile="Admin_Reg.aspx.cs" Inherits="CameraaGalaxyy.Admin.Admin_Reg" %>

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
        <title>Register · Camera Shop Admin</title>
        <link rel="stylesheet" href="../assets/styles.css" />
    </head>
    <body>
        <div class="auth">
            <div>
                <div class="auth-card">
                    <div class="brand"><span class="logo"></span>Camera Shop Admin</div>
                    <h1 class="auth-title">Create account</h1>
                    <p class="auth-sub">Register to access the admin panel.</p>
                    <form class="form" data-register-form>
                        <div class="field">
                            <label>Full Name</label>
                            <%--<input class="input" name="name" placeholder="Jane Doe" required />--%>
                            <asp:TextBox ID="txtname" class="input" runat="server"></asp:TextBox>

                        </div>
                        <div class="field">
                            <label>Email</label>
                            <%--<input class="input" name="email" type="email" placeholder="you@example.com" required />--%>
                            <asp:TextBox ID="txteml" class="input"  runat="server"></asp:TextBox>
                        </div>
                        <div class="row">
                            <div class="field grow">
                                <label>Password</label>
                                <%--<input class="input" name="password" type="password" placeholder="••••••••" required />--%>
                                <asp:TextBox ID="txtpws" class="input"  runat="server"></asp:TextBox>
                            </div>
                            <div class="field grow">
                                <label>Confirm Password</label>
                                <%--<input class="input" name="password2" type="password" placeholder="••••••••" required />--%>
                                <asp:TextBox ID="txtcmfpsw" class="input" runat="server"></asp:TextBox>
                            </div>
                        </div>
                        <%--<button class="btn primary mt-12" type="submit">Create Account</button>--%>
                        <asp:Button ID="btnsignup" class="btn primary mt-12" runat="server" Text="Create Account" OnClick="btnsignup_Click" />
                    </form>
                    <p class="mt-16">Already have an account? <a href="Login.aspx">Sign in</a></p>
                </div>
                <div class="auth-footer">© 2025 Camera Shop Admin</div>
            </div>
        </div>
        <script src="../assets/app.js"></script>
    </body>
    </html>

</asp:Content>


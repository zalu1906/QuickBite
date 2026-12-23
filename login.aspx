<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="QuickBite.login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <title>Login - QuickBite</title>

    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #fff4ed, #fffaf6);
            color: #292929;
        }

        .navbar {
            background: #ffffff;
            padding: 15px 7%;
            box-shadow: 0 2px 12px rgba(0,0,0,0.06);
        }

        .brand {
            font-size: 27px;
            font-weight: 800;
            color: #252525;
            text-decoration: none;
        }

            .brand span {
                color: #f36b35;
            }

        .home-link {
            color: #666;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
        }

            .home-link:hover {
                color: #f36b35;
            }

        .login-wrapper {
            min-height: calc(100vh - 70px);
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 35px 15px;
        }

        .login-card {
            width: 100%;
            max-width: 440px;
            background: #ffffff;
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 12px 40px rgba(80,50,30,0.12);
        }

        .login-header {
            text-align: center;
            padding: 35px 25px 20px;
        }

        .brand-icon {
            width: 60px;
            height: 60px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
            border-radius: 16px;
            background: #fff0e8;
            color: #f36b35;
            font-size: 30px;
        }

        .login-header h2 {
            font-weight: 800;
            margin-bottom: 8px;
        }

        .login-header p {
            color: #777;
            font-size: 14px;
            margin: 0;
        }

        .login-body {
            padding: 10px 35px 35px;
        }

        .form-label {
            font-size: 14px;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .form-control,
        .form-select {
            min-height: 48px;
            border-radius: 9px;
            border: 1px solid #e1e1e1;
            font-size: 14px;
        }

            .form-control:focus,
            .form-select:focus {
                border-color: #f36b35;
                box-shadow: 0 0 0 3px rgba(243,107,53,0.12);
            }

        .input-group-text {
            background: #fff7f2;
            border: 1px solid #e1e1e1;
            color: #f36b35;
            border-radius: 9px 0 0 9px;
        }

        .input-group .form-control {
            border-radius: 0 9px 9px 0;
        }

        .password-group .form-control {
            border-radius: 0;
        }

        .password-group .btn {
            border: 1px solid #e1e1e1;
            border-left: 0;
            border-radius: 0 9px 9px 0;
            color: #777;
        }

        .login-btn {
            width: 100%;
            min-height: 49px;
            background: #f36b35;
            color: #fff;
            border: none;
            border-radius: 9px;
            font-weight: 700;
            font-size: 15px;
            transition: 0.2s;
        }

            .login-btn:hover {
                background: #df5724;
                color: #fff;
                transform: translateY(-1px);
            }

        .message {
            display: block;
            margin-top: 15px;
            text-align: center;
            font-size: 14px;
        }

        .register-text {
            text-align: center;
            margin-top: 24px;
            font-size: 14px;
            color: #777;
        }

            .register-text a {
                color: #f36b35;
                font-weight: 700;
                text-decoration: none;
            }

                .register-text a:hover {
                    text-decoration: underline;
                }

        @media (max-width: 480px) {
            .login-body {
                padding: 10px 22px 28px;
            }

            .navbar {
                padding: 13px 5%;
            }

            .brand {
                font-size: 23px;
            }
        }
    </style>

</head>

<body>

    <form id="form1" runat="server">

        <!-- Navbar -->
        <nav class="navbar d-flex justify-content-between align-items-center">

            <a href="index.aspx" class="brand">
                <i class="bi bi-lightning-charge-fill"></i>
                Quick<span>Bite</span>
            </a>

            <a href="index.aspx" class="home-link">
                <i class="bi bi-arrow-left"></i>Back to Home
            </a>

        </nav>

        <!-- Login Section -->
        <div class="login-wrapper">

            <div class="login-card">

                <div class="login-header">

                    <div class="brand-icon">
                        <i class="bi bi-person-fill-lock"></i>
                    </div>

                    <h2>Welcome Back!</h2>

                    <p>Sign in to your QuickBite canteen account</p>

                </div>

                <div class="login-body">

                    <!-- Email -->
                    <div class="mb-3">

                        <label class="form-label">
                            College / Work Email Address
                       
                        </label>

                        <div class="input-group">

                            <span class="input-group-text">
                                <i class="bi bi-envelope"></i>
                            </span>

                            <asp:TextBox ID="txtunm" runat="server"
                                CssClass="form-control"
                                TextMode="Email"
                                placeholder="Enter your email"
                                required="required">
                            </asp:TextBox>

                        </div>

                    </div>

                    <!-- Password -->
                    <div class="mb-3">

                        <label class="form-label">Password</label>

                        <div class="input-group password-group">

                            <span class="input-group-text">
                                <i class="bi bi-key"></i>
                            </span>

                            <asp:TextBox ID="txtpwd" runat="server"
                                ClientIDMode="Static"
                                CssClass="form-control"
                                TextMode="Password"
                                placeholder="Enter your password"
                                required="required">
                            </asp:TextBox>

                            <button type="button" class="btn"
                                onclick="togglePassword()">

                                <i class="bi bi-eye" id="eyeIcon"></i>

                            </button>

                        </div>

                    </div>


                    <!-- Role -->
                    <div class="mb-4">

                        <label class="form-label">
                            Select Role / Panel
   
                        </label>

                        <asp:DropDownList ID="ddlRole" runat="server"
                            CssClass="form-select"
                            required="required">

                            <asp:ListItem Value="">-- Select Role --</asp:ListItem>

                            <asp:ListItem Value="user">Student/Faculty</asp:ListItem>

                            <asp:ListItem Value="staff">Staff</asp:ListItem>

                            <asp:ListItem Value="admin">Admin</asp:ListItem>

                        </asp:DropDownList>

                    </div>

                    <!-- Login Button -->
                    <asp:Button ID="Button1" runat="server"
                        Text="Login"
                        CssClass="login-btn"
                        OnClick="Button1_Click" />

                    <!-- Error Message -->
                    <asp:Label ID="lblmsg" runat="server"
                        CssClass="message"
                        ForeColor="Red">
                    </asp:Label>

<%--                    <!-- Default Admin & Dynamic User/Staff Info -->
                    <div class="mt-4 p-3 rounded-3 border bg-light small">
                        <div class="fw-bold text-dark mb-1"><i class="bi bi-info-circle text-primary me-1"></i> Login Information:</div>
                        <div><strong>Default Admin:</strong> <code>admin@quickbite.com</code> / <code>admin123</code></div>
                        <div class="text-muted mt-1"><strong>User &amp; Staff:</strong> Dynamic — please <a href="register.aspx" class="fw-bold text-primary">Register</a> with your email &amp; password.</div>
                    </div>--%>

                    <!-- Register Link -->
                    <div class="register-text">
                        Don't have an account?

                    <a href="register.aspx">Sign Up Here
                        </a>

                    </div>

                </div>

            </div>

        </div>

    </form>

    <!-- Password Show / Hide -->
    <script>
        function togglePassword() {
            var password = document.getElementById("txtpwd");
            var icon = document.getElementById("eyeIcon");
            if (password.type === "password") {
                password.type = "text";
                icon.classList.remove("bi-eye");
                icon.classList.add("bi-eye-slash");
            }
            else {
                password.type = "password";
                icon.classList.remove("bi-eye-slash");
                icon.classList.add("bi-eye");
            }
        }
    </script>
</body>
</html>

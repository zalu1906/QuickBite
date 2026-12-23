<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="register.aspx.cs" Inherits="QuickBite.register" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Register - QuickBite</title>

    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #fff5ef;
            color: #292929;
        }

        .navbar {
            background: white;
            padding: 15px 7%;
            box-shadow: 0 2px 10px rgba(0,0,0,0.06);
        }

        .brand {
            font-size: 27px;
            font-weight: bold;
            color: #252525;
            text-decoration: none;
        }

        .brand span {
            color: #f36b35;
        }

        .register-wrapper {
            padding: 40px 15px;
            display: flex;
            justify-content: center;
        }

        .register-card {
            width: 100%;
            max-width: 650px;
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 35px rgba(0,0,0,0.10);
            overflow: hidden;
        }

        .register-header {
            text-align: center;
            padding: 30px 20px 15px;
        }

        .register-header h2 {
            font-weight: bold;
            margin-bottom: 8px;
        }

        .register-header p {
            color: #777;
            font-size: 14px;
        }

        .register-body {
            padding: 15px 35px 35px;
        }

        .form-label {
            font-size: 14px;
            font-weight: bold;
        }

        .form-control {
            min-height: 45px;
            border-radius: 8px;
            font-size: 14px;
        }

        .form-control:focus {
            border-color: #f36b35;
            box-shadow: 0 0 0 3px rgba(243,107,53,0.12);
        }

        .register-btn {
            width: 100%;
            min-height: 48px;
            border: none;
            border-radius: 8px;
            background: #f36b35;
            color: white;
            font-weight: bold;
            font-size: 15px;
        }

        .register-btn:hover {
            background: #df5724;
        }

        .message {
            display: block;
            text-align: center;
            margin-top: 15px;
            font-size: 14px;
        }

        .login-link {
            text-align: center;
            margin-top: 22px;
            font-size: 14px;
            color: #777;
        }

        .login-link a {
            color: #f36b35;
            font-weight: bold;
            text-decoration: none;
        }

        @media(max-width: 576px) {
            .register-body {
                padding: 15px 20px 25px;
            }

            .navbar {
                padding: 13px 5%;
            }
        }
    </style>
</head>

<body>

    <form id="form1" runat="server">

        <nav class="navbar d-flex justify-content-between align-items-center">

            <a href="index.aspx" class="brand">
                <i class="bi bi-lightning-charge-fill"></i>
                Quick<span>Bite</span>
            </a>

            <a href="login.aspx" class="text-decoration-none text-muted">
                <i class="bi bi-box-arrow-in-right"></i> Login
            </a>

        </nav>

        <div class="register-wrapper">

            <div class="register-card">

                <div class="register-header">
                    <h2>Create Account</h2>
                    <p>Register dynamically as Student / User or Kitchen Staff.</p>
                </div>

                <div class="register-body">

                    <div class="row g-3">

                        <!-- Full Name -->
                        <div class="col-md-6">

                            <label class="form-label">Full Name *</label>

                            <asp:TextBox ID="regName" runat="server"
                                CssClass="form-control"
                                placeholder="Enter full name"
                                required="required">
                            </asp:TextBox>

                        </div>

                        <!-- Email -->
                        <div class="col-md-6">

                            <label class="form-label">College Email *</label>

                            <asp:TextBox ID="regEmail" runat="server"
                                CssClass="form-control"
                                TextMode="Email"
                                placeholder="Enter email"
                                required="required">
                            </asp:TextBox>

                        </div>

                        <!-- Mobile -->
                        <div class="col-md-6">

                            <label class="form-label">Mobile Number *</label>

                            <asp:TextBox ID="regPhone" runat="server"
                                CssClass="form-control"
                                MaxLength="10"
                                TextMode="Phone"
                                placeholder="10 digit mobile number"
                                pattern="[0-9]{10}"
                                required="required">
                            </asp:TextBox>

                        </div>

                        <!-- Student ID -->
                        <div class="col-md-6">

                            <label class="form-label">Student / Staff ID</label>

                            <asp:TextBox ID="regStudentId" runat="server"
                                CssClass="form-control"
                                placeholder="Enter ID (Optional)">
                            </asp:TextBox>

                        </div>

                        <!-- College -->
                        <div class="col-12">

                            <label class="form-label">College / Institute Name *</label>

                            <asp:TextBox ID="regCollege" runat="server"
                                CssClass="form-control"
                                placeholder="Enter college name"
                                required="required">
                            </asp:TextBox>

                        </div>

                        <!-- Password -->
                        <div class="col-md-6">

                            <label class="form-label">Create Password *</label>

                            <asp:TextBox ID="regPwd" runat="server"
                                CssClass="form-control"
                                TextMode="Password"
                                placeholder="Enter password"
                                minlength="6"
                                required="required">
                            </asp:TextBox>

                        </div>

                        <!-- Role -->
                        <div class="col-md-6">

                            <label class="form-label">Register As *</label>

                            <asp:DropDownList ID="ddlRegRole" runat="server"
                                CssClass="form-control">
                                <asp:ListItem Value="user">Student / User</asp:ListItem>
                                <asp:ListItem Value="staff">Kitchen Staff</asp:ListItem>
                            </asp:DropDownList>

                        </div>

                        <!-- Register Button -->
                        <div class="col-12">

                            <asp:Button ID="btnRegister" runat="server"
                                Text="Register"
                                CssClass="register-btn"
                                OnClick="btnRegister_Click" />

                        </div>

                    </div>

                    <asp:Label ID="lblmsg" runat="server"
                        CssClass="message"
                        ForeColor="Red">
                    </asp:Label>

                    <div class="login-link">
                        Already have an account?
                        <a href="login.aspx">Sign In Here</a>
                    </div>

                </div>
            </div>

        </div>

    </form>

</body>
</html>


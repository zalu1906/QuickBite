<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="profile.aspx.cs" Inherits="QuickBite.user.profile" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>User Profile – QuickBite Smart Canteen</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../assets/css/style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="demo-top-bar d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div class="d-flex align-items-center gap-2">
                <span class="badge bg-warning text-dark"><i class="bi bi-person-badge me-1"></i>User Profile</span>
                <span class="d-none d-md-inline">Manage personal details and password</span>
            </div>
            <div class="d-flex align-items-center gap-2">
                <a href="../index.aspx" class="badge bg-secondary border-0 badge-link py-1 px-2 text-decoration-none"><i class="bi bi-house-fill me-1"></i>Home</a>
                <asp:LinkButton ID="lnkTopLogout" runat="server" OnClick="lnkLogout_Click" CssClass="badge bg-danger border-0 badge-link py-1 px-2 text-decoration-none"><i class="bi bi-box-arrow-right me-1"></i>Logout</asp:LinkButton>
            </div>
        </div>

        <nav class="navbar navbar-expand-lg qb-navbar sticky-top">
            <div class="container">
                <a class="navbar-brand qb-brand" href="dashboard.aspx">
                    <div class="qb-brand-icon"><i class="bi bi-lightning-charge-fill"></i></div>
                    <span>Quick<span class="highlight">Bite</span></span>
                </a>
                <div class="d-flex align-items-center gap-3 order-lg-last">
                    <a href="cart.aspx" class="cart-icon-btn" title="View Cart">
                        <i class="bi bi-bag-fill"></i>
                        <asp:Label ID="lblCartCount" runat="server" CssClass="badge" Text="0"></asp:Label>
                    </a>
                </div>
                <div class="collapse navbar-collapse" id="userNavbar">
                    <ul class="navbar-nav mx-auto mb-2 mb-lg-0">
                        <li class="nav-item"><a class="nav-link" href="dashboard.aspx">Dashboard</a></li>
                        <li class="nav-item"><a class="nav-link" href="menu.aspx">Canteen Menu</a></li>
                        <li class="nav-item"><a class="nav-link" href="cart.aspx">Cart</a></li>
                        <li class="nav-item"><a class="nav-link" href="my-orders.aspx">My Orders</a></li>
                        <li class="nav-item"><a class="nav-link active" href="profile.aspx">Profile</a></li>
                    </ul>
                </div>
            </div>
        </nav>

        <main class="py-5">
            <div class="container" style="max-width: 900px;">
                <div class="row g-4">
                    <div class="col-md-4">
                        <div class="card border-0 shadow-sm p-4 text-center">
                            <div class="bg-primary text-white rounded-circle d-flex align-items-center justify-content-center mx-auto mb-3 shadow" style="width: 88px; height: 88px; font-size: 2.5rem;">
                                <i class="bi bi-person-fill"></i>
                            </div>
                            <h5 class="fw-bold mb-1"><asp:Label ID="lblSideName" runat="server"></asp:Label></h5>
                            <p class="small text-muted mb-2"><asp:Label ID="lblSideEmail" runat="server"></asp:Label></p>
                            <div class="veg-pill mx-auto mb-3"><span class="veg-badge"></span>Pure Veg Diner</div>
                            <div class="border-top pt-3 text-start small">
                                <div class="d-flex justify-content-between py-1"><span class="text-muted">Role:</span><span class="fw-bold text-primary"><asp:Label ID="lblSideRole" runat="server"></asp:Label></span></div>
                                <div class="d-flex justify-content-between py-1"><span class="text-muted">Total Orders:</span><span class="fw-bold"><asp:Label ID="lblTotalOrders" runat="server"></asp:Label></span></div>
                                <div class="d-flex justify-content-between py-1"><span class="text-muted">Status:</span><span class="badge bg-success-subtle text-success"><asp:Label ID="lblSideStatus" runat="server"></asp:Label></span></div>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-8">
                        <!-- Edit Info -->
                        <div class="card border-0 shadow-sm p-4 mb-4">
                            <h5 class="fw-bold mb-3 pb-2 border-bottom">Personal &amp; College Details</h5>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label small fw-semibold">Full Name</label>
                                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label small fw-semibold">Email (Read Only)</label>
                                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label small fw-semibold">Mobile</label>
                                    <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label small fw-semibold">Student / Staff ID</label>
                                    <asp:TextBox ID="txtStudentId" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                                <div class="col-12">
                                    <label class="form-label small fw-semibold">College / Institute</label>
                                    <asp:TextBox ID="txtCollege" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                                <div class="col-12">
                                    <asp:Button ID="btnUpdateProfile" runat="server" Text="Save Profile Changes" CssClass="btn btn-qb-primary" OnClick="btnUpdateProfile_Click" />
                                    <asp:Label ID="lblmsg" runat="server" CssClass="ms-2 small fw-bold"></asp:Label>
                                </div>
                            </div>
                        </div>

                        <!-- Change Password -->
                        <div class="card border-0 shadow-sm p-4">
                            <h5 class="fw-bold mb-3 pb-2 border-bottom">Change Password</h5>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label small fw-semibold">New Password</label>
                                    <asp:TextBox ID="txtNewPwd" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label small fw-semibold">Confirm Password</label>
                                    <asp:TextBox ID="txtConfirmPwd" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                                </div>
                                <div class="col-12">
                                    <asp:Button ID="btnChangePwd" runat="server" Text="Update Password" CssClass="btn btn-outline-dark" OnClick="btnChangePwd_Click" />
                                    <asp:Label ID="lblPwdMsg" runat="server" CssClass="ms-2 small fw-bold"></asp:Label>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

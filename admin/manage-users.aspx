<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="manage-users.aspx.cs" Inherits="QuickBite.admin.manage_users" %>

<%@ Register Assembly="CrystalDecisions.Web" Namespace="CrystalDecisions.Web" TagPrefix="CR" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Manage Users &amp; Staff – QuickBite Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../assets/css/style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="demo-top-bar d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div class="d-flex align-items-center gap-2">
                <span class="badge bg-warning text-dark"><i class="bi bi-shield-lock-fill me-1"></i>Admin Panel</span>
                <span class="d-none d-md-inline">Users, Students &amp; Kitchen Staff Directory</span>
            </div>
            <div class="d-flex align-items-center gap-2">
                <a href="../index.aspx" class="badge bg-secondary border-0 badge-link py-1 px-2 text-decoration-none"><i class="bi bi-house-fill me-1"></i>Home</a>
                <asp:LinkButton ID="lnkTopLogout" runat="server" OnClick="lnkLogout_Click" CssClass="badge bg-danger border-0 badge-link py-1 px-2 text-decoration-none"><i class="bi bi-box-arrow-right me-1"></i>Logout</asp:LinkButton>
            </div>
        </div>

        <div class="app-container">
            <div class="sidebar-backdrop">
            </div>
            <aside class="sidebar">
                <div class="sidebar-brand">
                    <div class="qb-brand-icon"><i class="bi bi-lightning-charge-fill"></i></div>
                    <div>
                        <h5>Quick<span style="color: var(--qb-primary);">Bite</span></h5>
                        <span class="badge bg-warning text-dark">Admin Console</span>
                    </div>
                </div>
                <div class="sidebar-nav">
                    <div class="sidebar-nav-title">Management</div>
                    <a href="dashboard.aspx" class="sidebar-link">
                        <div class="link-content"><i class="bi bi-grid-1x2-fill"></i><span>Dashboard</span></div>
                    </a>
                    <a href="manage-food.aspx" class="sidebar-link">
                        <div class="link-content"><i class="bi bi-egg-fried"></i><span>Manage Food</span></div>
                    </a>
                    <a href="manage-categories.aspx" class="sidebar-link">
                        <div class="link-content"><i class="bi bi-tags-fill"></i><span>Categories</span></div>
                    </a>
                    <a href="manage-orders.aspx" class="sidebar-link">
                        <div class="link-content"><i class="bi bi-receipt-cutoff"></i><span>Manage Orders</span></div>
                    </a>
                    <div class="sidebar-nav-title">Administration</div>
                    <a href="manage-users.aspx" class="sidebar-link active">
                        <div class="link-content"><i class="bi bi-people-fill"></i><span>Users &amp; Staff</span></div>
                    </a>
                    <a href="sales-reports.aspx" class="sidebar-link">
                        <div class="link-content"><i class="bi bi-graph-up-arrow"></i><span>Sales Reports</span></div>
                    </a>
                </div>
                <div class="sidebar-footer">
                    <div class="d-flex align-items-center justify-content-between">
                        <div class="small">
                            <div class="fw-bold text-white">
                                <asp:Label ID="lblAdminName" runat="server" Text="Admin"></asp:Label>
                            </div>
                            <div class="text-white-50" style="font-size: 0.72rem;">Canteen Admin</div>
                        </div>
                        <asp:LinkButton ID="lnkSideLogout" runat="server" OnClick="lnkLogout_Click" CssClass="btn btn-sm text-danger p-0"><i class="bi bi-box-arrow-right fs-5"></i></asp:LinkButton>
                    </div>
                </div>
            </aside>

            <div class="main-content">
                <header class="topbar d-flex justify-content-between align-items-center flex-wrap gap-2">

                    <h5 class="mb-0 fw-bold text-dark">Diners, Students & Staff Management
    </h5>

                    <div class="d-flex align-items-center gap-2">

                        <span class="badge bg-light text-dark border p-2">
                            <asp:Label ID="lblUserCount" runat="server"
                                Text="0 Users"></asp:Label>
                        </span>

                        <asp:Button ID="Button1"
                            runat="server"
                            OnClick="btnCrystalReport_Click"
                            Text="All Users Crystal Report"
                            CssClass="btn btn-primary" />

                    </div>

                </header>

                <main class="p-4">
                    <!-- Add New User / Staff Card -->

                    <div class="card border-0 shadow-sm p-4 mb-4">
                        <h5 class="fw-bold mb-3">Add New User / Staff Account</h5>
                        <div class="row g-3">
                            <div class="col-md-3">
                                <label class="form-label small fw-semibold">Full Name *</label>
                                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="e.g. Amit Staff"></asp:TextBox>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label small fw-semibold">Email (@quickbite.com) *</label>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="amit@quickbite.com"></asp:TextBox>
                            </div>
                            <div class="col-md-2">
                                <label class="form-label small fw-semibold">Mobile *</label>
                                <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control" placeholder="9876543210"></asp:TextBox>
                            </div>
                            <div class="col-md-2">
                                <label class="form-label small fw-semibold">ID No</label>
                                <asp:TextBox ID="txtStudentId" runat="server" CssClass="form-control" placeholder="STAFF03"></asp:TextBox>
                            </div>
                            <div class="col-md-2">
                                <label class="form-label small fw-semibold">Password *</label>
                                <asp:TextBox ID="txtPwd" runat="server" CssClass="form-control" placeholder="staff123"></asp:TextBox>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label small fw-semibold">College / Department</label>
                                <asp:TextBox ID="txtCollege" runat="server" CssClass="form-control" Text="QuickBite Campus"></asp:TextBox>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label small fw-semibold">Role</label>
                                <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-select">
                                    <asp:ListItem Value="user">User (Student/Faculty)</asp:ListItem>
                                    <asp:ListItem Value="staff">Staff (Kitchen/Counter)</asp:ListItem>
                                    <asp:ListItem Value="admin">Admin</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-2">
                                <label class="form-label small fw-semibold">Status</label>
                                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                                    <asp:ListItem Value="Active">Active</asp:ListItem>
                                    <asp:ListItem Value="Pending">Pending</asp:ListItem>
                                    <asp:ListItem Value="Inactive">Inactive</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-3 d-flex align-items-end">
                                <asp:Button ID="btnAddUser" runat="server" Text="Create Account" CssClass="btn btn-qb-primary w-100" OnClick="btnAddUser_Click" />
                            </div>
                        </div>
                        <asp:Label ID="lblmsg" runat="server" CssClass="d-block mt-2 small fw-bold"></asp:Label>
                    </div>

                    <!-- Search Bar -->
                    <div class="card border-0 shadow-sm p-3 mb-4">
                        <div class="row g-2 align-items-center">
                            <div class="col-md-5">
                                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search name, email, or student ID..."></asp:TextBox>
                            </div>
                            <div class="col-md-4">
                                <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="form-select">
                                    <asp:ListItem Value="All">All Statuses</asp:ListItem>
                                    <asp:ListItem Value="Active">Active</asp:ListItem>
                                    <asp:ListItem Value="Pending">Pending</asp:ListItem>
                                    <asp:ListItem Value="Inactive">Inactive</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-3">
                                <asp:Button ID="btnFilter" runat="server" Text="Filter" CssClass="btn btn-qb-primary w-100" OnClick="btnFilter_Click" />
                            </div>
                        </div>
                    </div>

                    <!-- Users GridView -->
                    <div class="card border-0 shadow-sm overflow-hidden">
                        <div class="table-responsive">
                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table align-middle table-hover mb-0" GridLines="None" OnRowCommand="GridView1_RowCommand">
                                <Columns>
                                    <asp:BoundField DataField="Id" HeaderText="ID" />
                                    <asp:TemplateField HeaderText="User">
                                        <ItemTemplate>
                                            <div class="fw-bold"><%# Eval("full_name") %></div>
                                            <small class="text-muted"><%# Eval("email") %></small>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="mobile" HeaderText="Mobile" />
                                    <asp:BoundField DataField="studentId" HeaderText="ID No" />
                                    <asp:TemplateField HeaderText="Role">
                                        <ItemTemplate>
                                            <span class="badge bg-dark"><%# Eval("role") %></span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Status">
                                        <ItemTemplate>
                                            <span class='badge <%# Eval("status").ToString() == "Active" ? "bg-success" : "bg-warning text-dark" %>'><%# Eval("status") %></span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Actions">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkToggle" runat="server" CommandName="cmd_toggle" CommandArgument='<%# Eval("Id") %>' CssClass="btn btn-sm btn-outline-primary me-1">Toggle Status</asp:LinkButton>
                                            <asp:LinkButton ID="lnkDel" runat="server" CommandName="cmd_del" CommandArgument='<%# Eval("Id") %>' CssClass="btn btn-sm btn-outline-danger" OnClientClick="return confirm('Delete this user?');">Delete</asp:LinkButton>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>

                            </asp:GridView>
                        </div>
                    </div>
                    <CR:CrystalReportViewer ID="CrystalReportViewer1" runat="server" AutoDataBind="true" />
                </main>
            </div>
        </div>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

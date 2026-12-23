<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="manage-food.aspx.cs" Inherits="QuickBite.manage_food" %>

<%@ Register Assembly="CrystalDecisions.Web" Namespace="CrystalDecisions.Web" TagPrefix="CR" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Manage Food – QuickBite Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../assets/css/style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="demo-top-bar d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div class="d-flex align-items-center gap-2">
                <span class="badge bg-warning text-dark"><i class="bi bi-shield-lock-fill me-1"></i>Admin Panel</span>
                <span class="d-none d-md-inline">Vegetarian Catalog Management</span>
            </div>
            <div class="d-flex align-items-center gap-2">
                <a href="../index.aspx" class="badge bg-secondary border-0 badge-link py-1 px-2 text-decoration-none"><i class="bi bi-house-fill me-1"></i>Home</a>
                <asp:LinkButton ID="lnkTopLogout" runat="server" OnClick="lnkLogout_Click" CssClass="badge bg-danger border-0 badge-link py-1 px-2 text-decoration-none"><i class="bi bi-box-arrow-right me-1"></i>Logout</asp:LinkButton>
            </div>
        </div>

        <div class="app-container">
            <div class="sidebar-backdrop"></div>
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
                    <a href="manage-food.aspx" class="sidebar-link active">
                        <div class="link-content"><i class="bi bi-egg-fried"></i><span>Manage Food</span></div>
                    </a>
                    <a href="manage-categories.aspx" class="sidebar-link">
                        <div class="link-content"><i class="bi bi-tags-fill"></i><span>Categories</span></div>
                    </a>
                    <a href="manage-orders.aspx" class="sidebar-link">
                        <div class="link-content"><i class="bi bi-receipt-cutoff"></i><span>Manage Orders</span></div>
                    </a>
                    <div class="sidebar-nav-title">Administration</div>
                    <a href="manage-users.aspx" class="sidebar-link">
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
                <%--                <header class="topbar">
                    <h5 class="mb-0 fw-bold text-dark">Vegetarian Food Catalog</h5>
                    <span class="veg-pill"><span class="veg-badge"></span>100% Pure Veg</span>
                </header>--%>
                <header class="topbar d-flex justify-content-between align-items-center">

                    <h5 class="mb-0 fw-bold text-dark">Vegetarian Food Catalog
    </h5>

                    <div class="d-flex align-items-center gap-3">
                        <span class="veg-pill">
                            <span class="veg-badge"></span>100% Pure Veg
        </span>

                        <asp:Button ID="btnFoodReport"
                            runat="server"
                            Text="Crystal Report"
                            CssClass="btn btn-primary btn-sm"
                            OnClick="btnFoodReport_Click" />
                    </div>

                </header>

                <main class="p-4">
                    <!-- Add / Edit Food Form -->
                    <div class="card border-0 shadow-sm p-4 mb-4">
                        <h5 class="fw-bold mb-3">
                            <asp:Label ID="lblFormTitle" runat="server" Text="Add New Vegetarian Dish"></asp:Label></h5>
                        <div class="row g-3">
                            <div class="col-md-4">
                                <label class="form-label small fw-semibold">Category *</label>
                                <asp:DropDownList ID="drpcat" runat="server" CssClass="form-select"></asp:DropDownList>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label small fw-semibold">Dish Name *</label>
                                <asp:TextBox ID="txtnm" runat="server" CssClass="form-control" placeholder="e.g. Paneer Burger"></asp:TextBox>
                            </div>
                            <div class="col-md-2">
                                <label class="form-label small fw-semibold">Price (₹) *</label>
                                <asp:TextBox ID="txtprc" runat="server" CssClass="form-control" TextMode="Number" placeholder="90"></asp:TextBox>
                            </div>
                            <div class="col-md-2">
                                <label class="form-label small fw-semibold">Stock *</label>
                                <asp:TextBox ID="txtstk" runat="server" CssClass="form-control" TextMode="Number" placeholder="25"></asp:TextBox>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label small fw-semibold">Prep Time</label>
                                <asp:TextBox ID="txtprep" runat="server" CssClass="form-control" placeholder="10-12 mins"></asp:TextBox>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label small fw-semibold">Badge</label>
                                <asp:TextBox ID="txtbadge" runat="server" CssClass="form-control" placeholder="Bestseller"></asp:TextBox>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label small fw-semibold">Availability</label>
                                <asp:DropDownList ID="ddlAvail" runat="server" CssClass="form-select">
                                    <asp:ListItem Value="Available">Available</asp:ListItem>
                                    <asp:ListItem Value="Sold Out">Sold Out</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label small fw-semibold">Food Image (.png/.jpg)</label>
                                <asp:FileUpload ID="flpimg" runat="server" CssClass="form-control" />
                            </div>
                            <div class="col-md-6">
                                <label class="form-label small fw-semibold">Ingredients</label>
                                <asp:TextBox ID="txting" runat="server" CssClass="form-control" placeholder="Paneer, Bun, Cheese..."></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label small fw-semibold">Description</label>
                                <asp:TextBox ID="txtdsc" runat="server" CssClass="form-control" placeholder="Fresh pure veg dish..."></asp:TextBox>
                            </div>
                            <div class="col-12 d-flex gap-2 align-items-center">
                                <asp:Button ID="Button1" runat="server" Text="Add Product" CssClass="btn btn-qb-primary" OnClick="Button1_Click" />
                                <asp:Button ID="btnCancel" runat="server" Text="Clear" CssClass="btn btn-outline-secondary" OnClick="btnCancel_Click" />
                                <asp:Label ID="lblmsg" runat="server" CssClass="small fw-bold ms-2"></asp:Label>
                            </div>
                        </div>
                    </div>

                    <!-- Filter Bar -->
                    <div class="card border-0 shadow-sm p-3 mb-4">
                        <div class="row g-2 align-items-center">
                            <div class="col-md-5">
                                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search dish name..."></asp:TextBox>
                            </div>
                            <div class="col-md-4">
                                <asp:DropDownList ID="ddlFilterCat" runat="server" CssClass="form-select"></asp:DropDownList>
                            </div>
                            <div class="col-md-3 d-flex gap-2">
                                <asp:Button ID="btnFilter" runat="server" Text="Filter" CssClass="btn btn-qb-primary w-100" OnClick="btnFilter_Click" />
                            </div>
                        </div>
                    </div>

                    <!-- Food GridView -->
                    <div class="card border-0 shadow-sm overflow-hidden">
                        <div class="table-responsive">

                            <asp:GridView ID="GridView1" runat="server"
                                AutoGenerateColumns="False"
                                CssClass="table align-middle table-hover mb-0"
                                GridLines="None"
                                OnRowCommand="GridView1_RowCommand">
                                <Columns>
                                    <asp:TemplateField HeaderText="Image">
                                        <ItemTemplate>
                                            <asp:Image ID="Image1" runat="server" Height="100" Width="100" ImageUrl='<%# Eval("Food_Img") %>' CssClass="rounded-3 object-fit-cover border" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Dish">
                                        <ItemTemplate>
                                            <div class="fw-bold text-dark"><%# Eval("Food_Name") %></div>
                                            <small class="text-muted"><%# Eval("Cat_Name") %></small>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Price">
                                        <ItemTemplate>
                                            <strong class="text-primary">₹<%# Eval("Food_Price") %></strong>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="Food_Stock" HeaderText="Stock" />
                                    <asp:BoundField DataField="Food_PrepTime" HeaderText="Prep Time" />
                                    <asp:TemplateField HeaderText="Status">
                                        <ItemTemplate>
                                            <span class='badge <%# Eval("Food_Available").ToString() == "Available" ? "bg-success" : "bg-danger" %>'><%# Eval("Food_Available") %></span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Actions">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkToggle" runat="server" CommandName="cmd_toggle" CommandArgument='<%# Eval("Food_Id") %>' CssClass="btn btn-sm btn-outline-warning me-1">Toggle</asp:LinkButton>
                                            <asp:LinkButton ID="lnkEdit" runat="server" CommandName="cmd_edit" CommandArgument='<%# Eval("Food_Id") %>' CssClass="btn btn-sm btn-outline-primary me-1">Edit</asp:LinkButton>
                                            <asp:LinkButton ID="lnkDel" runat="server" CommandName="cmd_del" CommandArgument='<%# Eval("Food_Id") %>' CssClass="btn btn-sm btn-outline-danger" OnClientClick="return confirm('Delete this dish?');">Delete</asp:LinkButton>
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

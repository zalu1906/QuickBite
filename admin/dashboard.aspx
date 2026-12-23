<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="dashboard.aspx.cs" Inherits="QuickBite.admin.dashboard" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Admin Dashboard – QuickBite Smart Canteen</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../assets/css/style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <!-- Top Admin Announcement Bar -->
        <div class="demo-top-bar d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div class="d-flex align-items-center gap-2">
                <span class="badge bg-warning text-dark"><i class="bi bi-shield-lock-fill me-1"></i>Admin Panel</span>
                <span class="d-none d-md-inline">Canteen Management &amp; Executive Overview</span>
            </div>
            <div class="d-flex align-items-center gap-2">
                <a href="../index.aspx" class="badge bg-secondary border-0 badge-link py-1 px-2 text-decoration-none">
                    <i class="bi bi-house-fill me-1"></i>Home
                </a>
                <asp:LinkButton ID="lnkTopLogout" runat="server" OnClick="lnkLogout_Click" CssClass="badge bg-danger border-0 badge-link py-1 px-2 text-decoration-none">
                    <i class="bi bi-box-arrow-right me-1"></i>Logout
                </asp:LinkButton>
            </div>
        </div>

        <div class="app-container">
            <div class="sidebar-backdrop"></div>

            <!-- Admin Sidebar -->
            <aside class="sidebar">
                <div class="sidebar-brand">
                    <div class="qb-brand-icon">
                        <i class="bi bi-lightning-charge-fill"></i>
                    </div>
                    <div>
                        <h5>Quick<span style="color:var(--qb-primary);">Bite</span></h5>
                        <span class="badge bg-warning text-dark">Admin Console</span>
                    </div>
                </div>

                <div class="sidebar-nav">
                    <div class="sidebar-nav-title">Management</div>
                    <a href="dashboard.aspx" class="sidebar-link active">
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
                    <a href="manage-users.aspx" class="sidebar-link">
                        <div class="link-content"><i class="bi bi-people-fill"></i><span>Users &amp; Staff</span></div>
                    </a>
                    <a href="sales-reports.aspx" class="sidebar-link">
                        <div class="link-content"><i class="bi bi-graph-up-arrow"></i><span>Sales Reports</span></div>
                    </a>
                </div>

                <div class="sidebar-footer">
                    <div class="d-flex align-items-center justify-content-between">
                        <div class="d-flex align-items-center gap-2">
                            <div class="bg-warning text-dark rounded-circle p-2 fw-bold" style="width: 32px; height: 32px; display: flex; align-items: center; justify-content: center;">A</div>
                            <div class="small">
                                <div class="fw-bold text-white"><asp:Label ID="lblAdminName" runat="server" Text="Admin"></asp:Label></div>
                                <div class="text-white-50" style="font-size: 0.72rem;">Canteen Admin</div>
                            </div>
                        </div>
                        <asp:LinkButton ID="lnkSideLogout" runat="server" OnClick="lnkLogout_Click" CssClass="btn btn-sm text-danger p-0" ToolTip="Logout">
                            <i class="bi bi-box-arrow-right fs-5"></i>
                        </asp:LinkButton>
                    </div>
                </div>
            </aside>

            <!-- Main Content -->
            <div class="main-content">
                <header class="topbar">
                    <div class="d-flex align-items-center gap-3">
                        <h5 class="mb-0 fw-bold text-dark">Canteen Overview &amp; Dashboard</h5>
                    </div>
                    <div class="d-flex align-items-center gap-3">
                        <div class="veg-pill d-none d-md-inline-flex">
                            <span class="veg-badge"></span>100% Pure Veg Canteen
                        </div>
                        <span class="badge bg-light text-dark border p-2">
                            <i class="bi bi-person-shield text-warning me-1"></i><asp:Label ID="lblTopEmail" runat="server"></asp:Label>
                        </span>
                    </div>
                </header>

                <main class="p-4">
                    <!-- Metric Cards -->
                    <div class="row g-3 mb-4">
                        <div class="col-sm-6 col-xl-3">
                            <div class="stat-card">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <div class="stat-label">Total Orders</div>
                                        <div class="stat-val"><asp:Label ID="lblTotalOrders" runat="server" Text="0"></asp:Label></div>
                                        <small class="text-success">All pre-orders</small>
                                    </div>
                                    <div class="stat-icon primary"><i class="bi bi-receipt"></i></div>
                                </div>
                            </div>
                        </div>

                        <div class="col-sm-6 col-xl-3">
                            <div class="stat-card">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <div class="stat-label">Total Revenue</div>
                                        <div class="stat-val">₹<asp:Label ID="lblRevenue" runat="server" Text="0"></asp:Label></div>
                                        <small class="text-success">Active &amp; completed orders</small>
                                    </div>
                                    <div class="stat-icon success"><i class="bi bi-cash-stack"></i></div>
                                </div>
                            </div>
                        </div>

                        <div class="col-sm-6 col-xl-3">
                            <div class="stat-card">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <div class="stat-label">Pending / In Prep</div>
                                        <div class="stat-val text-warning"><asp:Label ID="lblPendingOrders" runat="server" Text="0"></asp:Label></div>
                                        <small class="text-muted">In kitchen queue</small>
                                    </div>
                                    <div class="stat-icon warning"><i class="bi bi-hourglass-split"></i></div>
                                </div>
                            </div>
                        </div>

                        <div class="col-sm-6 col-xl-3">
                            <div class="stat-card">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <div class="stat-label">Pure Veg Dishes</div>
                                        <div class="stat-val text-success"><asp:Label ID="lblTotalFoods" runat="server" Text="0"></asp:Label></div>
                                        <small class="text-muted"><asp:Label ID="lblAvailableFoods" runat="server" Text="0"></asp:Label> available</small>
                                    </div>
                                    <div class="stat-icon info"><i class="bi bi-egg-fried"></i></div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Recent Orders & Top Dishes -->
                    <div class="row g-4">
                        <div class="col-lg-8">
                            <div class="card border-0 shadow-sm overflow-hidden">
                                <div class="card-header bg-white p-3 d-flex justify-content-between align-items-center">
                                    <h5 class="fw-bold mb-0">Recent Pre-Orders</h5>
                                    <a href="manage-orders.aspx" class="btn btn-sm btn-outline-primary">View All Orders</a>
                                </div>
                                <div class="table-responsive">
                                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table align-middle table-hover mb-0" GridLines="None">
                                        <Columns>
                                            <asp:BoundField DataField="Order_No" HeaderText="Order ID" />
                                            <asp:TemplateField HeaderText="Token">
                                                <ItemTemplate>
                                                    <span class="badge bg-warning text-dark fw-bold"><%# Eval("Token_No") %></span>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="Cust_Name" HeaderText="Customer" />
                                            <asp:BoundField DataField="Pickup_Slot" HeaderText="Pickup Slot" />
                                            <asp:TemplateField HeaderText="Total">
                                                <ItemTemplate>
                                                    <strong>₹<%# Eval("Total_Amount") %></strong>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Status">
                                                <ItemTemplate>
                                                    <span class="badge bg-info text-dark"><%# Eval("Order_Status") %></span>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>
                                </div>
                            </div>
                        </div>

                        <div class="col-lg-4">
                            <div class="card border-0 shadow-sm p-4 h-100">
                                <h5 class="fw-bold mb-3 pb-2 border-bottom">Popular Dishes</h5>
                                <asp:DataList ID="DataList1" runat="server" CssClass="w-100">
                                    <ItemTemplate>
                                        <div class="d-flex align-items-center justify-content-between p-2 mb-2 rounded border bg-light">
                                            <div class="d-flex align-items-center gap-2">
                                                <asp:Image ID="Image1" runat="server" Height="100" Width="100" ImageUrl='<%# Eval("Food_Img") %>' CssClass="rounded object-fit-cover" />
                                                <div>
                                                    <div class="fw-bold small text-dark"><%# Eval("Food_Name") %></div>
                                                    <small class="text-primary fw-bold">₹<%# Eval("Food_Price") %></small>
                                                </div>
                                            </div>
                                            <span class="badge bg-success-subtle text-success"><%# Eval("Food_Available") %></span>
                                        </div>
                                    </ItemTemplate>
                                </asp:DataList>
                            </div>
                        </div>
                    </div>
                </main>
            </div>
        </div>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

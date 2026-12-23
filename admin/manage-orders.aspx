<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="manage-orders.aspx.cs" Inherits="QuickBite.admin.manage_orders" %>
<%@ Register Assembly="CrystalDecisions.Web" Namespace="CrystalDecisions.Web" TagPrefix="CR" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Manage Orders – QuickBite Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../assets/css/style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="demo-top-bar d-flex justify-content-between align-items-center flex-wrap gap-2 no-print">
            <div class="d-flex align-items-center gap-2">
                <span class="badge bg-warning text-dark"><i class="bi bi-shield-lock-fill me-1"></i>Admin Panel</span>
                <span class="d-none d-md-inline">Live Orders Console &amp; Status Management</span>
            </div>
            <div class="d-flex align-items-center gap-2">
                <a href="../index.aspx" class="badge bg-secondary border-0 badge-link py-1 px-2 text-decoration-none"><i class="bi bi-house-fill me-1"></i>Home</a>
                <asp:LinkButton ID="lnkTopLogout" runat="server" OnClick="lnkLogout_Click" CssClass="badge bg-danger border-0 badge-link py-1 px-2 text-decoration-none"><i class="bi bi-box-arrow-right me-1"></i>Logout</asp:LinkButton>
            </div>
        </div>

        <div class="app-container">
            <div class="sidebar-backdrop"></div>
            <aside class="sidebar no-print">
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
                    <a href="manage-orders.aspx" class="sidebar-link active">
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
                <header class="topbar no-print">
                    <h5 class="mb-0 fw-bold text-dark">Pre-Orders Operations</h5>
                    <button type="button" class="btn btn-outline-secondary btn-sm" onclick="window.print()">
                        <i class="bi bi-printer me-1"></i>Print Orders Log
                   
                    </button>
                    <asp:Button ID="btnCrystalReport"
                        runat="server"
                        OnClick="btnCrystalReport_Click"
                        Text="All Orders Crystal Report"
                        CssClass="btn btn-primary" />
                </header>

                <main class="p-4">
                    <!-- Filter Bar -->
                    <div class="card border-0 shadow-sm p-3 mb-4 no-print">
                        <div class="row g-2 align-items-center">
                            <div class="col-md-5">
                                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search Order No, Token, or Customer..."></asp:TextBox>
                            </div>
                            <div class="col-md-4">
                                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                                    <asp:ListItem Value="All">All Order Statuses</asp:ListItem>
                                    <asp:ListItem Value="Pending">Pending</asp:ListItem>
                                    <asp:ListItem Value="Accepted">Accepted</asp:ListItem>
                                    <asp:ListItem Value="Preparing">Preparing</asp:ListItem>
                                    <asp:ListItem Value="Ready for Pickup">Ready for Pickup</asp:ListItem>
                                    <asp:ListItem Value="Completed">Completed</asp:ListItem>
                                    <asp:ListItem Value="Cancelled">Cancelled</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-3">
                                <asp:Button ID="btnFilter" runat="server" Text="Filter Orders" CssClass="btn btn-qb-primary w-100" OnClick="btnFilter_Click" />
                            </div>
                        </div>
                    </div>

                    <!-- Selected Order Items Details Panel -->
                    <asp:Panel ID="PanelItems" runat="server" Visible="false" CssClass="card border-0 shadow-sm p-4 mb-4">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h5 class="fw-bold mb-0">Order Details:
                                <asp:Label ID="lblSelectedOrder" runat="server" CssClass="text-primary"></asp:Label></h5>
                            <asp:Button ID="btnCloseItems" runat="server" Text="Close" CssClass="btn btn-sm btn-outline-secondary" OnClick="btnCloseItems_Click" />
                        </div>
                        <asp:GridView ID="GridViewItems" runat="server" AutoGenerateColumns="False" CssClass="table align-middle mb-0" GridLines="None">
                            <Columns>
                                <asp:TemplateField HeaderText="Image">
                                    <ItemTemplate>
                                        <asp:Image ID="imgItem" runat="server" Height="100" Width="100" ImageUrl='<%# Eval("Food_Img") %>' CssClass="rounded border object-fit-cover" />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="Food_Name" HeaderText="Dish Name" />
                                <asp:TemplateField HeaderText="Price">
                                    <ItemTemplate>₹<%# Eval("Food_Price") %></ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="Qty" HeaderText="Quantity" />
                                <asp:TemplateField HeaderText="Line Total">
                                    <ItemTemplate><strong>₹<%# Eval("Line_Total") %></strong></ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </asp:Panel>

                    <!-- Orders GridView -->
                    <div class="card border-0 shadow-sm overflow-hidden">
                        <div class="table-responsive">
                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table align-middle table-hover mb-0" GridLines="None" OnRowCommand="GridView1_RowCommand">
                                <Columns>
                                    <asp:BoundField DataField="Order_No" HeaderText="Order No" />
                                    <asp:TemplateField HeaderText="Token">
                                        <ItemTemplate>
                                            <span class="badge bg-warning text-dark fw-bold"><%# Eval("Token_No") %></span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Customer">
                                        <ItemTemplate>
                                            <div class="fw-bold"><%# Eval("Cust_Name") %></div>
                                            <small class="text-muted"><%# Eval("Cust_Phone") %></small>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Pickup">
                                        <ItemTemplate>
                                            <div><%# Eval("Pickup_Date") %></div>
                                            <small class="text-muted"><%# Eval("Pickup_Slot") %></small>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="Total_Items" HeaderText="Items" />
                                    <asp:TemplateField HeaderText="Total">
                                        <ItemTemplate><strong class="text-primary">₹<%# Eval("Total_Amount") %></strong></ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Status">
                                        <ItemTemplate>
                                            <span class="badge bg-info text-dark"><%# Eval("Order_Status") %></span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Actions">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkView" runat="server" CommandName="cmd_view" CommandArgument='<%# Eval("Order_Id") %>' CssClass="btn btn-sm btn-outline-dark me-1">Items</asp:LinkButton>
                                            <asp:LinkButton ID="lnkPrep" runat="server" CommandName="cmd_prep" CommandArgument='<%# Eval("Order_Id") %>' CssClass="btn btn-sm btn-outline-primary me-1">Preparing</asp:LinkButton>
                                            <asp:LinkButton ID="lnkReady" runat="server" CommandName="cmd_ready" CommandArgument='<%# Eval("Order_Id") %>' CssClass="btn btn-sm btn-outline-success me-1">Ready</asp:LinkButton>
                                            <asp:LinkButton ID="lnkComp" runat="server" CommandName="cmd_comp" CommandArgument='<%# Eval("Order_Id") %>' CssClass="btn btn-sm btn-success me-1">Complete</asp:LinkButton>
                                            <asp:LinkButton ID="lnkCancel" runat="server" CommandName="cmd_cancel" CommandArgument='<%# Eval("Order_Id") %>' CssClass="btn btn-sm btn-outline-danger">Cancel</asp:LinkButton>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                    <!-- Crystal Report Viewer -->
                    <div class="card border-0 shadow-sm p-3 mt-4">

                        <CR:CrystalReportViewer ID="CrystalReportViewer1" runat="server" AutoDataBind="true" />

                    </div>
                    
                </main>
            </div>
        </div>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

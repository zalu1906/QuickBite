
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="sales-reports.aspx.cs" Inherits="QuickBite.admin.sales_reports" %>
<%@ Register Assembly="CrystalDecisions.Web" Namespace="CrystalDecisions.Web" TagPrefix="CR" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Sales Reports - QuickBite Admin</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../assets/css/style.css" />
</head>

<body>
<form id="form1" runat="server">

    <!-- Top Bar -->
    <div class="demo-top-bar d-flex justify-content-between align-items-center flex-wrap gap-2 no-print">

        <div class="d-flex align-items-center gap-2">
            <span class="badge bg-warning text-dark">
                <i class="bi bi-shield-lock-fill me-1"></i>Admin Panel
            </span>
            <span class="d-none d-md-inline">Sales & Revenue Management</span>
        </div>

        <div class="d-flex align-items-center gap-2">
            <a href="../index.aspx" class="badge bg-secondary border-0 badge-link py-1 px-2 text-decoration-none">
                <i class="bi bi-house-fill me-1"></i>Home
            </a>

            <asp:LinkButton ID="lnkTopLogout" runat="server"
                OnClick="lnkLogout_Click"
                CssClass="badge bg-danger border-0 badge-link py-1 px-2 text-decoration-none">
                <i class="bi bi-box-arrow-right me-1"></i>Logout
            </asp:LinkButton>
        </div>

    </div>

    <div class="app-container">

        <div class="sidebar-backdrop"></div>

        <!-- Sidebar -->
        <aside class="sidebar no-print">

            <div class="sidebar-brand">

                <div class="qb-brand-icon">
                    <i class="bi bi-lightning-charge-fill"></i>
                </div>

                <div>
                    <h5>Quick<span style="color: var(--qb-primary);">Bite</span></h5>
                    <span class="badge bg-warning text-dark">Admin Console</span>
                </div>

            </div>

            <div class="sidebar-nav">

                <div class="sidebar-nav-title">Management</div>

                <a href="dashboard.aspx" class="sidebar-link">
                    <div class="link-content">
                        <i class="bi bi-grid-1x2-fill"></i>
                        <span>Dashboard</span>
                    </div>
                </a>

                <a href="manage-food.aspx" class="sidebar-link">
                    <div class="link-content">
                        <i class="bi bi-egg-fried"></i>
                        <span>Manage Food</span>
                    </div>
                </a>

                <a href="manage-categories.aspx" class="sidebar-link">
                    <div class="link-content">
                        <i class="bi bi-tags-fill"></i>
                        <span>Categories</span>
                    </div>
                </a>

                <a href="manage-orders.aspx" class="sidebar-link">
                    <div class="link-content">
                        <i class="bi bi-receipt-cutoff"></i>
                        <span>Manage Orders</span>
                    </div>
                </a>

                <div class="sidebar-nav-title">Administration</div>

                <a href="manage-users.aspx" class="sidebar-link">
                    <div class="link-content">
                        <i class="bi bi-people-fill"></i>
                        <span>Users & Staff</span>
                    </div>
                </a>

                <a href="sales-reports.aspx" class="sidebar-link active">
                    <div class="link-content">
                        <i class="bi bi-graph-up-arrow"></i>
                        <span>Sales Reports</span>
                    </div>
                </a>

            </div>

            <div class="sidebar-footer">

                <div class="d-flex align-items-center justify-content-between">

                    <div class="small">
                        <div class="fw-bold text-white">
                            <asp:Label ID="lblAdminName" runat="server" Text="Admin"></asp:Label>
                        </div>

                        <div class="text-white-50" style="font-size:0.72rem;">
                            Canteen Admin
                        </div>
                    </div>

                    <asp:LinkButton ID="lnkSideLogout" runat="server"
                        OnClick="lnkLogout_Click"
                        CssClass="btn btn-sm text-danger p-0">
                        <i class="bi bi-box-arrow-right fs-5"></i>
                    </asp:LinkButton>

                </div>

            </div>

        </aside>

        <!-- Main Content -->
        <div class="main-content">

            <!-- Header -->
            <header class="topbar no-print">

                <h5 class="mb-0 fw-bold text-dark">
                    Sales & Revenue Reports
                </h5>

                <div class="d-flex gap-2 flex-wrap">

                    <asp:Button ID="btnExportCsv" runat="server"
                        Text="Export CSV"
                        CssClass="btn btn-outline-secondary btn-sm"
                        OnClick="btnExportCsv_Click" />

                    <button type="button"
                        class="btn btn-outline-dark btn-sm"
                        onclick="window.print()">

                        <i class="bi bi-printer me-1"></i>
                        Print Report

                    </button>

                    <asp:Button ID="btnCrystalReport" runat="server"
                        Text="Crystal Report"
                        CssClass="btn btn-primary btn-sm"
                        OnClick="btnCrystalReport_Click"
                        CausesValidation="false" />

                </div>

            </header>

            <main class="p-4">

                <!-- Summary Cards -->
                <div class="row g-3 mb-4">

                    <div class="col-md-4">
                        <div class="stat-card">
                            <div class="stat-label">
                                <i class="bi bi-cart-check me-1"></i>
                                Total Valid Orders
                            </div>

                            <div class="stat-val">
                                <asp:Label ID="lblTotalOrders" runat="server" Text="0"></asp:Label>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-4">
                        <div class="stat-card">
                            <div class="stat-label">
                                <i class="bi bi-currency-rupee me-1"></i>
                                Gross Revenue
                            </div>

                            <div class="stat-val text-success">
                                ₹<asp:Label ID="lblTotalRevenue" runat="server" Text="0.00"></asp:Label>
                            </div>
                        </div>
                    </div>

                    <div class="col-md-4">
                        <div class="stat-card">
                            <div class="stat-label">
                                <i class="bi bi-graph-up-arrow me-1"></i>
                                Average Order Value
                            </div>

                            <div class="stat-val text-primary">
                                ₹<asp:Label ID="lblAvgOrder" runat="server" Text="0.00"></asp:Label>
                            </div>
                        </div>
                    </div>

                </div>

                <!-- Sales Tables -->
                <div class="row g-4">

                    <!-- Item Wise Sales -->
                    <div class="col-lg-5">

                        <div class="card border-0 shadow-sm overflow-hidden">

                            <div class="card-header bg-white p-3">
                                <h6 class="fw-bold mb-0">
                                    <i class="bi bi-egg-fried me-2 text-primary"></i>
                                    Item-Wise Sales Summary
                                </h6>
                            </div>

                            <div class="table-responsive">

                                <asp:GridView ID="GridViewItems" runat="server"
                                    AutoGenerateColumns="False"
                                    CssClass="table align-middle table-hover mb-0"
                                    GridLines="None"
                                    EmptyDataText="No sales records found.">

                                    <Columns>

                                        <asp:BoundField DataField="Food_Name"
                                            HeaderText="Food Name" />

                                        <asp:BoundField DataField="Total_Qty"
                                            HeaderText="Qty Sold" />

                                        <asp:TemplateField HeaderText="Revenue">
                                            <ItemTemplate>
                                                <strong class="text-success">
                                                    ₹<%# Eval("Total_Revenue") %>
                                                </strong>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                    </Columns>

                                </asp:GridView>

                            </div>

                        </div>

                    </div>

                    <!-- Orders Revenue Log -->
                    <div class="col-lg-7">

                        <div class="card border-0 shadow-sm overflow-hidden">

                            <div class="card-header bg-white p-3">
                                <h6 class="fw-bold mb-0">
                                    <i class="bi bi-receipt me-2 text-primary"></i>
                                    Orders Revenue Log
                                </h6>
                            </div>

                            <div class="table-responsive">

                                <asp:GridView ID="GridViewOrders" runat="server"
                                    AutoGenerateColumns="False"
                                    CssClass="table align-middle table-hover mb-0"
                                    GridLines="None"
                                    EmptyDataText="No order records found.">

                                    <Columns>

                                        <asp:BoundField DataField="Order_No"
                                            HeaderText="Order No" />

                                        <asp:BoundField DataField="Token_No"
                                            HeaderText="Token" />

                                        <asp:BoundField DataField="Cust_Name"
                                            HeaderText="Customer" />

                                        <asp:TemplateField HeaderText="Status">
                                            <ItemTemplate>
                                                <span class="badge bg-info text-dark">
                                                    <%# Eval("Order_Status") %>
                                                </span>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Amount">
                                            <ItemTemplate>
                                                <strong class="text-success">
                                                    ₹<%# Eval("Total_Amount") %>
                                                </strong>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                    </Columns>

                                </asp:GridView>

                            </div>

                        </div>

                    </div>

                </div>

                <!-- Crystal Report Viewer -->
               <%-- <div class="card border-0 shadow-sm p-3 mt-4">

                    <div class="card-header bg-white border-0">
                        <h6 class="fw-bold mb-0">
                            <i class="bi bi-file-earmark-pdf me-2 text-danger"></i>
                            Sales Crystal Report Preview
                        </h6>
                    </div>--%>

                    <div class="table-responsive">
                        <CR:CrystalReportViewer
                            ID="CrystalReportViewer1"
                            runat="server"
                            AutoDataBind="true" />
                    </div>

                </div>

            </main>

        </div>

    </div>

</form>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

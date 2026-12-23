<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="dashboard.aspx.cs" Inherits="QuickBite.staff.dashboard" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Staff Dashboard – QuickBite Kitchen Operations</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../assets/css/style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="demo-top-bar d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div class="d-flex align-items-center gap-2">
                <span class="badge bg-success text-white"><i class="bi bi-cup-hot-fill me-1"></i>Kitchen Staff Panel</span>
                <span class="d-none d-md-inline">Fast Order Fulfillment &amp; Counter Verification</span>
            </div>
            <div class="d-flex align-items-center gap-2">
                <a href="../index.aspx" class="badge bg-secondary border-0 badge-link py-1 px-2 text-decoration-none"><i class="bi bi-house-fill me-1"></i>Home</a>
                <asp:LinkButton ID="lnkTopLogout" runat="server" OnClick="lnkLogout_Click" CssClass="badge bg-danger border-0 badge-link py-1 px-2 text-decoration-none"><i class="bi bi-box-arrow-right me-1"></i>Logout</asp:LinkButton>
            </div>
        </div>

        <div class="app-container">
            <div class="sidebar-backdrop"></div>
            <aside class="sidebar">
                <div class="sidebar-brand bg-dark">
                    <div class="qb-brand-icon bg-success"><i class="bi bi-cup-hot-fill"></i></div>
                    <div>
                        <h5>Quick<span style="color:var(--qb-veg-green);">Bite</span></h5>
                        <span class="badge bg-success">Kitchen Staff</span>
                    </div>
                </div>
                <div class="sidebar-nav">
                    <div class="sidebar-nav-title">Kitchen Operations</div>
                    <a href="dashboard.aspx" class="sidebar-link active"><div class="link-content"><i class="bi bi-speedometer2"></i><span>Kitchen Dashboard</span></div></a>
                    <a href="preparation-queue.aspx" class="sidebar-link">
                        <div class="link-content"><i class="bi bi-fire"></i><span>Preparation Queue</span></div>
                        <span class="badge bg-warning text-dark rounded-pill"><asp:Label ID="lblSidePending" runat="server" Text="0"></asp:Label></span>
                    </a>
                    <a href="ready-for-pickup.aspx" class="sidebar-link">
                        <div class="link-content"><i class="bi bi-bell-fill"></i><span>Ready for Pickup</span></div>
                        <span class="badge bg-success rounded-pill"><asp:Label ID="lblSideReady" runat="server" Text="0"></asp:Label></span>
                    </a>
                    <a href="stock-availability.aspx" class="sidebar-link"><div class="link-content"><i class="bi bi-check2-square"></i><span>Stock Availability</span></div></a>
                </div>
                <div class="sidebar-footer">
                    <div class="d-flex align-items-center justify-content-between">
                        <div class="small">
                            <div class="fw-bold text-white"><asp:Label ID="lblStaffName" runat="server" Text="Staff"></asp:Label></div>
                            <div class="text-white-50" style="font-size:0.72rem;">Kitchen Staff</div>
                        </div>
                        <asp:LinkButton ID="lnkSideLogout" runat="server" OnClick="lnkLogout_Click" CssClass="btn btn-sm text-danger p-0"><i class="bi bi-box-arrow-right fs-5"></i></asp:LinkButton>
                    </div>
                </div>
            </aside>

            <div class="main-content">
                <header class="topbar">
                    <h5 class="mb-0 fw-bold text-dark">Kitchen Display &amp; Prep Overview</h5>
                    <span class="veg-pill"><span class="veg-badge"></span>100% Pure Veg Kitchen</span>
                </header>

                <main class="p-4">
                    <div class="row g-3 mb-4">
                        <div class="col-sm-6 col-xl-3">
                            <div class="stat-card">
                                <div class="stat-label">New Orders (Pending)</div>
                                <div class="stat-val text-warning"><asp:Label ID="lblPending" runat="server" Text="0"></asp:Label></div>
                            </div>
                        </div>
                        <div class="col-sm-6 col-xl-3">
                            <div class="stat-card">
                                <div class="stat-label">Accepted / Preparing</div>
                                <div class="stat-val text-primary"><asp:Label ID="lblPreparing" runat="server" Text="0"></asp:Label></div>
                            </div>
                        </div>
                        <div class="col-sm-6 col-xl-3">
                            <div class="stat-card">
                                <div class="stat-label">Ready for Pickup</div>
                                <div class="stat-val text-success"><asp:Label ID="lblReady" runat="server" Text="0"></asp:Label></div>
                            </div>
                        </div>
                        <div class="col-sm-6 col-xl-3">
                            <div class="stat-card">
                                <div class="stat-label">Completed Orders</div>
                                <div class="stat-val text-dark"><asp:Label ID="lblCompleted" runat="server" Text="0"></asp:Label></div>
                            </div>
                        </div>
                    </div>

                    <!-- Active Kitchen Queue -->
                    <div class="card border-0 shadow-sm overflow-hidden">
                        <div class="card-header bg-white p-3 d-flex justify-content-between align-items-center">
                            <h5 class="fw-bold mb-0">Live Kitchen Orders</h5>
                            <a href="preparation-queue.aspx" class="btn btn-sm btn-qb-primary">Open Full Queue</a>
                        </div>
                        <div class="table-responsive">
                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table align-middle table-hover mb-0" GridLines="None" OnRowCommand="GridView1_RowCommand" EmptyDataText="No active orders in kitchen!">
                                <Columns>
                                    <asp:BoundField DataField="Order_No" HeaderText="Order No" />
                                    <asp:TemplateField HeaderText="Token">
                                        <ItemTemplate><span class="badge bg-warning text-dark fw-bold"><%# Eval("Token_No") %></span></ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="Cust_Name" HeaderText="Customer" />
                                    <asp:BoundField DataField="Pickup_Slot" HeaderText="Pickup Slot" />
                                    <asp:BoundField DataField="Total_Items" HeaderText="Items" />
                                    <asp:TemplateField HeaderText="Status">
                                        <ItemTemplate><span class="badge bg-info text-dark"><%# Eval("Order_Status") %></span></ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Kitchen Action">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkAccept" runat="server" CommandName="cmd_accept" CommandArgument='<%# Eval("Order_Id") %>' Visible='<%# Eval("Order_Status").ToString() == "Pending" %>' CssClass="btn btn-sm btn-primary me-1">Accept</asp:LinkButton>
                                            <asp:LinkButton ID="lnkPrep" runat="server" CommandName="cmd_prep" CommandArgument='<%# Eval("Order_Id") %>' Visible='<%# Eval("Order_Status").ToString() == "Accepted" || Eval("Order_Status").ToString() == "Pending" %>' CssClass="btn btn-sm btn-warning me-1">Start Prep</asp:LinkButton>
                                            <asp:LinkButton ID="lnkReady" runat="server" CommandName="cmd_ready" CommandArgument='<%# Eval("Order_Id") %>' Visible='<%# Eval("Order_Status").ToString() != "Ready for Pickup" %>' CssClass="btn btn-sm btn-success">Mark Ready</asp:LinkButton>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                </main>
            </div>
        </div>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

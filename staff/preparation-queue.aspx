<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="preparation-queue.aspx.cs" Inherits="QuickBite.staff.preparation_queue" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Preparation Queue – QuickBite Kitchen Staff</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../assets/css/style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="demo-top-bar d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div class="d-flex align-items-center gap-2">
                <span class="badge bg-success text-white"><i class="bi bi-fire me-1"></i>Kitchen Preparation Queue</span>
                <span class="d-none d-md-inline">Workflow: Accept &rarr; Start Cooking &rarr; Mark Ready</span>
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
                    <div><h5>Quick<span style="color:var(--qb-veg-green);">Bite</span></h5><span class="badge bg-success">Kitchen Staff</span></div>
                </div>
                <div class="sidebar-nav">
                    <div class="sidebar-nav-title">Kitchen Operations</div>
                    <a href="dashboard.aspx" class="sidebar-link"><div class="link-content"><i class="bi bi-speedometer2"></i><span>Kitchen Dashboard</span></div></a>
                    <a href="preparation-queue.aspx" class="sidebar-link active"><div class="link-content"><i class="bi bi-fire"></i><span>Preparation Queue</span></div></a>
                    <a href="ready-for-pickup.aspx" class="sidebar-link"><div class="link-content"><i class="bi bi-bell-fill"></i><span>Ready for Pickup</span></div></a>
                    <a href="stock-availability.aspx" class="sidebar-link"><div class="link-content"><i class="bi bi-check2-square"></i><span>Stock Availability</span></div></a>
                </div>
                <div class="sidebar-footer">
                    <div class="d-flex align-items-center justify-content-between">
                        <div class="small"><div class="fw-bold text-white"><asp:Label ID="lblStaffName" runat="server" Text="Staff"></asp:Label></div><div class="text-white-50" style="font-size:0.72rem;">Kitchen Staff</div></div>
                        <asp:LinkButton ID="lnkSideLogout" runat="server" OnClick="lnkLogout_Click" CssClass="btn btn-sm text-danger p-0"><i class="bi bi-box-arrow-right fs-5"></i></asp:LinkButton>
                    </div>
                </div>
            </aside>

            <div class="main-content">
                <header class="topbar">
                    <h5 class="mb-0 fw-bold text-dark">Live Food Cooking &amp; Ticket Queue</h5>
                    <asp:Button ID="btnRefresh" runat="server" Text="Refresh Queue" CssClass="btn btn-sm btn-outline-secondary" OnClick="btnRefresh_Click" />
                </header>

                <main class="p-4">
                    <div class="d-flex gap-2 mb-4 flex-wrap">
                        <asp:Button ID="btnActive" runat="server" Text="Active Orders" CssClass="btn btn-sm btn-dark rounded-pill" OnClick="btnStage_Click" CommandArgument="Active" />
                        <asp:Button ID="btnPending" runat="server" Text="Pending" CssClass="btn btn-sm btn-outline-warning text-dark rounded-pill" OnClick="btnStage_Click" CommandArgument="Pending" />
                        <asp:Button ID="btnAccepted" runat="server" Text="Accepted" CssClass="btn btn-sm btn-outline-info text-dark rounded-pill" OnClick="btnStage_Click" CommandArgument="Accepted" />
                        <asp:Button ID="btnPreparing" runat="server" Text="Preparing" CssClass="btn btn-sm btn-outline-primary rounded-pill" OnClick="btnStage_Click" CommandArgument="Preparing" />
                        <asp:Button ID="btnReady" runat="server" Text="Ready for Pickup" CssClass="btn btn-sm btn-outline-success rounded-pill" OnClick="btnStage_Click" CommandArgument="Ready for Pickup" />
                    </div>

                    <!-- Selected Order Items -->
                    <asp:Panel ID="PanelItems" runat="server" Visible="false" CssClass="card border-0 shadow-sm p-4 mb-4">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h5 class="fw-bold mb-0">Cooking Ticket Items: <asp:Label ID="lblSelectedOrder" runat="server" CssClass="text-primary"></asp:Label></h5>
                            <asp:Button ID="btnCloseItems" runat="server" Text="Close" CssClass="btn btn-sm btn-outline-secondary" OnClick="btnCloseItems_Click" />
                        </div>
                        <asp:GridView ID="GridViewItems" runat="server" AutoGenerateColumns="False" CssClass="table align-middle mb-0" GridLines="None">
                            <Columns>
                                <asp:TemplateField HeaderText="Image">
                                    <ItemTemplate><asp:Image ID="Image1" runat="server" Height="100" Width="100" ImageUrl='<%# Eval("Food_Img") %>' CssClass="rounded border object-fit-cover" /></ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="Food_Name" HeaderText="Dish" />
                                <asp:BoundField DataField="Qty" HeaderText="Quantity" />
                            </Columns>
                        </asp:GridView>
                    </asp:Panel>

                    <!-- Queue GridView -->
                    <div class="card border-0 shadow-sm overflow-hidden">
                        <div class="table-responsive">
                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table align-middle table-hover mb-0" GridLines="None" OnRowCommand="GridView1_RowCommand" EmptyDataText="No orders in this stage!">
                                <Columns>
                                    <asp:BoundField DataField="Order_No" HeaderText="Order No" />
                                    <asp:TemplateField HeaderText="Token"><ItemTemplate><span class="badge bg-warning text-dark fw-bold"><%# Eval("Token_No") %></span></ItemTemplate></asp:TemplateField>
                                    <asp:BoundField DataField="Cust_Name" HeaderText="Customer" />
                                    <asp:BoundField DataField="Pickup_Slot" HeaderText="Pickup Slot" />
                                    <asp:BoundField DataField="Special_Notes" HeaderText="Cooking Notes" />
                                    <asp:TemplateField HeaderText="Status"><ItemTemplate><span class="badge bg-info text-dark"><%# Eval("Order_Status") %></span></ItemTemplate></asp:TemplateField>
                                    <asp:TemplateField HeaderText="Actions">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkItems" runat="server" CommandName="cmd_items" CommandArgument='<%# Eval("Order_Id") %>' CssClass="btn btn-sm btn-outline-dark me-1">Items</asp:LinkButton>
                                            <asp:LinkButton ID="lnkAccept" runat="server" CommandName="cmd_accept" CommandArgument='<%# Eval("Order_Id") %>' Visible='<%# Eval("Order_Status").ToString() == "Pending" %>' CssClass="btn btn-sm btn-primary me-1">Accept</asp:LinkButton>
                                            <asp:LinkButton ID="lnkPrep" runat="server" CommandName="cmd_prep" CommandArgument='<%# Eval("Order_Id") %>' Visible='<%# Eval("Order_Status").ToString() == "Pending" || Eval("Order_Status").ToString() == "Accepted" %>' CssClass="btn btn-sm btn-warning me-1">Start Cooking</asp:LinkButton>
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

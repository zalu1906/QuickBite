<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="my-orders.aspx.cs" Inherits="QuickBite.user.my_orders" %>

<%@ Register Assembly="CrystalDecisions.Web" Namespace="CrystalDecisions.Web" TagPrefix="CR" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>My Orders – QuickBite Smart Canteen</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../assets/css/style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="demo-top-bar d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div class="d-flex align-items-center gap-2">
                <span class="badge bg-warning text-dark"><i class="bi bi-person-badge me-1"></i>User Panel</span>
                <span class="d-none d-md-inline">Live tracking of your tokens &amp; pickup schedules</span>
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
                    <span class="fw-semibold small d-none d-md-inline">
                        <asp:Label ID="lblNavName" runat="server"></asp:Label></span>
                    <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#userNavbar"><span class="navbar-toggler-icon"></span></button>
                </div>
                <div class="collapse navbar-collapse" id="userNavbar">
                    <ul class="navbar-nav mx-auto mb-2 mb-lg-0">
                        <li class="nav-item"><a class="nav-link" href="dashboard.aspx">Dashboard</a></li>
                        <li class="nav-item"><a class="nav-link" href="menu.aspx">Canteen Menu</a></li>
                        <li class="nav-item"><a class="nav-link" href="cart.aspx">Cart</a></li>
                        <li class="nav-item"><a class="nav-link active" href="my-orders.aspx">My Orders</a></li>
                        <li class="nav-item"><a class="nav-link" href="profile.aspx">Profile</a></li>
                    </ul>
                </div>
            </div>
        </nav>

        <%-- <header class="py-4 bg-white border-bottom">
            <div class="container d-flex justify-content-between align-items-center flex-wrap gap-2">
                <div>
                    <h2 class="fw-bold mb-0">My Canteen Orders</h2>
                    <p class="text-muted small mb-0">Track kitchen status, token numbers, and receipts</p>
                </div>
                <a href="menu.aspx" class="btn btn-qb-primary btn-sm"><i class="bi bi-plus-lg me-1"></i>New Pre-Order</a>
            </div>
        </header>--%>
        <header class="py-4 bg-white border-bottom">
            <div class="container d-flex justify-content-between align-items-center flex-wrap gap-2">
                <div>
                    <h2 class="fw-bold mb-0">My Canteen Orders</h2>
                    <p class="text-muted small mb-0">Track kitchen status, token numbers, and receipts</p>
                </div>

                <div class="d-flex gap-2">
                    <asp:Button
                        ID="btnCrystalReport"
                        runat="server"
                        Text="Order Crystal Report"
                        CssClass="btn btn-outline-primary btn-sm"
                        CausesValidation="false"
                        OnClick="btnCrystalReport_Click" />

                    <a href="menu.aspx" class="btn btn-qb-primary btn-sm">
                        <i class="bi bi-plus-lg me-1"></i>New Pre-Order
            </a>
                </div>
            </div>
        </header>

        <main class="py-5">
            <div class="container">
                <div class="d-flex gap-2 mb-4">
                    <asp:Button ID="btnAll" runat="server" Text="All Orders" CssClass="btn btn-sm btn-dark rounded-pill" OnClick="btnFilter_Click" CommandArgument="all" />
                    <asp:Button ID="btnActive" runat="server" Text="Active / In-Kitchen" CssClass="btn btn-sm btn-outline-secondary rounded-pill" OnClick="btnFilter_Click" CommandArgument="active" />
                    <asp:Button ID="btnCompleted" runat="server" Text="Completed" CssClass="btn btn-sm btn-outline-secondary rounded-pill" OnClick="btnFilter_Click" CommandArgument="completed" />
                </div>

                <!-- Selected Order Items -->
                <asp:Panel ID="PanelItems" runat="server" Visible="false" CssClass="card border-0 shadow-sm p-4 mb-4">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h5 class="fw-bold mb-0">Order Items:
                            <asp:Label ID="lblSelectedOrder" runat="server" CssClass="text-primary"></asp:Label></h5>
                        <asp:Button ID="btnCloseItems" runat="server" Text="Close" CssClass="btn btn-sm btn-outline-secondary" OnClick="btnCloseItems_Click" />
                    </div>
                    <asp:GridView ID="GridViewItems" runat="server" AutoGenerateColumns="False" CssClass="table align-middle mb-0" GridLines="None">
                        <Columns>
                            <asp:TemplateField HeaderText="Image">
                                <ItemTemplate>
                                    <asp:Image ID="Image1" runat="server" Height="100" Width="100" ImageUrl='<%# Eval("Food_Img") %>' CssClass="rounded border object-fit-cover" />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="Food_Name" HeaderText="Dish Name" />
                            <asp:BoundField DataField="Qty" HeaderText="Quantity" />
                            <asp:TemplateField HeaderText="Total">
                                <ItemTemplate><strong>₹<%# Eval("Line_Total") %></strong></ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </asp:Panel>

                <!-- Orders GridView -->
                <div class="card border-0 shadow-sm overflow-hidden">
                    <div class="table-responsive">
                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table align-middle table-hover mb-0" GridLines="None" OnRowCommand="GridView1_RowCommand" EmptyDataText="No orders found.">
                            <Columns>
                                <asp:BoundField DataField="Order_No" HeaderText="Order No" />
                                <asp:TemplateField HeaderText="Token">
                                    <ItemTemplate><span class="badge bg-warning text-dark fw-bold"><%# Eval("Token_No") %></span></ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Pickup Slot">
                                    <ItemTemplate><%# Eval("Pickup_Date") %> &bull; <%# Eval("Pickup_Slot") %></ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="Total_Items" HeaderText="Items" />
                                <asp:TemplateField HeaderText="Total">
                                    <ItemTemplate><strong class="text-primary">₹<%# Eval("Total_Amount") %></strong></ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Status">
                                    <ItemTemplate><span class="badge bg-info text-dark"><%# Eval("Order_Status") %></span></ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Actions">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lnkItems" runat="server" CommandName="cmd_items" CommandArgument='<%# Eval("Order_Id") %>' CssClass="btn btn-sm btn-outline-primary me-1">View Items</asp:LinkButton>
                                        <asp:LinkButton ID="lnkReceipt" runat="server" CommandName="cmd_receipt" CommandArgument='<%# Eval("Order_Id") %>' CssClass="btn btn-sm btn-outline-dark me-1">Receipt</asp:LinkButton>
                                        <asp:LinkButton ID="lnkCancel" runat="server" CommandName="cmd_cancel" CommandArgument='<%# Eval("Order_Id") %>' Visible='<%# Eval("Order_Status").ToString() == "Pending" %>' CssClass="btn btn-sm btn-outline-danger" OnClientClick="return confirm('Cancel this order?');">Cancel</asp:LinkButton>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>

                </div>
            </div>
            <CR:CrystalReportViewer ID="CrystalReportViewer1" runat="server" AutoDataBind="true" />
        </main>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    </form>
</body>
</html>

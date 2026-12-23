<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ready-for-pickup.aspx.cs" Inherits="QuickBite.staff.ready_for_pickup" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Ready for Pickup – QuickBite Express Counter</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../assets/css/style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="demo-top-bar d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div class="d-flex align-items-center gap-2">
                <span class="badge bg-success text-white"><i class="bi bi-bell-fill me-1"></i>Pickup Verification Counter</span>
                <span class="d-none d-md-inline">Verify customer order tokens &amp; hand over meals</span>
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
                    <a href="preparation-queue.aspx" class="sidebar-link"><div class="link-content"><i class="bi bi-fire"></i><span>Preparation Queue</span></div></a>
                    <a href="ready-for-pickup.aspx" class="sidebar-link active"><div class="link-content"><i class="bi bi-bell-fill"></i><span>Ready for Pickup</span></div></a>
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
                    <h5 class="mb-0 fw-bold text-dark">Express Pickup Handover Counter</h5>
                    <span class="badge bg-success-subtle text-success border border-success p-2 fw-bold"><asp:Label ID="lblReadyCount" runat="server" Text="0 Orders Ready"></asp:Label></span>
                </header>

                <main class="p-4">
                    <!-- Token Verification Box -->
                    <div class="card border-0 shadow-sm p-4 mb-4 bg-white">
                        <div class="row align-items-center g-3">
                            <div class="col-lg-6">
                                <h5 class="fw-bold mb-1"><i class="bi bi-qr-code-scan text-primary me-2"></i>Fast Diner Token Verification</h5>
                                <p class="text-muted small mb-0">Enter the pickup token (e.g. <code>TK-01</code>) when customer arrives.</p>
                            </div>
                            <div class="col-lg-6">
                                <div class="input-group">
                                    <span class="input-group-text bg-light fw-bold text-muted">TOKEN</span>
                                    <asp:TextBox ID="txtToken" runat="server" CssClass="form-control form-control-lg text-uppercase fw-bold text-primary" placeholder="e.g. TK-01"></asp:TextBox>
                                    <asp:Button ID="btnVerify" runat="server" Text="Verify Token" CssClass="btn btn-qb-primary px-4 fw-bold" OnClick="btnVerify_Click" />
                                </div>
                            </div>
                        </div>

                        <asp:Label ID="lblVerifyMsg" runat="server" CssClass="d-block mt-3 fw-bold"></asp:Label>

                        <asp:Panel ID="PanelVerified" runat="server" Visible="false" CssClass="alert alert-success mt-3 mb-0">
                            <div class="d-flex justify-content-between align-items-center flex-wrap gap-2">
                                <div>
                                    <strong>Order:</strong> <asp:Label ID="lblVOrderNo" runat="server"></asp:Label> &bull;
                                    <strong>Customer:</strong> <asp:Label ID="lblVCustName" runat="server"></asp:Label> &bull;
                                    <strong>Amount:</strong> ₹<asp:Label ID="lblVTotal" runat="server"></asp:Label> &bull;
                                    <strong>Status:</strong> <asp:Label ID="lblVStatus" runat="server"></asp:Label>
                                </div>
                                <asp:Button ID="btnHandoverVerified" runat="server" Text="Handover & Mark Completed" CssClass="btn btn-success btn-sm" OnClick="btnHandoverVerified_Click" />
                            </div>
                        </asp:Panel>
                    </div>

                    <!-- Ready Orders Table -->
                    <div class="card border-0 shadow-sm overflow-hidden">
                        <div class="card-header bg-white p-3"><h6 class="fw-bold mb-0">Orders Ready at Counter</h6></div>
                        <div class="table-responsive">
                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table align-middle table-hover mb-0" GridLines="None" OnRowCommand="GridView1_RowCommand" EmptyDataText="No orders currently ready for pickup.">
                                <Columns>
                                    <asp:BoundField DataField="Order_No" HeaderText="Order No" />
                                    <asp:TemplateField HeaderText="Token"><ItemTemplate><span class="badge bg-warning text-dark fw-bold fs-6"><%# Eval("Token_No") %></span></ItemTemplate></asp:TemplateField>
                                    <asp:BoundField DataField="Cust_Name" HeaderText="Customer" />
                                    <asp:BoundField DataField="Cust_Phone" HeaderText="Mobile" />
                                    <asp:BoundField DataField="Pickup_Slot" HeaderText="Pickup Slot" />
                                    <asp:BoundField DataField="Payment_Mode" HeaderText="Payment" />
                                    <asp:TemplateField HeaderText="Total"><ItemTemplate><strong>₹<%# Eval("Total_Amount") %></strong></ItemTemplate></asp:TemplateField>
                                    <asp:TemplateField HeaderText="Action">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkComplete" runat="server" CommandName="cmd_handover" CommandArgument='<%# Eval("Order_Id") %>' CssClass="btn btn-sm btn-success">Handover &amp; Complete</asp:LinkButton>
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

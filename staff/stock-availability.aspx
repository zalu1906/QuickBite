<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="stock-availability.aspx.cs" Inherits="QuickBite.staff.stock_availability" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Stock &amp; Availability – QuickBite Kitchen Staff</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../assets/css/style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="demo-top-bar d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div class="d-flex align-items-center gap-2">
                <span class="badge bg-success text-white"><i class="bi bi-sliders2 me-1"></i>Kitchen Stock Controls</span>
                <span class="d-none d-md-inline">Portion Controls &amp; Sold Out Switches</span>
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
                    <a href="ready-for-pickup.aspx" class="sidebar-link"><div class="link-content"><i class="bi bi-bell-fill"></i><span>Ready for Pickup</span></div></a>
                    <a href="stock-availability.aspx" class="sidebar-link active"><div class="link-content"><i class="bi bi-check2-square"></i><span>Stock Availability</span></div></a>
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
                    <h5 class="mb-0 fw-bold text-dark">Kitchen Inventory &amp; Availability Toggles</h5>
                    <span class="badge bg-light text-dark border p-2"><asp:Label ID="lblStockCount" runat="server" Text="0 Dishes"></asp:Label></span>
                </header>

                <main class="p-4">
                    <div class="card border-0 shadow-sm p-3 mb-4">
                        <div class="row g-2 align-items-center">
                            <div class="col-md-5">
                                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search dish name..."></asp:TextBox>
                            </div>
                            <div class="col-md-4">
                                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select"></asp:DropDownList>
                            </div>
                            <div class="col-md-3">
                                <asp:Button ID="btnFilter" runat="server" Text="Filter" CssClass="btn btn-qb-primary w-100" OnClick="btnFilter_Click" />
                            </div>
                        </div>
                    </div>

                    <div class="card border-0 shadow-sm overflow-hidden">
                        <div class="table-responsive">
                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table align-middle table-hover mb-0" GridLines="None" OnRowCommand="GridView1_RowCommand">
                                <Columns>
                                    <asp:TemplateField HeaderText="Image">
                                        <ItemTemplate><asp:Image ID="Image1" runat="server" Height="100" Width="100" ImageUrl='<%# Eval("Food_Img") %>' CssClass="rounded-3 object-fit-cover border" /></ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Dish">
                                        <ItemTemplate>
                                            <div class="fw-bold"><%# Eval("Food_Name") %></div>
                                            <small class="text-muted"><%# Eval("Cat_Name") %></small>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Price">
                                        <ItemTemplate>₹<%# Eval("Food_Price") %></ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Update Stock">
                                        <ItemTemplate>
                                            <div class="d-flex align-items-center gap-1">
                                                <asp:TextBox ID="txtStock" runat="server" Text='<%# Eval("Food_Stock") %>' TextMode="Number" CssClass="form-control form-control-sm" Width="70"></asp:TextBox>
                                                <asp:Button ID="btnSaveStock" runat="server" Text="Save" CommandName="UpdateStock" CommandArgument='<%# Eval("Food_Id") %>' CssClass="btn btn-sm btn-outline-primary" />
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Status">
                                        <ItemTemplate>
                                            <span class='badge <%# Eval("Food_Available").ToString() == "Available" ? "bg-success" : "bg-danger" %>'><%# Eval("Food_Available") %></span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Switch">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkToggle" runat="server" CommandName="ToggleAvail" CommandArgument='<%# Eval("Food_Id") %>' CssClass="btn btn-sm btn-outline-warning">Toggle Available / Sold Out</asp:LinkButton>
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

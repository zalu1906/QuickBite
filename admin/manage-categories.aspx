<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="manage-categories.aspx.cs" Inherits="QuickBite.manage_categories" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Manage Categories – QuickBite Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../assets/css/style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="demo-top-bar d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div class="d-flex align-items-center gap-2">
                <span class="badge bg-warning text-dark"><i class="bi bi-shield-lock-fill me-1"></i>Admin Panel</span>
                <span class="d-none d-md-inline">Organize Menu Categories</span>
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
                        <h5>Quick<span style="color:var(--qb-primary);">Bite</span></h5>
                        <span class="badge bg-warning text-dark">Admin Console</span>
                    </div>
                </div>
                <div class="sidebar-nav">
                    <div class="sidebar-nav-title">Management</div>
                    <a href="dashboard.aspx" class="sidebar-link"><div class="link-content"><i class="bi bi-grid-1x2-fill"></i><span>Dashboard</span></div></a>
                    <a href="manage-food.aspx" class="sidebar-link"><div class="link-content"><i class="bi bi-egg-fried"></i><span>Manage Food</span></div></a>
                    <a href="manage-categories.aspx" class="sidebar-link active"><div class="link-content"><i class="bi bi-tags-fill"></i><span>Categories</span></div></a>
                    <a href="manage-orders.aspx" class="sidebar-link"><div class="link-content"><i class="bi bi-receipt-cutoff"></i><span>Manage Orders</span></div></a>
                    <div class="sidebar-nav-title">Administration</div>
                    <a href="manage-users.aspx" class="sidebar-link"><div class="link-content"><i class="bi bi-people-fill"></i><span>Users &amp; Staff</span></div></a>
                    <a href="sales-reports.aspx" class="sidebar-link"><div class="link-content"><i class="bi bi-graph-up-arrow"></i><span>Sales Reports</span></div></a>
                </div>
                <div class="sidebar-footer">
                    <div class="d-flex align-items-center justify-content-between">
                        <div class="small"><div class="fw-bold text-white"><asp:Label ID="lblAdminName" runat="server" Text="Admin"></asp:Label></div><div class="text-white-50" style="font-size:0.72rem;">Canteen Admin</div></div>
                        <asp:LinkButton ID="lnkSideLogout" runat="server" OnClick="lnkLogout_Click" CssClass="btn btn-sm text-danger p-0"><i class="bi bi-box-arrow-right fs-5"></i></asp:LinkButton>
                    </div>
                </div>
            </aside>

            <div class="main-content">
                <header class="topbar">
                    <h5 class="mb-0 fw-bold text-dark">Manage Menu Categories</h5>
                </header>

                <main class="p-4">
                    <div class="row g-4">
                        <!-- Add / Update Category -->
                        <div class="col-lg-4">
                            <div class="card border-0 shadow-sm p-4">
                                <h5 class="fw-bold mb-3"><asp:Label ID="lblFormTitle" runat="server" Text="Add New Category"></asp:Label></h5>
                                <div class="mb-3">
                                    <label class="form-label fw-semibold small">Category Name *</label>
                                    <asp:TextBox ID="txtnm" runat="server" CssClass="form-control" placeholder="e.g. South Indian"></asp:TextBox>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label fw-semibold small">Description</label>
                                    <asp:TextBox ID="txtdsc" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="Category description"></asp:TextBox>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label fw-semibold small">Bootstrap Icon</label>
                                    <asp:TextBox ID="txticon" runat="server" CssClass="form-control" Text="bi-tag-fill" placeholder="bi-tag-fill"></asp:TextBox>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label fw-semibold small">Category Image (.png / .jpg)</label>
                                    <asp:FileUpload ID="flpimg" runat="server" CssClass="form-control" />
                                </div>
                                <div class="d-flex gap-2">
                                    <asp:Button ID="Button1" runat="server" Text="Add Category" CssClass="btn btn-qb-primary w-100" OnClick="Button1_Click" />
                                    <asp:Button ID="btnCancel" runat="server" Text="Clear" CssClass="btn btn-outline-secondary" OnClick="btnCancel_Click" />
                                </div>
                                <asp:Label ID="lblmsg" runat="server" CssClass="d-block mt-2 small fw-bold"></asp:Label>
                            </div>
                        </div>

                        <!-- Categories GridView -->
                        <div class="col-lg-8">
                            <div class="card border-0 shadow-sm p-3 mb-3">
                                <div class="input-group">
                                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search categories..."></asp:TextBox>
                                    <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-qb-primary" OnClick="btnSearch_Click" />
                                </div>
                            </div>

                            <div class="card border-0 shadow-sm overflow-hidden">
                                <div class="table-responsive">
                                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table align-middle table-hover mb-0" GridLines="None" OnRowCommand="GridView1_RowCommand">
                                        <Columns>
                                            <asp:TemplateField HeaderText="Image">
                                                <ItemTemplate>
                                                    <asp:Image ID="Image1" runat="server" Height="100" Width="100" ImageUrl='<%# Eval("Cat_Img") %>' CssClass="rounded-3 object-fit-cover border" />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="Cat_Name" HeaderText="Category Name" />
                                            <asp:BoundField DataField="Cat_Desc" HeaderText="Description" />
                                            <asp:TemplateField HeaderText="Dishes">
                                                <ItemTemplate>
                                                    <span class="badge bg-light text-dark border"><%# Eval("Dish_Count") %> Dishes</span>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Actions">
                                                <ItemTemplate>
                                                    <asp:LinkButton ID="lnkEdit" runat="server" CommandName="cmd_edit" CommandArgument='<%# Eval("Cat_Id") %>' CssClass="btn btn-sm btn-outline-primary me-1">Edit</asp:LinkButton>
                                                    <asp:LinkButton ID="lnkDel" runat="server" CommandName="cmd_del" CommandArgument='<%# Eval("Cat_Id") %>' CssClass="btn btn-sm btn-outline-danger" OnClientClick="return confirm('Delete this category?');">Delete</asp:LinkButton>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>
                                </div>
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

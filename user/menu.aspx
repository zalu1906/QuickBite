<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="menu.aspx.cs" Inherits="QuickBite.user.menu" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Canteen Menu – QuickBite (100% Pure Vegetarian)</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../assets/css/style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="demo-top-bar d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div class="d-flex align-items-center gap-2">
                <span class="badge bg-warning text-dark"><i class="bi bi-person-badge me-1"></i>User Panel</span>
                <span class="d-none d-md-inline">Explore Pure Vegetarian Dishes &amp; Add to Cart</span>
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
                    <span class="veg-pill d-none d-sm-inline-flex"><span class="veg-badge"></span>100% Pure Veg</span>
                    <a href="cart.aspx" class="cart-icon-btn" title="View Cart">
                        <i class="bi bi-bag-fill"></i>
                        <asp:Label ID="lblCartCount" runat="server" CssClass="badge" Text="0"></asp:Label>
                    </a>
                    <span class="fw-semibold small d-none d-md-inline"><asp:Label ID="lblNavName" runat="server"></asp:Label></span>
                    <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#userNavbar"><span class="navbar-toggler-icon"></span></button>
                </div>
                <div class="collapse navbar-collapse" id="userNavbar">
                    <ul class="navbar-nav mx-auto mb-2 mb-lg-0">
                        <li class="nav-item"><a class="nav-link" href="dashboard.aspx">Dashboard</a></li>
                        <li class="nav-item"><a class="nav-link active" href="menu.aspx">Canteen Menu</a></li>
                        <li class="nav-item"><a class="nav-link" href="cart.aspx">Cart</a></li>
                        <li class="nav-item"><a class="nav-link" href="my-orders.aspx">My Orders</a></li>
                        <li class="nav-item"><a class="nav-link" href="profile.aspx">Profile</a></li>
                    </ul>
                </div>
            </div>
        </nav>

        <header class="py-4 bg-white border-bottom">
            <div class="container d-flex justify-content-between align-items-center flex-wrap gap-2">
                <div>
                    <div class="veg-pill mb-1"><span class="veg-badge"></span>100% Vegetarian Canteen Catalog</div>
                    <h2 class="fw-bold mb-0">Explore Fresh Food Menu</h2>
                </div>
                <span class="badge bg-light text-dark border px-3 py-2"><asp:Label ID="lblItemCount" runat="server" Text="0 Dishes"></asp:Label></span>
            </div>
        </header>

        <main class="py-4">
            <div class="container">
                <!-- Category-Wise Image Selector -->
                <div class="card border-0 shadow-sm p-3 mb-4">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <h6 class="fw-bold mb-0"><i class="bi bi-grid-fill text-primary me-1"></i>Browse Category-Wise</h6>
                        <asp:LinkButton ID="lnkAllCat" runat="server" OnClick="btnReset_Click" CssClass="small fw-bold text-primary text-decoration-none">Show All Categories</asp:LinkButton>
                    </div>
                    <div class="table-responsive">
                        <asp:DataList ID="DataListCat" runat="server" RepeatColumns="6" RepeatDirection="Horizontal" CssClass="w-100" CellPadding="6" OnItemCommand="DataListCat_ItemCommand">
                            <ItemTemplate>
                                <asp:LinkButton ID="lnkCatCard" runat="server" CommandName="cmd_cat" CommandArgument='<%# Eval("Cat_Id") %>' CssClass="card text-center p-2 border text-decoration-none h-100">
                                    <div class="mx-auto mb-1">
                                        <asp:Image ID="imgCat" runat="server" Height="100" Width="100" ImageUrl='<%# Eval("Cat_Img") %>' CssClass="rounded-3 object-fit-cover border" />
                                    </div>
                                    <div class="fw-bold text-dark small"><%# Eval("Cat_Name") %></div>
                                    <small class="text-muted"><%# Eval("Dish_Count") %> Items</small>
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:DataList>
                    </div>
                </div>

                <div class="row g-4">
                    <!-- Filter Sidebar -->
                    <aside class="col-lg-3">
                        <div class="card border-0 shadow-sm p-4">
                            <h5 class="fw-bold mb-3"><i class="bi bi-sliders me-1"></i>Filter Dishes</h5>

                            <div class="mb-3">
                                <label class="form-label fw-semibold small">Search by Name</label>
                                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="e.g. Burger, Thali..."></asp:TextBox>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-semibold small">Category</label>
                                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select"></asp:DropDownList>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-semibold small">Max Price (₹)</label>
                                <asp:DropDownList ID="ddlMaxPrice" runat="server" CssClass="form-select">
                                    <asp:ListItem Value="0">Any Price</asp:ListItem>
                                    <asp:ListItem Value="60">Under ₹60</asp:ListItem>
                                    <asp:ListItem Value="100">Under ₹100</asp:ListItem>
                                    <asp:ListItem Value="150">Under ₹150</asp:ListItem>
                                    <asp:ListItem Value="250">Under ₹250</asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <div class="d-grid gap-2">
                                <asp:Button ID="btnApply" runat="server" Text="Apply Filters" CssClass="btn btn-qb-primary" OnClick="btnApply_Click" />
                                <asp:Button ID="btnReset" runat="server" Text="Reset All" CssClass="btn btn-outline-secondary btn-sm" OnClick="btnReset_Click" />
                            </div>
                        </div>
                    </aside>

                    <!-- Food Grid (DataList) -->
                    <div class="col-lg-9">
                        <asp:Label ID="lblmsg" runat="server" CssClass="d-block mb-2 fw-bold text-success"></asp:Label>
                        <div class="table-responsive">
                            <asp:DataList ID="DataList1" runat="server" RepeatColumns="3" RepeatDirection="Horizontal" CssClass="w-100" CellPadding="10" OnItemCommand="DataList1_ItemCommand">
                                <ItemTemplate>
                                    <div class="card border-0 shadow-sm rounded-4 h-100 p-3 text-center">
                                        <div class="mb-2">
                                            <asp:Image ID="Image1" runat="server" Height="100" Width="100" ImageUrl='<%# Eval("Food_Img") %>' CssClass="rounded-3 object-fit-cover border" />
                                        </div>
                                        <div class="mb-1">
                                            <span class='badge <%# Eval("Food_Available").ToString() == "Available" ? "bg-success" : "bg-danger" %>'><%# Eval("Food_Available") %></span>
                                        </div>
                                        <h6 class="fw-bold text-dark mb-1"><%# Eval("Food_Name") %></h6>
                                        <small class="text-muted d-block mb-1"><%# Eval("Cat_Name") %> &bull; <%# Eval("Food_PrepTime") %></small>
                                        <div class="text-primary fw-bold fs-5 mb-2">₹<%# Eval("Food_Price") %></div>
                                        <div class="d-flex justify-content-center gap-2">
                                            <asp:LinkButton ID="LinkButton1" runat="server" CommandName="cmd_vdl" CommandArgument='<%# Eval("Food_Id") %>' CssClass="btn btn-sm btn-outline-secondary">
                                                View Detail
                                            </asp:LinkButton>
                                            <asp:LinkButton ID="LinkButton2" runat="server" CommandName="cmd_addc" CommandArgument='<%# Eval("Food_Id") %>' Enabled='<%# Eval("Food_Available").ToString() == "Available" %>' CssClass='<%# Eval("Food_Available").ToString() == "Available" ? "btn btn-sm btn-qb-primary" : "btn btn-sm btn-secondary disabled" %>'>
                                                Add to Cart
                                            </asp:LinkButton>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:DataList>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="dashboard.aspx.cs" Inherits="QuickBite.user.dashboard" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>User Dashboard – QuickBite Smart Canteen</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../assets/css/style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <!-- Top User Bar -->
        <div class="demo-top-bar d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div class="d-flex align-items-center gap-2">
                <span class="badge bg-warning text-dark"><i class="bi bi-person-badge me-1"></i>User Panel Active</span>
                <span class="d-none d-md-inline">Signed in as: <asp:Label ID="lblTopEmail" runat="server" CssClass="fw-bold"></asp:Label></span>
            </div>
            <div class="d-flex align-items-center gap-2">
                <a href="../index.aspx" class="badge bg-secondary border-0 badge-link py-1 px-2 text-decoration-none"><i class="bi bi-house-fill me-1"></i>Home</a>
                <asp:LinkButton ID="lnkTopLogout" runat="server" OnClick="lnkLogout_Click" CssClass="badge bg-danger border-0 badge-link py-1 px-2 text-decoration-none"><i class="bi bi-box-arrow-right me-1"></i>Logout</asp:LinkButton>
            </div>
        </div>

        <!-- User Navbar -->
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
                    <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#userNavbar">
                        <span class="navbar-toggler-icon"></span>
                    </button>
                </div>

                <div class="collapse navbar-collapse" id="userNavbar">
                    <ul class="navbar-nav mx-auto mb-2 mb-lg-0">
                        <li class="nav-item"><a class="nav-link active" href="dashboard.aspx">Dashboard</a></li>
                        <li class="nav-item"><a class="nav-link" href="menu.aspx">Canteen Menu</a></li>
                        <li class="nav-item"><a class="nav-link" href="cart.aspx">Cart</a></li>
                        <li class="nav-item"><a class="nav-link" href="my-orders.aspx">My Orders</a></li>
                        <li class="nav-item"><a class="nav-link" href="profile.aspx">Profile</a></li>
                    </ul>
                </div>
            </div>
        </nav>

        <main class="py-4">
            <div class="container">
                <!-- Welcome Banner -->
                <div class="card border-0 rounded-4 overflow-hidden shadow-sm mb-4" style="background: linear-gradient(135deg, #FFF8F0 0%, #FFE8D6 100%);">
                    <div class="card-body p-4 p-md-5">
                        <div class="row align-items-center g-4">
                            <div class="col-lg-8">
                                <span class="badge bg-white text-primary border shadow-sm px-3 py-1 mb-2">
                                    <i class="bi bi-sun-fill text-warning me-1"></i>Lunch Time Pre-Orders Open
                                </span>
                                <h2 class="fw-bold mb-2">Welcome, <asp:Label ID="lblWelcomeName" runat="server" CssClass="text-primary"></asp:Label>!</h2>
                                <p class="text-muted mb-4" style="max-width: 580px;">
                                    Pre-order your favorite pure vegetarian meals now, skip the counter lines, and pick up your hot food during your recess slot.
                                </p>
                                <div class="input-group" style="max-width: 500px;">
                                    <asp:TextBox ID="txtQuickSearch" runat="server" CssClass="form-control py-2" placeholder="Search burger, dosa, thali, cold coffee..."></asp:TextBox>
                                    <asp:Button ID="btnQuickSearch" runat="server" Text="Search Menu" CssClass="btn btn-qb-primary px-4" OnClick="btnQuickSearch_Click" />
                                </div>
                            </div>
                            <div class="col-lg-4 text-center d-none d-lg-block">
                                <img src="../image/burger.jpg" alt="QuickBite Specials" class="img-fluid rounded-4 shadow" style="max-height: 190px; object-fit: cover;" />
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Quick Action Cards -->
                <div class="row g-3 mb-4">
                    <div class="col-6 col-md-3">
                        <a href="menu.aspx" class="card border-0 shadow-sm p-3 text-center text-decoration-none h-100">
                            <div class="stat-icon primary mx-auto mb-2"><i class="bi bi-book-half"></i></div>
                            <h6 class="fw-bold mb-1 text-dark">Explore Menu</h6>
                            <small class="text-muted"><asp:Label ID="lblTotalDishes" runat="server" Text="0"></asp:Label> Pure Veg Items</small>
                        </a>
                    </div>
                    <div class="col-6 col-md-3">
                        <a href="cart.aspx" class="card border-0 shadow-sm p-3 text-center text-decoration-none h-100">
                            <div class="stat-icon warning mx-auto mb-2"><i class="bi bi-bag-check-fill"></i></div>
                            <h6 class="fw-bold mb-1 text-dark">My Cart</h6>
                            <small class="text-muted"><asp:Label ID="lblCartSummary" runat="server" Text="0"></asp:Label> Items ready</small>
                        </a>
                    </div>
                    <div class="col-6 col-md-3">
                        <a href="my-orders.aspx" class="card border-0 shadow-sm p-3 text-center text-decoration-none h-100">
                            <div class="stat-icon success mx-auto mb-2"><i class="bi bi-receipt-cutoff"></i></div>
                            <h6 class="fw-bold mb-1 text-dark">My Orders</h6>
                            <small class="text-muted"><asp:Label ID="lblOrderCount" runat="server" Text="0"></asp:Label> Total Orders</small>
                        </a>
                    </div>
                    <div class="col-6 col-md-3">
                        <a href="profile.aspx" class="card border-0 shadow-sm p-3 text-center text-decoration-none h-100">
                            <div class="stat-icon info mx-auto mb-2"><i class="bi bi-person-fill"></i></div>
                            <h6 class="fw-bold mb-1 text-dark">My Profile</h6>
                            <small class="text-muted">Manage Details</small>
                        </a>
                    </div>
                </div>

                <!-- Recent Orders -->
                <div class="card border-0 shadow-sm p-4 mb-4">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h5 class="fw-bold mb-0">My Recent Orders</h5>
                        <a href="my-orders.aspx" class="btn btn-sm btn-outline-primary">View All</a>
                    </div>
                    <div class="table-responsive">
                        <asp:GridView ID="GridViewOrders" runat="server" AutoGenerateColumns="False" CssClass="table align-middle mb-0" GridLines="None" EmptyDataText="No orders placed yet. Explore the menu to order!">
                            <Columns>
                                <asp:BoundField DataField="Order_No" HeaderText="Order No" />
                                <asp:TemplateField HeaderText="Token">
                                    <ItemTemplate><span class="badge bg-warning text-dark fw-bold"><%# Eval("Token_No") %></span></ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="Pickup_Slot" HeaderText="Pickup Slot" />
                                <asp:TemplateField HeaderText="Total">
                                    <ItemTemplate><strong>₹<%# Eval("Total_Amount") %></strong></ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Status">
                                    <ItemTemplate><span class="badge bg-info text-dark"><%# Eval("Order_Status") %></span></ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>

                <!-- Popular Vegetarian Dishes -->
                <div class="card border-0 shadow-sm p-4">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h5 class="fw-bold mb-0">Popular Canteen Specials</h5>
                        <a href="menu.aspx" class="btn btn-sm btn-qb-primary">Full Menu</a>
                    </div>
                    <div class="table-responsive">
                        <asp:DataList ID="DataList1" runat="server" RepeatColumns="3" RepeatDirection="Horizontal" CssClass="w-100" CellPadding="10" OnItemCommand="DataList1_ItemCommand">
                            <ItemTemplate>
                                <div class="card border h-100 p-3 text-center rounded-4">
                                    <div class="mb-2">
                                        <asp:Image ID="Image1" runat="server" Height="100" Width="100" ImageUrl='<%# Eval("Food_Img") %>' CssClass="rounded-3 object-fit-cover border" />
                                    </div>
                                    <h6 class="fw-bold text-dark mb-1"><%# Eval("Food_Name") %></h6>
                                    <small class="text-muted d-block mb-1"><%# Eval("Cat_Name") %></small>
                                    <div class="text-primary fw-bold mb-2">₹<%# Eval("Food_Price") %></div>
                                    <div class="d-flex justify-content-center gap-2">
                                        <asp:LinkButton ID="lnkDetail" runat="server" CommandName="cmd_vdl" CommandArgument='<%# Eval("Food_Id") %>' CssClass="btn btn-sm btn-outline-secondary">Details</asp:LinkButton>
                                        <asp:LinkButton ID="lnkAdd" runat="server" CommandName="cmd_addc" CommandArgument='<%# Eval("Food_Id") %>' CssClass="btn btn-sm btn-qb-primary">Add to Cart</asp:LinkButton>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:DataList>
                    </div>
                </div>
            </div>
        </main>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

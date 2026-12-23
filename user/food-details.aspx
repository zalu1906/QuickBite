<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="food-details.aspx.cs" Inherits="QuickBite.user.food_details" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Food Details – QuickBite Smart Canteen</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../assets/css/style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="demo-top-bar d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div class="d-flex align-items-center gap-2">
                <span class="badge bg-warning text-dark"><i class="bi bi-person-badge me-1"></i>User Panel</span>
                <span class="d-none d-md-inline">Dish Specifications (100% Pure Veg)</span>
            </div>
            <div class="d-flex align-items-center gap-2">
                <a href="menu.aspx" class="badge bg-secondary border-0 badge-link py-1 px-2 text-decoration-none"><i class="bi bi-arrow-left me-1"></i>Back to Menu</a>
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

        <main class="py-5">
            <div class="container">
                <div class="card border-0 shadow-sm p-4 rounded-4 mb-5">
                    <div class="row g-4 align-items-center">
                        <div class="col-md-4 text-center">
                            <asp:Image ID="imgFood" runat="server" Height="100" Width="100" CssClass="rounded-4 border object-fit-cover" />
                        </div>
                        <div class="col-md-8">
                            <div class="d-flex align-items-center gap-2 mb-2">
                                <span class="veg-pill"><span class="veg-badge"></span>Pure Veg</span>
                                <asp:Label ID="lblCategory" runat="server" CssClass="badge bg-light text-dark border"></asp:Label>
                                <asp:Label ID="lblStatus" runat="server" CssClass="badge bg-success"></asp:Label>
                            </div>
                            <h2 class="fw-bold mb-2"><asp:Label ID="lblFoodName" runat="server"></asp:Label></h2>
                            <div class="fs-3 fw-bold text-primary mb-3">₹<asp:Label ID="lblPrice" runat="server"></asp:Label></div>
                            <p class="text-muted mb-3"><asp:Label ID="lblDesc" runat="server"></asp:Label></p>
                            <div class="small text-muted mb-2"><strong>Prep Time:</strong> <asp:Label ID="lblPrepTime" runat="server"></asp:Label> &bull; <strong>Available Stock:</strong> <asp:Label ID="lblStock" runat="server"></asp:Label></div>
                            <div class="small text-muted mb-4"><strong>Ingredients:</strong> <asp:Label ID="lblIngredients" runat="server"></asp:Label></div>

                            <div class="d-flex align-items-center gap-3">
                                <label class="fw-semibold small">Qty:</label>
                                <asp:TextBox ID="txtQty" runat="server" Text="1" TextMode="Number" CssClass="form-control" Width="80"></asp:TextBox>
                                <asp:Button ID="btnAddToCart" runat="server" Text="Add to Cart" CssClass="btn btn-qb-primary px-4" OnClick="btnAddToCart_Click" />
                            </div>
                            <asp:Label ID="lblmsg" runat="server" CssClass="d-block mt-2 fw-bold text-danger small"></asp:Label>
                        </div>
                    </div>
                </div>

                <!-- Related Dishes -->
                <h4 class="fw-bold mb-3">You Might Also Like</h4>
                <div class="table-responsive">
                    <asp:DataList ID="DataListRelated" runat="server" RepeatColumns="4" RepeatDirection="Horizontal" CssClass="w-100" CellPadding="10" OnItemCommand="DataListRelated_ItemCommand">
                        <ItemTemplate>
                            <div class="card border-0 shadow-sm p-3 text-center rounded-4 h-100">
                                <div class="mb-2">
                                    <asp:Image ID="Image1" runat="server" Height="100" Width="100" ImageUrl='<%# Eval("Food_Img") %>' CssClass="rounded-3 object-fit-cover border" />
                                </div>
                                <h6 class="fw-bold text-dark mb-1"><%# Eval("Food_Name") %></h6>
                                <div class="text-primary fw-bold mb-2">₹<%# Eval("Food_Price") %></div>
                                <asp:LinkButton ID="lnkView" runat="server" CommandName="cmd_vdl" CommandArgument='<%# Eval("Food_Id") %>' CssClass="btn btn-sm btn-outline-primary">View Detail</asp:LinkButton>
                            </div>
                        </ItemTemplate>
                    </asp:DataList>
                </div>
            </div>
        </main>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

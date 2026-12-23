<%@ Page Language="C#" EnableEventValidation="true" AutoEventWireup="true" CodeBehind="cart.aspx.cs" Inherits="QuickBite.user.cart" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>My Cart – QuickBite Smart Canteen</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../assets/css/style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="demo-top-bar d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div class="d-flex align-items-center gap-2">
                <span class="badge bg-warning text-dark"><i class="bi bi-person-badge me-1"></i>User Panel</span>
                <span class="d-none d-md-inline">Review pre-order items before checkout</span>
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
                    <a href="cart.aspx" class="cart-icon-btn active" title="View Cart">
                        <i class="bi bi-bag-fill"></i>
                        <asp:Label ID="lblCartCount" runat="server" CssClass="badge" Text="0"></asp:Label>
                    </a>
                    <span class="fw-semibold small d-none d-md-inline"><asp:Label ID="lblNavName" runat="server"></asp:Label></span>
                    <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#userNavbar"><span class="navbar-toggler-icon"></span></button>
                </div>
                <div class="collapse navbar-collapse" id="userNavbar">
                    <ul class="navbar-nav mx-auto mb-2 mb-lg-0">
                        <li class="nav-item"><a class="nav-link" href="dashboard.aspx">Dashboard</a></li>
                        <li class="nav-item"><a class="nav-link" href="menu.aspx">Canteen Menu</a></li>
                        <li class="nav-item"><a class="nav-link active" href="cart.aspx">Cart</a></li>
                        <li class="nav-item"><a class="nav-link" href="my-orders.aspx">My Orders</a></li>
                        <li class="nav-item"><a class="nav-link" href="profile.aspx">Profile</a></li>
                    </ul>
                </div>
            </div>
        </nav>

        <header class="py-4 bg-white border-bottom">
            <div class="container d-flex justify-content-between align-items-center flex-wrap gap-2">
                <div>
                    <h2 class="fw-bold mb-0">Your Canteen Cart</h2>
                    <p class="text-muted small mb-0">Freshly prepared vegetarian items for campus pickup</p>
                </div>
                <asp:Button ID="btnClearCart" runat="server" Text="Clear Cart" CssClass="btn btn-outline-danger btn-sm" OnClick="btnClearCart_Click" />
            </div>
        </header>

        <main class="py-5">
            <div class="container">
                <div class="row g-4">
                    <div class="col-lg-8">
                        <div class="card border-0 shadow-sm p-4 mb-3">
                            <div class="table-responsive">
                                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table align-middle mb-0" GridLines="None" OnRowCommand="GridView1_RowCommand" EmptyDataText="Your cart is empty! Browse the menu to add dishes.">
                                    <Columns>
                                        <asp:TemplateField HeaderText="Image">
                                            <ItemTemplate>
                                                <asp:Image ID="Image1" runat="server" Height="100" Width="100" ImageUrl='<%# Eval("Food_Img") %>' CssClass="rounded-3 border object-fit-cover" />
                                            </ItemTemplate>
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
                                        <asp:TemplateField HeaderText="Update Qty">
                                            <ItemTemplate>
                                                <div class="d-flex align-items-center gap-1">
                                                    <asp:TextBox ID="txtUpdateQty" runat="server" Text='<%# Eval("Cart_Qty") %>' TextMode="Number" CssClass="form-control form-control-sm" Width="65"></asp:TextBox>
                                                    <asp:Button ID="btnUpdate" runat="server" Text="Update" CommandName="UpdateQty" CommandArgument='<%# Eval("Cart_Id") %>' CssClass="btn btn-sm btn-outline-primary" />
                                                </div>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Total">
                                            <ItemTemplate>
                                                <strong>₹<%# Convert.ToDecimal(Eval("Food_Price")) * Convert.ToInt32(Eval("Cart_Qty")) %></strong>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Remove">
                                            <ItemTemplate>
                                                <asp:LinkButton ID="lnkRemove" runat="server" CommandName="RemoveItem" CommandArgument='<%# Eval("Cart_Id") %>' CssClass="btn btn-sm btn-outline-danger">Remove</asp:LinkButton>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                        <a href="menu.aspx" class="btn btn-qb-outline"><i class="bi bi-arrow-left me-1"></i>Add More Food</a>
                    </div>

                    <div class="col-lg-4">
                        <div class="card border-0 shadow-sm p-4">
                            <h5 class="fw-bold mb-3 pb-2 border-bottom">Order Summary</h5>
                            <div class="d-flex justify-content-between mb-2 small">
                                <span class="text-muted">Items Subtotal:</span>
                                <span class="fw-semibold">₹<asp:Label ID="lblSubtotal" runat="server" Text="0.00"></asp:Label></span>
                            </div>
                            <div class="d-flex justify-content-between mb-2 small">
                                <span class="text-muted">Canteen GST (5%):</span>
                                <span class="fw-semibold">₹<asp:Label ID="lblTax" runat="server" Text="0.00"></asp:Label></span>
                            </div>
                            <div class="d-flex justify-content-between pt-2 border-top fw-bold fs-5 mb-4">
                                <span>Grand Total:</span>
                                <span class="text-primary">₹<asp:Label ID="lblGrandTotal" runat="server" Text="0.00"></asp:Label></span>
                            </div>
                            <asp:Button ID="Button1" runat="server" Text="Proceed to Checkout" CssClass="btn btn-qb-primary w-100 py-2" OnClick="Button1_Click" />
                            <asp:Label ID="lblmsg" runat="server" CssClass="d-block mt-2 text-danger small text-center"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

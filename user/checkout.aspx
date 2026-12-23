<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="checkout.aspx.cs" Inherits="QuickBite.user.checkout" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Checkout – QuickBite Smart Canteen</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../assets/css/style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="demo-top-bar d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div class="d-flex align-items-center gap-2">
                <span class="badge bg-warning text-dark"><i class="bi bi-clock-history me-1"></i>Pickup Scheduling</span>
                <span class="d-none d-md-inline">Choose your exact lunch time slot and confirm pre-order</span>
            </div>
            <div class="d-flex align-items-center gap-2">
                <a href="cart.aspx" class="badge bg-secondary border-0 badge-link py-1 px-2 text-decoration-none"><i class="bi bi-arrow-left me-1"></i>Back to Cart</a>
                <asp:LinkButton ID="lnkTopLogout" runat="server" OnClick="lnkLogout_Click" CssClass="badge bg-danger border-0 badge-link py-1 px-2 text-decoration-none"><i class="bi bi-box-arrow-right me-1"></i>Logout</asp:LinkButton>
            </div>
        </div>

        <nav class="navbar navbar-expand-lg qb-navbar sticky-top">
            <div class="container">
                <a class="navbar-brand qb-brand" href="dashboard.aspx">
                    <div class="qb-brand-icon"><i class="bi bi-lightning-charge-fill"></i></div>
                    <span>Quick<span class="highlight">Bite</span></span>
                </a>
                <div class="collapse navbar-collapse" id="userNavbar">
                    <ul class="navbar-nav mx-auto mb-2 mb-lg-0">
                        <li class="nav-item"><a class="nav-link" href="dashboard.aspx">Dashboard</a></li>
                        <li class="nav-item"><a class="nav-link" href="menu.aspx">Canteen Menu</a></li>
                        <li class="nav-item"><a class="nav-link" href="cart.aspx">Cart</a></li>
                        <li class="nav-item"><a class="nav-link" href="my-orders.aspx">My Orders</a></li>
                        <li class="nav-item"><a class="nav-link" href="profile.aspx">Profile</a></li>
                    </ul>
                </div>
            </div>
        </nav>

        <header class="py-4 bg-white border-bottom">
            <div class="container">
                <h2 class="fw-bold mb-0">Pre-Order Checkout</h2>
                <p class="text-muted small mb-0">Schedule pickup details and confirm payment at canteen counter</p>
            </div>
        </header>

        <main class="py-5">
            <div class="container">
                <div class="row g-4">
                    <div class="col-lg-7">
                        <!-- Diner Info -->
                        <div class="card border-0 shadow-sm p-4 mb-4">
                            <h5 class="fw-bold mb-3 pb-2 border-bottom"><i class="bi bi-person-circle text-primary me-2"></i>1. Diner Information</h5>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label small fw-semibold">Full Name *</label>
                                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" required="required"></asp:TextBox>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label small fw-semibold">Email *</label>
                                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" required="required"></asp:TextBox>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label small fw-semibold">Mobile Number *</label>
                                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" MaxLength="10" required="required"></asp:TextBox>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label small fw-semibold">Student / Employee ID</label>
                                    <asp:TextBox ID="txtStudentId" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                        </div>

                        <!-- Pickup Slot -->
                        <div class="card border-0 shadow-sm p-4">
                            <h5 class="fw-bold mb-3 pb-2 border-bottom"><i class="bi bi-calendar2-check text-primary me-2"></i>2. Pickup Slot &amp; Payment</h5>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label small fw-semibold">Pickup Date *</label>
                                    <asp:DropDownList ID="ddlDate" runat="server" CssClass="form-select">
                                        <asp:ListItem Value="Today">Today</asp:ListItem>
                                        <asp:ListItem Value="Tomorrow">Tomorrow</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label small fw-semibold">Pickup Time Slot *</label>
                                    <asp:DropDownList ID="ddlSlot" runat="server" CssClass="form-select">
                                        <asp:ListItem Value="12:15 PM - 12:30 PM">12:15 PM - 12:30 PM</asp:ListItem>
                                        <asp:ListItem Value="12:30 PM - 12:45 PM">12:30 PM - 12:45 PM</asp:ListItem>
                                        <asp:ListItem Value="12:45 PM - 1:00 PM">12:45 PM - 1:00 PM</asp:ListItem>
                                        <asp:ListItem Value="1:00 PM - 1:15 PM">1:00 PM - 1:15 PM</asp:ListItem>
                                        <asp:ListItem Value="1:15 PM - 1:30 PM">1:15 PM - 1:30 PM</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label small fw-semibold">Payment Mode</label>
                                    <asp:DropDownList ID="ddlPayment" runat="server" CssClass="form-select">
                                        <asp:ListItem Value="Pay at Counter (UPI)">Pay at Counter (UPI)</asp:ListItem>
                                        <asp:ListItem Value="Pay at Counter (Cash)">Pay at Counter (Cash)</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label small fw-semibold">Special Cooking Notes</label>
                                    <asp:TextBox ID="txtNotes" runat="server" CssClass="form-control" placeholder="e.g. Less spicy"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Summary Column -->
                    <div class="col-lg-5">
                        <div class="card border-0 shadow-sm p-4">
                            <h5 class="fw-bold mb-3 pb-2 border-bottom">Order Summary</h5>
                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table table-sm align-middle mb-3" GridLines="None">
                                <Columns>
                                    <asp:TemplateField HeaderText="Dish">
                                        <ItemTemplate>
                                            <div class="d-flex align-items-center gap-2">
                                                <asp:Image ID="Image1" runat="server" Height="100" Width="100" ImageUrl='<%# Eval("Food_Img") %>' CssClass="rounded border object-fit-cover" />
                                                <div>
                                                    <div class="fw-semibold small"><%# Eval("Food_Name") %></div>
                                                    <small class="text-muted">Qty: <%# Eval("Cart_Qty") %></small>
                                                </div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Total">
                                        <ItemTemplate><strong>₹<%# Convert.ToDecimal(Eval("Food_Price")) * Convert.ToInt32(Eval("Cart_Qty")) %></strong></ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>

                            <div class="d-flex justify-content-between mb-1 small">
                                <span class="text-muted">Subtotal:</span>
                                <span>₹<asp:Label ID="lblSubtotal" runat="server" Text="0.00"></asp:Label></span>
                            </div>
                            <div class="d-flex justify-content-between mb-2 small">
                                <span class="text-muted">GST (5%):</span>
                                <span>₹<asp:Label ID="lblTax" runat="server" Text="0.00"></asp:Label></span>
                            </div>
                            <div class="d-flex justify-content-between pt-2 border-top fw-bold fs-5 mb-4">
                                <span>Total Payable:</span>
                                <span class="text-primary">₹<asp:Label ID="lblTotal" runat="server" Text="0.00"></asp:Label></span>
                            </div>

                            <asp:Button ID="btnPlaceOrder" runat="server" Text="Confirm & Place Pre-Order" CssClass="btn btn-qb-primary w-100 py-2" OnClick="btnPlaceOrder_Click" />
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

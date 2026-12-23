<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="order-confirmation.aspx.cs" Inherits="QuickBite.user.order_confirmation" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Order Confirmation – QuickBite Smart Canteen</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="../assets/css/style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="demo-top-bar d-flex justify-content-between align-items-center flex-wrap gap-2 no-print">
            <div class="d-flex align-items-center gap-2">
                <span class="badge bg-warning text-dark"><i class="bi bi-check2-circle me-1"></i>Order Successful</span>
                <span class="d-none d-md-inline">Your order has been saved to the canteen kitchen queue</span>
            </div>
            <div class="d-flex align-items-center gap-2">
                <a href="my-orders.aspx" class="badge bg-primary border-0 badge-link py-1 px-2 text-decoration-none">My Orders</a>
                <a href="menu.aspx" class="badge bg-success border-0 badge-link py-1 px-2 text-decoration-none">Order More</a>
            </div>
        </div>

        <main class="py-5">
            <div class="container" style="max-width: 720px;">
                <div class="card border-0 shadow-lg rounded-4 overflow-hidden">
                    <div class="bg-success text-white p-4 text-center">
                        <div class="stat-icon bg-white text-success mx-auto mb-3" style="width: 64px; height: 64px; border-radius: 50%; font-size: 2rem;">
                            <i class="bi bi-check-lg"></i>
                        </div>
                        <h3 class="fw-bold mb-1 text-white">Pre-Order Confirmed!</h3>
                        <p class="mb-0 text-white-50 small">Your order has been sent directly to the canteen kitchen.</p>
                    </div>

                    <div class="card-body p-4 p-md-5">
                        <div class="row g-3 mb-4 text-center">
                            <div class="col-6">
                                <div class="p-3 bg-light rounded-3 border">
                                    <small class="text-muted text-uppercase fw-semibold">Your Pickup Token</small>
                                    <div class="fs-2 fw-bold text-primary"><asp:Label ID="lblToken" runat="server"></asp:Label></div>
                                    <small class="text-success fw-bold">Show at Counter</small>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="p-3 bg-light rounded-3 border">
                                    <small class="text-muted text-uppercase fw-semibold">Order Number</small>
                                    <div class="fs-3 fw-bold text-dark"><asp:Label ID="lblOrderNo" runat="server"></asp:Label></div>
                                    <small class="text-muted">Status: <asp:Label ID="lblStatus" runat="server"></asp:Label></small>
                                </div>
                            </div>
                        </div>

                        <div class="alert alert-warning border-0 d-flex align-items-center gap-3 p-3 mb-4 rounded-3">
                            <i class="bi bi-clock-history fs-3 text-warning"></i>
                            <div>
                                <div class="fw-bold text-dark">Scheduled Pickup Slot:</div>
                                <div class="text-dark small"><asp:Label ID="lblPickupDate" runat="server"></asp:Label> during <strong class="text-primary"><asp:Label ID="lblPickupSlot" runat="server"></asp:Label></strong></div>
                            </div>
                        </div>

                        <h6 class="fw-bold mb-2 pb-1 border-bottom">Items Summary</h6>
                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table table-sm align-middle mb-3" GridLines="None">
                            <Columns>
                                <asp:TemplateField HeaderText="Image">
                                    <ItemTemplate>
                                        <asp:Image ID="Image1" runat="server" Height="100" Width="100" ImageUrl='<%# Eval("Food_Img") %>' CssClass="rounded border object-fit-cover" />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="Food_Name" HeaderText="Dish" />
                                <asp:BoundField DataField="Qty" HeaderText="Qty" />
                                <asp:TemplateField HeaderText="Total">
                                    <ItemTemplate><strong>₹<%# Eval("Line_Total") %></strong></ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>

                        <div class="border-top pt-3 mb-4">
                            <div class="d-flex justify-content-between mb-1 small text-muted">
                                <span>Subtotal:</span><span>₹<asp:Label ID="lblSubtotal" runat="server"></asp:Label></span>
                            </div>
                            <div class="d-flex justify-content-between mb-1 small text-muted">
                                <span>Canteen GST (5%):</span><span>₹<asp:Label ID="lblTax" runat="server"></asp:Label></span>
                            </div>
                            <div class="d-flex justify-content-between pt-2 border-top fw-bold fs-5 text-dark">
                                <span>Total Payable:</span><span class="text-primary">₹<asp:Label ID="lblTotal" runat="server"></asp:Label></span>
                            </div>
                            <div class="small text-muted mt-1">Payment Mode: <strong><asp:Label ID="lblPayment" runat="server"></asp:Label></strong></div>
                        </div>

                        <div class="p-3 bg-light rounded-3 small text-muted mb-4 border">
                            <strong>Customer:</strong> <asp:Label ID="lblCustName" runat="server"></asp:Label> &bull;
                            <strong>Email:</strong> <asp:Label ID="lblCustEmail" runat="server"></asp:Label> &bull;
                            <strong>Phone:</strong> <asp:Label ID="lblCustPhone" runat="server"></asp:Label>
                        </div>

                        <div class="d-flex justify-content-between gap-2 no-print">
                            <a href="my-orders.aspx" class="btn btn-qb-primary">Track My Orders</a>
                            <button type="button" class="btn btn-outline-dark" onclick="window.print()">
                                <i class="bi bi-printer me-1"></i>Print Receipt
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

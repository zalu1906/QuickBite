<%@ Page Title="QuickBite – Smart Canteen" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="QuickBite.index" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <!-- Hero Section -->
    <section class="hero-section">
        <div class="container">
            <div class="row align-items-center g-5">
                <div class="col-lg-6">
                    <div class="hero-tag">
                        <span class="veg-badge"></span>Pure Vegetarian Canteen Pre-Ordering
                    </div>
                    <h1 class="hero-title">Skip the Lunch Rush.
                        <br />
                        <span>Pre-Order &amp; Pick Up</span> in Minutes!
                    </h1>
                    <p class="hero-lead">
                        QuickBite lets college students and staff order freshly cooked vegetarian meals, pick their exact lunch break time slot, and collect without waiting in queue.
                    </p>

                    <div class="d-flex flex-wrap gap-3 mb-4">
                        <a href="user/menu.aspx" class="btn btn-qb-primary btn-lg">
                            <i class="bi bi-fire"></i>Order Food Now
                        </a>
                        <a href="login.aspx" class="btn btn-qb-outline btn-lg">
                            <i class="bi bi-box-arrow-in-right"></i>Login to Account
                        </a>
                    </div>

                    <div class="d-flex align-items-center gap-4 pt-3 border-top">
                        <div>
                            <h4 class="mb-0 fw-bold text-dark">0 Mins</h4>
                            <small class="text-muted">Queue Waiting</small>
                        </div>
                        <div class="vr"></div>
                        <div>
                            <h4 class="mb-0 fw-bold text-success">100%</h4>
                            <small class="text-muted">Pure Veg Dishes</small>
                        </div>
                        <div class="vr"></div>
                        <div>
                            <h4 class="mb-0 fw-bold text-dark">15+</h4>
                            <small class="text-muted">Fresh Daily Specials</small>
                        </div>
                    </div>
                </div>

                <div class="col-lg-6">
                    <div class="hero-img-box">
                        <img src="image/burger.jpg" alt="Delicious Veg Burger" class="img-fluid" />

                        <div class="hero-floating-badge">
                            <div class="stat-icon success">
                                <i class="bi bi-clock-history"></i>
                            </div>
                            <div>
                                <h6 class="mb-0 fw-bold">Live Canteen Queue</h6>
                                <small class="text-success fw-bold"><i class="bi bi-dot"></i>Pre-Orders Open Now</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Categories Highlights from Database -->
    <section class="py-5 bg-white">
        <div class="container py-4">
            <div class="d-flex justify-content-between align-items-end mb-4 flex-wrap gap-2">
                <div>
                    <span class="text-primary fw-bold text-uppercase small">Handcrafted Flavors</span>
                    <h2 class="fw-bold mb-0">Browse by Categories</h2>
                </div>
                <a href="user/menu.aspx" class="text-primary fw-bold text-decoration-none">Explore All Items <i class="bi bi-arrow-right"></i></a>
            </div>

            <div class="table-responsive">
                <asp:DataList ID="DataList1" runat="server" RepeatColumns="6" RepeatDirection="Horizontal" CssClass="w-100" CellPadding="8">
                    <ItemTemplate>
                        <a href='<%# "user/menu.aspx?cat=" + Eval("Cat_Id") %>' class="card text-center p-3 h-100 border text-decoration-none hover-shadow">
                            <div class="mx-auto mb-2">
                                <asp:Image ID="imgCat" runat="server" Height="100" Width="100" ImageUrl='<%# Eval("Cat_Img") %>' CssClass="rounded-3 object-fit-cover" />
                            </div>
                            <h6 class="fw-bold text-dark mb-1 small"><%# Eval("Cat_Name") %></h6>
                            <small class="text-muted"><%# Eval("Dish_Count") %> Dishes</small>
                        </a>
                    </ItemTemplate>
                </asp:DataList>
            </div>
        </div>
    </section>

    <!-- Popular Vegetarian Dishes from Database -->
    <section class="py-5" style="background-color: var(--qb-gray-50);">
        <div class="container py-4">
            <div class="text-center mb-5">
                <div class="veg-pill mb-2">
                    <span class="veg-badge"></span>100% Green Dot Certified
                </div>
                <h2 class="fw-bold">Today's Most Ordered Delicacies</h2>
                <p class="text-muted mx-auto" style="max-width: 580px;">Freshly cooked upon pickup slot. Prepared in a dedicated pure vegetarian kitchen with high hygiene standards.</p>
            </div>

            <div class="table-responsive">
                <asp:DataList ID="DataList2" runat="server" RepeatColumns="3" RepeatDirection="Horizontal" CssClass="w-100" CellPadding="12" OnItemCommand="DataList2_ItemCommand">
                    <ItemTemplate>
                        <div class="card border-0 shadow-sm rounded-4 h-100 p-3 text-center">
                            <div class="mb-2">
                                <asp:Image ID="Image1" runat="server" Height="100" Width="100" ImageUrl='<%# Eval("Food_Img") %>' CssClass="rounded-3 object-fit-cover border" />
                            </div>
                            <div class="mb-1">
                                <span class="badge bg-warning text-dark small"><%# Eval("Food_Badge") %></span>
                                <span class="badge bg-light text-muted border small"><%# Eval("Cat_Name") %></span>
                            </div>
                            <h6 class="fw-bold text-dark mb-1"><%# Eval("Food_Name") %></h6>
                            <div class="text-primary fw-bold fs-5 mb-2">₹<%# Eval("Food_Price") %></div>
                            <div class="d-flex justify-content-center gap-2">
                                <asp:LinkButton ID="LinkButton1" runat="server" CommandName="cmd_vdl" CommandArgument='<%# Eval("Food_Id") %>' CssClass="btn btn-sm btn-outline-secondary">
                                    View Detail
                                </asp:LinkButton>
                                <asp:LinkButton ID="LinkButton2" runat="server" CommandName="cmd_addc" CommandArgument='<%# Eval("Food_Id") %>' CssClass="btn btn-sm btn-qb-primary">
                                    Add to Cart
                                </asp:LinkButton>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:DataList>
            </div>

            <div class="text-center mt-4">
                <a href="user/menu.aspx" class="btn btn-qb-primary px-4 py-2">
                    <i class="bi bi-grid-3x3-gap-fill me-1"></i>View Complete Canteen Menu
                </a>
            </div>
        </div>
    </section>

    <!-- How It Works Section -->
    <section class="py-5 bg-white" id="how-it-works">
        <div class="container py-4">
            <div class="text-center mb-5">
                <span class="text-primary fw-bold text-uppercase small">Simple 4-Step Flow</span>
                <h2 class="fw-bold">How QuickBite Works</h2>
                <p class="text-muted">Order your lunch between lectures and pick it up right on time.</p>
            </div>

            <div class="row g-4">
                <div class="col-md-3">
                    <div class="feature-box">
                        <div class="feature-icon"><i class="bi bi-search"></i></div>
                        <h5 class="fw-bold">1. Select Dishes</h5>
                        <p class="text-muted small">Explore wholesome vegetarian meals, burgers, dosas, thalis, and coolers.</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="feature-box">
                        <div class="feature-icon"><i class="bi bi-calendar-check"></i></div>
                        <h5 class="fw-bold">2. Choose Time Slot</h5>
                        <p class="text-muted small">Select your preferred 15-minute pickup window during recess or lunch break.</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="feature-box">
                        <div class="feature-icon"><i class="bi bi-qr-code-scan"></i></div>
                        <h5 class="fw-bold">3. Get Order Token</h5>
                        <p class="text-muted small">Receive an instant digital order token (e.g. TK-01) and track real-time kitchen progress.</p>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="feature-box">
                        <div class="feature-icon"><i class="bi bi-bag-check-fill"></i></div>
                        <h5 class="fw-bold">4. Quick Pickup</h5>
                        <p class="text-muted small">Show your token at the express pickup counter, pay via Cash/UPI, and enjoy!</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- System Panels Showcase -->
    <section class="py-5" id="panel-showcase" style="background-color: var(--qb-cream-alt);">
        <div class="container py-4">
            <div class="text-center mb-5">
                <span class="badge bg-primary px-3 py-2 text-uppercase mb-2">3 Independent Panels</span>
                <h2 class="fw-bold">Complete Multi-Panel Experience</h2>
                <p class="text-muted">Explore each customized panel designed for students, administrators, and kitchen staff.</p>
            </div>

            <div class="row g-4">
                <div class="col-lg-4">
                    <div class="card h-100 border-0 shadow-sm rounded-4 overflow-hidden">
                        <div class="p-4 bg-primary text-white">
                            <h4 class="fw-bold text-white mb-1"><i class="bi bi-person-circle me-2"></i>User Panel</h4>
                            <p class="mb-0 text-white-50 small">For students, faculty, and campus diners</p>
                        </div>
                        <div class="card-body p-4 d-flex flex-column">
                            <p class="small text-muted">Browse menu, add items to cart, schedule pickup slot, and track live order tokens.</p>
                            <div class="mt-auto">
                                <a href="user/dashboard.aspx" class="btn btn-qb-primary w-100">Open User Dashboard</a>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-4">
                    <div class="card h-100 border-0 shadow-sm rounded-4 overflow-hidden">
                        <div class="p-4 bg-dark text-white">
                            <h4 class="fw-bold text-white mb-1"><i class="bi bi-shield-shaded text-warning me-2"></i>Admin Panel</h4>
                            <p class="mb-0 text-white-50 small">For canteen managers &amp; supervisors</p>
                        </div>
                        <div class="card-body p-4 d-flex flex-column">
                            <p class="small text-muted">Manage categories, food catalog with image upload, orders, users, and sales reports.</p>
                            <div class="mt-auto">
                                <a href="admin/dashboard.aspx" class="btn btn-dark w-100 py-2 fw-semibold">Open Admin Dashboard</a>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-4">
                    <div class="card h-100 border-0 shadow-sm rounded-4 overflow-hidden">
                        <div class="p-4 bg-success text-white">
                            <h4 class="fw-bold text-white mb-1"><i class="bi bi-cup-hot-fill me-2"></i>Staff Panel</h4>
                            <p class="mb-0 text-white-50 small">For kitchen chefs &amp; pickup counter team</p>
                        </div>
                        <div class="card-body p-4 d-flex flex-column">
                            <p class="small text-muted">Accept and prepare orders in kitchen queue, verify pickup tokens, and update dish stock.</p>
                            <div class="mt-auto">
                                <a href="staff/dashboard.aspx" class="btn btn-success w-100 py-2 fw-semibold">Open Staff Panel</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</asp:Content>

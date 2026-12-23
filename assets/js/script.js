/**
 * QuickBite - Smart Canteen Pre-Ordering System
 * Core Frontend JavaScript & LocalStorage Engine
 * Handles Cart, Food Catalog, Orders Workflow, Demo Auth, and Reporting
 */

// ==========================================
// 1. INITIAL SAMPLE DATA & STORAGE SEEDING
// ==========================================

const DEFAULT_FOODS = [
  {
    id: "FOOD-101",
    name: "Crispy Veg Burger",
    category: "Burgers & Sandwiches",
    price: 85,
    rating: 4.8,
    prepTime: "10-12 mins",
    calories: "340 kcal",
    description: "Crispy mixed vegetable patty layered with crisp lettuce, sliced tomatoes, onions, and creamy eggless mayonnaise in a toasted sesame bun.",
    ingredients: ["Veggie Patty", "Sesame Bun", "Lettuce", "Tomatoes", "Eggless Mayo", "Cheese Slice"],
    image: "https://images.unsplash.com/photo-1550547660-d9450f859349?w=600&auto=format&fit=crop&q=80",
    isVeg: true,
    available: true,
    stock: 28,
    badge: "Bestseller"
  },
  {
    id: "FOOD-102",
    name: "Paneer Tikka Grilled Sandwich",
    category: "Burgers & Sandwiches",
    price: 95,
    rating: 4.9,
    prepTime: "8-10 mins",
    calories: "380 kcal",
    description: "Marinated cottage cheese cubes grilled to perfection with bell peppers, green mint chutney, and molten mozzarella between crispy bread slices.",
    ingredients: ["Fresh Paneer", "Brown/White Bread", "Capsicum", "Mint Chutney", "Mozzarella Cheese", "Chaat Masala"],
    image: "https://images.unsplash.com/photo-1528735602780-2552fd46c7af?w=600&auto=format&fit=crop&q=80",
    isVeg: true,
    available: true,
    stock: 20,
    badge: "Chef's Special"
  },
  {
    id: "FOOD-103",
    name: "Classic Margherita Pizza",
    category: "Street Food & Snacks",
    price: 160,
    rating: 4.7,
    prepTime: "15-18 mins",
    calories: "450 kcal",
    description: "Stone-baked hand-stretched crust topped with rich Italian tomato sauce, generous fresh mozzarella cheese, and fragrant basil leaves.",
    ingredients: ["Handmade Dough", "San Marzano Sauce", "Fresh Mozzarella", "Fresh Basil", "Extra Virgin Olive Oil"],
    image: "https://images.unsplash.com/photo-1604382355076-af4b0eb60143?w=600&auto=format&fit=crop&q=80",
    isVeg: true,
    available: true,
    stock: 15,
    badge: "Popular"
  },
  {
    id: "FOOD-104",
    name: "Mysore Masala Dosa",
    category: "South Indian",
    price: 90,
    rating: 4.9,
    prepTime: "10-12 mins",
    calories: "310 kcal",
    description: "Crispy golden fermented crepe smeared with spicy red garlic chutney, stuffed with tempered potato masala, served with coconut chutney & piping hot sambhar.",
    ingredients: ["Rice-Lentil Batter", "Potato Masala", "Red Garlic Chutney", "Pure Ghee", "Coconut Chutney", "Sambhar"],
    image: "https://images.unsplash.com/photo-1668236543090-82eba5ee5976?w=600&auto=format&fit=crop&q=80",
    isVeg: true,
    available: true,
    stock: 35,
    badge: "Bestseller"
  },
  {
    id: "FOOD-105",
    name: "Steamed Idli Sambhar (2 Pcs)",
    category: "South Indian",
    price: 60,
    rating: 4.6,
    prepTime: "5-8 mins",
    calories: "180 kcal",
    description: "Ultra-soft and fluffy steamed rice-lentil cakes served with aromatic vegetable sambhar and fresh grated coconut-coriander chutney.",
    ingredients: ["Steamed Rice Batter", "Arhar Dal Sambhar", "Drumsticks", "Coconut Chutney", "Curry Leaves"],
    image: "https://images.unsplash.com/photo-1589301760014-d929f3979dbc?w=600&auto=format&fit=crop&q=80",
    isVeg: true,
    available: true,
    stock: 40,
    badge: "Healthy Choice"
  },
  {
    id: "FOOD-106",
    name: "Deluxe Gujarati Thali",
    category: "North Indian & Thali",
    price: 150,
    rating: 4.9,
    prepTime: "12-15 mins",
    calories: "620 kcal",
    description: "Complete wholesome platter with 4 soft Phulkas, Gujarati Dal, Paneer Sabzi, Dry Aloo Sabzi, Steamed Basmati Rice, Papad, Pickle & Sweet Gulab Jamun.",
    ingredients: ["Phulka Rotis", "Gujarati Sweet Dal", "Paneer Gravy", "Aloo Bhaji", "Basmati Rice", "Gulab Jamun"],
    image: "https://images.unsplash.com/photo-1610057099443-fde8c4d50f91?w=600&auto=format&fit=crop&q=80",
    isVeg: true,
    available: true,
    stock: 22,
    badge: "Full Meal"
  },
  {
    id: "FOOD-107",
    name: "Royal Veg Dum Biryani",
    category: "North Indian & Thali",
    price: 140,
    rating: 4.8,
    prepTime: "12-15 mins",
    calories: "480 kcal",
    description: "Fragrant long-grain aged basmati rice cooked on slow dum with royal spices, tender cottage cheese, fresh garden vegetables, saffron and fried onions. Served with raita.",
    ingredients: ["Aged Basmati Rice", "Paneer Cubes", "Carrots & Beans", "Saffron Milk", "Mint & Coriander", "Boondi Raita"],
    image: "https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=600&auto=format&fit=crop&q=80",
    isVeg: true,
    available: true,
    stock: 18,
    badge: "Popular"
  },
  {
    id: "FOOD-108",
    name: "Mumbai Pav Bhaji",
    category: "Street Food & Snacks",
    price: 100,
    rating: 4.9,
    prepTime: "10-12 mins",
    calories: "410 kcal",
    description: "Spiced mashed vegetable curry blended with authentic special spices and melted butter, served with two buttery golden toasted ladi pavs, lemon and chopped onions.",
    ingredients: ["Mashed Potatoes & Peas", "Tomatoes", "Amul Butter", "Pav Bhaji Masala", "Ladi Pav", "Chopped Onions"],
    image: "https://images.unsplash.com/photo-1606491956689-2ea866880c84?w=600&auto=format&fit=crop&q=80",
    isVeg: true,
    available: true,
    stock: 30,
    badge: "Bestseller"
  },
  {
    id: "FOOD-109",
    name: "Crispy Punjabi Samosa (2 Pcs)",
    category: "Street Food & Snacks",
    price: 40,
    rating: 4.8,
    prepTime: "5 mins",
    calories: "260 kcal",
    description: "Flaky pastry envelopes stuffed with savory spiced potatoes, green peas, cashews and whole spices. Served with sweet tamarind and spicy mint chutneys.",
    ingredients: ["Refined Flour Crust", "Spiced Potatoes", "Green Peas", "Cashews", "Tamarind Chutney", "Mint Chutney"],
    image: "https://images.unsplash.com/photo-1601050690597-df0568f70950?w=600&auto=format&fit=crop&q=80",
    isVeg: true,
    available: true,
    stock: 50,
    badge: "Quick Snack"
  },
  {
    id: "FOOD-110",
    name: "Nylon Khaman Dhokla (4 Pcs)",
    category: "Street Food & Snacks",
    price: 50,
    rating: 4.7,
    prepTime: "5 mins",
    calories: "170 kcal",
    description: "Juicy, soft, spongy steamed gram flour snacks tempered with mustard seeds, sesame, curry leaves and green chillies. Served with sweet-tangy chutney.",
    ingredients: ["Besan (Gram Flour)", "Mustard Seeds", "Curry Leaves", "Sesame Seeds", "Green Chillies", "Fresh Coriander"],
    image: "https://images.unsplash.com/photo-1626777552726-4a6b54c97e46?w=600&auto=format&fit=crop&q=80",
    isVeg: true,
    available: true,
    stock: 25,
    badge: "Low Calorie"
  },
  {
    id: "FOOD-111",
    name: "Peri Peri French Fries",
    category: "Street Food & Snacks",
    price: 75,
    rating: 4.6,
    prepTime: "8-10 mins",
    calories: "290 kcal",
    description: "Crisp golden potato fries dusted with tangy and spicy African peri-peri seasoning. Served with creamy garlic dip.",
    ingredients: ["Golden Potatoes", "Peri Peri Seasoning", "Vegetable Oil", "Creamy Dip"],
    image: "https://images.unsplash.com/photo-1576107232684-1279f3908594?w=600&auto=format&fit=crop&q=80",
    isVeg: true,
    available: true,
    stock: 30,
    badge: "Crowd Favorite"
  },
  {
    id: "FOOD-112",
    name: "Thick Classic Cold Coffee",
    category: "Beverages & Desserts",
    price: 65,
    rating: 4.9,
    prepTime: "5 mins",
    calories: "210 kcal",
    description: "Rich blended chilled milk, strong aromatic espresso, vanilla ice cream scoop, and swirls of decadent dark chocolate syrup.",
    ingredients: ["Full Cream Chilled Milk", "Espresso Decoction", "Vanilla Ice Cream", "Dark Chocolate Sauce", "Sugar"],
    image: "https://images.unsplash.com/photo-1517701604599-bb29b565090c?w=600&auto=format&fit=crop&q=80",
    isVeg: true,
    available: true,
    stock: 45,
    badge: "Refreshing"
  },
  {
    id: "FOOD-113",
    name: "Fresh Mint Lime Soda",
    category: "Beverages & Desserts",
    price: 45,
    rating: 4.7,
    prepTime: "3-5 mins",
    calories: "90 kcal",
    description: "Zesty fresh lime juice, crushed garden mint, black salt, and sparkling soda. Available sweet, salted, or mixed.",
    ingredients: ["Fresh Lime Juice", "Crushed Mint Leaves", "Black Salt", "Sparkling Soda", "Cumin Powder"],
    image: "https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=600&auto=format&fit=crop&q=80",
    isVeg: true,
    available: true,
    stock: 50,
    badge: "Cooler"
  },
  {
    id: "FOOD-114",
    name: "Sizzling Chocolate Brownie",
    category: "Beverages & Desserts",
    price: 90,
    rating: 4.9,
    prepTime: "6-8 mins",
    calories: "390 kcal",
    description: "Warm, fudgy eggless chocolate walnut brownie served on a sizzler plate topped with creamy vanilla gelato and melted chocolate ganache.",
    ingredients: ["Eggless Cocoa Brownie", "Walnuts", "Vanilla Ice Cream", "Molten Chocolate Ganache"],
    image: "https://images.unsplash.com/photo-1606313564200-e75d5e30476c?w=600&auto=format&fit=crop&q=80",
    isVeg: true,
    available: true,
    stock: 16,
    badge: "Sweet Indulgence"
  },
  {
    id: "FOOD-115",
    name: "Schezwan Veg Hakka Noodles",
    category: "Chinese",
    price: 110,
    rating: 4.7,
    prepTime: "12 mins",
    calories: "360 kcal",
    description: "Wok-tossed noodles with shredded cabbage, bell peppers, carrots, spring onions, and fiery house-made schezwan sauce.",
    ingredients: ["Wheat Noodles", "Bell Peppers", "Cabbage", "Schezwan Sauce", "Spring Onions", "Garlic"],
    image: "https://images.unsplash.com/photo-1585032226651-759b368d7246?w=600&auto=format&fit=crop&q=80",
    isVeg: true,
    available: true,
    stock: 20,
    badge: "Spicy"
  },
  {
    id: "FOOD-116",
    name: "Paneer Tikka Roll / Wrap",
    category: "Burgers & Sandwiches",
    price: 90,
    rating: 4.8,
    prepTime: "10 mins",
    calories: "340 kcal",
    description: "Whole wheat paratha roll packed with smoky tandoori paneer, crunchy onions, capsicum, and tangy mint mayo dressing.",
    ingredients: ["Whole Wheat Paratha", "Tandoori Paneer", "Sliced Onions", "Capsicum", "Mint Mayo"],
    image: "https://images.unsplash.com/photo-1626700051175-6818013e1d4f?w=600&auto=format&fit=crop&q=80",
    isVeg: true,
    available: false, // For testing sold out state
    stock: 0,
    badge: "Sold Out Demo"
  }
];

const DEFAULT_CATEGORIES = [
  { name: "Burgers & Sandwiches", icon: "bi-layers-fill", desc: "Freshly grilled burgers, toasties, and wraps" },
  { name: "South Indian", icon: "bi-circle-square", desc: "Authentic dosas, soft idlis, and crisp vadas" },
  { name: "North Indian & Thali", icon: "bi-egg-fried", desc: "Rich curries, wholesome thalis, and aromatic biryanis" },
  { name: "Street Food & Snacks", icon: "bi-fire", desc: "Hot samosas, pav bhaji, pizzas, and chaat items" },
  { name: "Beverages & Desserts", icon: "bi-cup-straw", desc: "Thick shakes, cold coffees, coolers, and brownies" },
  { name: "Chinese", icon: "bi-yin-yang", desc: "Wok-tossed hakka noodles and fried rice" }
];

const DEFAULT_ORDERS = [
  {
    orderId: "QB-1004",
    token: "TK-14",
    customerName: "Aarav Patel",
    customerEmail: "aarav.patel@college.edu",
    customerPhone: "+91 98765 12340",
    items: [
      { id: "FOOD-101", name: "Crispy Veg Burger", price: 85, quantity: 2, image: "https://images.unsplash.com/photo-1550547660-d9450f859349?w=600&auto=format&fit=crop&q=80" },
      { id: "FOOD-112", name: "Thick Classic Cold Coffee", price: 65, quantity: 1, image: "https://images.unsplash.com/photo-1517701604599-bb29b565090c?w=600&auto=format&fit=crop&q=80" }
    ],
    subtotal: 235,
    tax: 11.75,
    total: 246.75,
    pickupDate: "Today",
    pickupSlot: "1:00 PM - 1:15 PM",
    specialNotes: "Make burger extra crispy please.",
    status: "Pending",
    createdAt: new Date(Date.now() - 5 * 60000).toISOString(),
    paymentMethod: "Pay at Canteen Counter"
  },
  {
    orderId: "QB-1003",
    token: "TK-12",
    customerName: "Sneha Kulkarni",
    customerEmail: "sneha.k@college.edu",
    customerPhone: "+91 98765 23451",
    items: [
      { id: "FOOD-104", name: "Mysore Masala Dosa", price: 90, quantity: 1, image: "https://images.unsplash.com/photo-1668236543090-82eba5ee5976?w=600&auto=format&fit=crop&q=80" },
      { id: "FOOD-113", name: "Fresh Mint Lime Soda", price: 45, quantity: 1, image: "https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=600&auto=format&fit=crop&q=80" }
    ],
    subtotal: 135,
    tax: 6.75,
    total: 141.75,
    pickupDate: "Today",
    pickupSlot: "1:15 PM - 1:30 PM",
    specialNotes: "Medium sweet for lime soda.",
    status: "Accepted",
    createdAt: new Date(Date.now() - 15 * 60000).toISOString(),
    paymentMethod: "Pay at Canteen Counter"
  },
  {
    orderId: "QB-1002",
    token: "TK-10",
    customerName: "Rahul Sharma",
    customerEmail: "rahul.sharma@college.edu",
    customerPhone: "+91 98765 43210",
    items: [
      { id: "FOOD-102", name: "Paneer Tikka Grilled Sandwich", price: 95, quantity: 1, image: "https://images.unsplash.com/photo-1528735602780-2552fd46c7af?w=600&auto=format&fit=crop&q=80" },
      { id: "FOOD-111", name: "Peri Peri French Fries", price: 75, quantity: 1, image: "https://images.unsplash.com/photo-1576107232684-1279f3908594?w=600&auto=format&fit=crop&q=80" },
      { id: "FOOD-112", name: "Thick Classic Cold Coffee", price: 65, quantity: 1, image: "https://images.unsplash.com/photo-1517701604599-bb29b565090c?w=600&auto=format&fit=crop&q=80" }
    ],
    subtotal: 235,
    tax: 11.75,
    total: 246.75,
    pickupDate: "Today",
    pickupSlot: "12:45 PM - 1:00 PM",
    specialNotes: "Keep fries crispy.",
    status: "Preparing",
    createdAt: new Date(Date.now() - 25 * 60000).toISOString(),
    paymentMethod: "Pay at Canteen Counter"
  },
  {
    orderId: "QB-1001",
    token: "TK-08",
    customerName: "Ananya Verma",
    customerEmail: "ananya.v@college.edu",
    customerPhone: "+91 98765 67890",
    items: [
      { id: "FOOD-106", name: "Deluxe Gujarati Thali", price: 150, quantity: 1, image: "https://images.unsplash.com/photo-1610057099443-fde8c4d50f91?w=600&auto=format&fit=crop&q=80" },
      { id: "FOOD-114", name: "Sizzling Chocolate Brownie", price: 90, quantity: 1, image: "https://images.unsplash.com/photo-1606313564200-e75d5e30476c?w=600&auto=format&fit=crop&q=80" }
    ],
    subtotal: 240,
    tax: 12.00,
    total: 252.00,
    pickupDate: "Today",
    pickupSlot: "12:30 PM - 12:45 PM",
    specialNotes: "Extra sweet dal if possible.",
    status: "Ready for Pickup",
    createdAt: new Date(Date.now() - 40 * 60000).toISOString(),
    paymentMethod: "Pay at Canteen Counter"
  },
  {
    orderId: "QB-998",
    token: "TK-05",
    customerName: "Rohan Gupta",
    customerEmail: "rohan.g@college.edu",
    customerPhone: "+91 98765 89012",
    items: [
      { id: "FOOD-108", name: "Mumbai Pav Bhaji", price: 100, quantity: 2, image: "https://images.unsplash.com/photo-1606491956689-2ea866880c84?w=600&auto=format&fit=crop&q=80" }
    ],
    subtotal: 200,
    tax: 10.00,
    total: 210.00,
    pickupDate: "Today",
    pickupSlot: "11:45 AM - 12:00 PM",
    specialNotes: "Extra butter on pav.",
    status: "Completed",
    createdAt: new Date(Date.now() - 80 * 60000).toISOString(),
    paymentMethod: "Pay at Canteen Counter"
  },
  {
    orderId: "QB-995",
    token: "TK-02",
    customerName: "Pooja Mehta",
    customerEmail: "pooja.m@college.edu",
    customerPhone: "+91 98765 90123",
    items: [
      { id: "FOOD-109", name: "Crispy Punjabi Samosa (2 Pcs)", price: 40, quantity: 2, image: "https://images.unsplash.com/photo-1601050690597-df0568f70950?w=600&auto=format&fit=crop&q=80" }
    ],
    subtotal: 80,
    tax: 4.00,
    total: 84.00,
    pickupDate: "Today",
    pickupSlot: "11:00 AM - 11:15 AM",
    specialNotes: "Cancelled due to class reschedule.",
    status: "Cancelled",
    createdAt: new Date(Date.now() - 120 * 60000).toISOString(),
    paymentMethod: "Pay at Canteen Counter"
  }
];

const DEFAULT_USERS = [
  { id: "USR-01", name: "Rahul Sharma", email: "rahul.sharma@college.edu", phone: "+91 98765 43210", college: "Apex Institute of Tech", studentId: "CS2023-042", role: "user", ordersCount: 8, status: "Active", joined: "15 Aug 2026" },
  { id: "USR-02", name: "Ananya Verma", email: "ananya.v@college.edu", phone: "+91 98765 67890", college: "Apex Institute of Tech", studentId: "EC2023-018", role: "user", ordersCount: 14, status: "Active", joined: "18 Aug 2026" },
  { id: "USR-03", name: "Sneha Kulkarni", email: "sneha.k@college.edu", phone: "+91 98765 23451", college: "Apex Institute of Tech", studentId: "ME2022-091", role: "user", ordersCount: 5, status: "Active", joined: "01 Sep 2026" },
  { id: "USR-04", name: "Aarav Patel", email: "aarav.patel@college.edu", phone: "+91 98765 12340", college: "Apex Institute of Tech", studentId: "IT2024-007", role: "user", ordersCount: 11, status: "Active", joined: "05 Sep 2026" },
  { id: "USR-05", name: "Rohan Gupta", email: "rohan.g@college.edu", phone: "+91 98765 89012", college: "Apex Institute of Tech", studentId: "CS2023-112", role: "user", ordersCount: 3, status: "Active", joined: "10 Sep 2026" },
  { id: "USR-06", name: "Pooja Mehta", email: "pooja.m@college.edu", phone: "+91 98765 90123", college: "Apex Institute of Tech", studentId: "CV2022-034", role: "user", ordersCount: 2, status: "Inactive", joined: "12 Sep 2026" }
];

// Initialize Storage if empty
function initializeStorage() {
  const storedFoods = localStorage.getItem("qb_foods");
  if (!storedFoods || storedFoods === "[]" || storedFoods === "null") {
    localStorage.setItem("qb_foods", JSON.stringify(DEFAULT_FOODS));
  }
  const storedCats = localStorage.getItem("qb_categories");
  if (!storedCats || storedCats === "[]" || storedCats === "null") {
    localStorage.setItem("qb_categories", JSON.stringify(DEFAULT_CATEGORIES));
  }
  const storedOrders = localStorage.getItem("qb_orders");
  if (!storedOrders || storedOrders === "[]" || storedOrders === "null") {
    localStorage.setItem("qb_orders", JSON.stringify(DEFAULT_ORDERS));
  }
  const storedUsers = localStorage.getItem("qb_users");
  if (!storedUsers || storedUsers === "[]" || storedUsers === "null") {
    localStorage.setItem("qb_users", JSON.stringify(DEFAULT_USERS));
  }
  if (!localStorage.getItem("qb_cart")) {
    localStorage.setItem("qb_cart", JSON.stringify([]));
  }
  if (!localStorage.getItem("qb_session")) {
    localStorage.setItem("qb_session", JSON.stringify({
      role: "admin",
      name: "Admin Vikram Joshi",
      email: "admin.canteen@quickbite.com",
      phone: "+91 98765 99999",
      designation: "General Canteen Manager"
    }));
  }
}

initializeStorage();

// Storage Getters and Setters
function getFoods() {
  return JSON.parse(localStorage.getItem("qb_foods") || "[]");
}

function saveFoods(foods) {
  localStorage.setItem("qb_foods", JSON.stringify(foods));
}

function getCategories() {
  return JSON.parse(localStorage.getItem("qb_categories") || "[]");
}

function saveCategories(categories) {
  localStorage.setItem("qb_categories", JSON.stringify(categories));
}

function getOrders() {
  return JSON.parse(localStorage.getItem("qb_orders") || "[]");
}

function saveOrders(orders) {
  localStorage.setItem("qb_orders", JSON.stringify(orders));
}

function getUsers() {
  return JSON.parse(localStorage.getItem("qb_users") || "[]");
}

function saveUsers(users) {
  localStorage.setItem("qb_users", JSON.stringify(users));
}

function getSession() {
  return JSON.parse(localStorage.getItem("qb_session") || "{}");
}

function setSession(session) {
  localStorage.setItem("qb_session", JSON.stringify(session));
}

// Reset Demo Data
function resetDemoData() {
  localStorage.setItem("qb_foods", JSON.stringify(DEFAULT_FOODS));
  localStorage.setItem("qb_categories", JSON.stringify(DEFAULT_CATEGORIES));
  localStorage.setItem("qb_orders", JSON.stringify(DEFAULT_ORDERS));
  localStorage.setItem("qb_users", JSON.stringify(DEFAULT_USERS));
  localStorage.setItem("qb_cart", JSON.stringify([]));
  showToast("Demo data successfully reset to original state!", "success");
  setTimeout(() => location.reload(), 800);
}

// ==========================================
// 2. CART LOGIC & UTILITIES
// ==========================================

function getCart() {
  return JSON.parse(localStorage.getItem("qb_cart") || "[]");
}

function saveCart(cart) {
  localStorage.setItem("qb_cart", JSON.stringify(cart));
  updateCartBadge();
}

function addToCart(foodId, quantity = 1, showFeedback = true) {
  const foods = getFoods();
  const food = foods.find(f => f.id === foodId);
  if (!food) {
    showToast("Food item not found!", "danger");
    return;
  }
  if (!food.available || food.stock <= 0) {
    showToast(`Sorry, ${food.name} is currently Sold Out!`, "warning");
    return;
  }

  const cart = getCart();
  const existingIndex = cart.findIndex(item => item.foodId === foodId);

  if (existingIndex > -1) {
    cart[existingIndex].quantity += quantity;
  } else {
    cart.push({
      foodId: food.id,
      name: food.name,
      price: food.price,
      image: food.image,
      category: food.category,
      quantity: quantity
    });
  }

  saveCart(cart);

  if (showFeedback) {
    showToast(`Added ${food.name} to cart!`, "success");
  }
}

function updateCartQuantity(foodId, newQty) {
  let cart = getCart();
  if (newQty <= 0) {
    cart = cart.filter(item => item.foodId !== foodId);
  } else {
    const item = cart.find(i => i.foodId === foodId);
    if (item) {
      item.quantity = newQty;
    }
  }
  saveCart(cart);
}

function removeFromCart(foodId) {
  let cart = getCart();
  cart = cart.filter(item => item.foodId !== foodId);
  saveCart(cart);
  showToast("Item removed from cart", "info");
}

function clearCart() {
  saveCart([]);
}

function getCartTotal() {
  const cart = getCart();
  return cart.reduce((sum, item) => sum + (item.price * item.quantity), 0);
}

function getCartCount() {
  const cart = getCart();
  return cart.reduce((count, item) => count + item.quantity, 0);
}

function updateCartBadge() {
  const count = getCartCount();
  const badges = document.querySelectorAll(".cart-badge-count");
  badges.forEach(badge => {
    badge.textContent = count;
    badge.style.display = count > 0 ? "inline-block" : "none";
  });
}

// ==========================================
// 3. TOAST NOTIFICATIONS
// ==========================================

function showToast(message, type = "info") {
  let container = document.getElementById("qb-toast-container");
  if (!container) {
    container = document.createElement("div");
    container.id = "qb-toast-container";
    container.className = "toast-container";
    document.body.appendChild(container);
  }

  const toast = document.createElement("div");
  toast.className = `qb-toast ${type}`;
  
  let iconClass = "bi-info-circle-fill text-info";
  if (type === "success") iconClass = "bi-check-circle-fill text-success";
  if (type === "warning") iconClass = "bi-exclamation-triangle-fill text-warning";
  if (type === "danger") iconClass = "bi-x-circle-fill text-danger";

  toast.innerHTML = `
    <i class="bi ${iconClass} fs-5"></i>
    <div class="flex-grow-1">
      <div class="fw-semibold text-white small">${message}</div>
    </div>
    <button type="button" class="btn-close btn-close-white btn-sm ms-2" onclick="this.parentElement.remove()"></button>
  `;

  container.appendChild(toast);

  setTimeout(() => {
    if (toast.parentElement) {
      toast.style.transition = "opacity 0.4s ease, transform 0.4s ease";
      toast.style.opacity = "0";
      toast.style.transform = "translateY(20px)";
      setTimeout(() => toast.remove(), 400);
    }
  }, 3500);
}

// ==========================================
// 4. ORDER CREATION & LIFECYCLE
// ==========================================

function createOrder({ customerName, customerEmail, customerPhone, pickupDate, pickupSlot, specialNotes, paymentMethod }) {
  const cart = getCart();
  if (cart.length === 0) {
    showToast("Your cart is empty!", "warning");
    return null;
  }

  const subtotal = getCartTotal();
  const tax = Math.round(subtotal * 0.05 * 100) / 100; // 5% GST
  const total = subtotal + tax;

  const orders = getOrders();
  const nextNumber = 1005 + orders.length;
  const orderId = `QB-${nextNumber}`;
  const tokenNumber = `TK-${(nextNumber % 100).toString().padStart(2, "0")}`;

  const newOrder = {
    orderId,
    token: tokenNumber,
    customerName: customerName || "Student Customer",
    customerEmail: customerEmail || "student@college.edu",
    customerPhone: customerPhone || "+91 98765 00000",
    items: cart.map(item => ({
      id: item.foodId,
      name: item.name,
      price: item.price,
      quantity: item.quantity,
      image: item.image
    })),
    subtotal,
    tax,
    total,
    pickupDate: pickupDate || "Today",
    pickupSlot: pickupSlot || "1:00 PM - 1:15 PM",
    specialNotes: specialNotes || "None",
    status: "Pending",
    createdAt: new Date().toISOString(),
    paymentMethod: paymentMethod || "Pay at Canteen Counter"
  };

  orders.unshift(newOrder);
  saveOrders(orders);
  clearCart();

  return newOrder;
}

function updateOrderStatus(orderId, newStatus) {
  const orders = getOrders();
  const order = orders.find(o => o.orderId === orderId);
  if (order) {
    order.status = newStatus;
    saveOrders(orders);
    showToast(`Order ${orderId} updated to "${newStatus}"!`, "success");
    return true;
  }
  return false;
}

function getOrderById(orderId) {
  const orders = getOrders();
  return orders.find(o => o.orderId === orderId) || null;
}

// ==========================================
// 5. DEMO AUTHENTICATION & QUICK SWITCH
// ==========================================

function demoLoginAs(role) {
  let session = {
    role: role,
    name: "Rahul Sharma",
    email: "rahul.sharma@college.edu",
    phone: "+91 98765 43210",
    college: "Apex Institute of Tech",
    studentId: "CS2023-042"
  };

  if (role === "admin") {
    session = {
      role: "admin",
      name: "Admin Vikram Joshi",
      email: "admin.canteen@quickbite.com",
      phone: "+91 98765 99999",
      designation: "General Canteen Manager"
    };
  } else if (role === "staff") {
    session = {
      role: "staff",
      name: "Staff Ramesh Kumar",
      email: "kitchen.lead@quickbite.com",
      phone: "+91 98765 88888",
      designation: "Head Kitchen Chef"
    };
  }

  setSession(session);
  showToast(`Logged in as ${session.name} (${role.toUpperCase()})`, "success");

  // Determine relative path based on current location
  const currentPath = window.location.pathname.replace(/\\/g, "/").toLowerCase();
  const isAspx = currentPath.includes(".aspx") || (!currentPath.includes(".html") && !currentPath.endsWith(".html"));
  let redirectUrl = "";

  if (role === "admin") {
    const page = isAspx ? "admin_dashboard.aspx" : "dashboard.html";
    redirectUrl = currentPath.includes("/user/") || currentPath.includes("/staff/") || currentPath.includes("/admin/") ? "../admin/" + page : "admin/" + page;
  } else if (role === "staff") {
    const staffPage = isAspx ? "dashboard.aspx" : "dashboard.html";
    redirectUrl = currentPath.includes("/user/") || currentPath.includes("/staff/") || currentPath.includes("/admin/") ? "../staff/" + staffPage : "staff/" + staffPage;
  } else {
    const page = isAspx ? "dashboard.aspx" : "dashboard.html";
    redirectUrl = currentPath.includes("/user/") || currentPath.includes("/staff/") || currentPath.includes("/admin/") ? "../user/" + page : "user/" + page;
  }

  setTimeout(() => {
    window.location.href = redirectUrl;
  }, 500);
}

function logoutUser() {
  localStorage.removeItem("qb_session");
  showToast("Logged out successfully", "info");
  const currentPath = window.location.pathname.replace(/\\/g, "/").toLowerCase();
  const isAspx = currentPath.includes(".aspx") || (!currentPath.includes(".html") && !currentPath.endsWith(".html"));
  const loginPage = isAspx ? "login.aspx" : "login.html";
  const redirect = currentPath.includes("/user/") || currentPath.includes("/admin/") || currentPath.includes("/staff/") ? "../" + loginPage : loginPage;
  setTimeout(() => {
    window.location.href = redirect;
  }, 600);
}

// ==========================================
// 6. FOOD & CATEGORY CRUD (ADMIN/STAFF)
// ==========================================

function addFood(foodItem) {
  const foods = getFoods();
  const newId = `FOOD-${100 + foods.length + 1}`;
  const newFood = {
    id: newId,
    name: foodItem.name,
    category: foodItem.category,
    price: Number(foodItem.price),
    rating: 4.8,
    prepTime: foodItem.prepTime || "10-15 mins",
    calories: foodItem.calories || "300 kcal",
    description: foodItem.description,
    ingredients: typeof foodItem.ingredients === "string" ? foodItem.ingredients.split(",").map(i => i.trim()) : foodItem.ingredients,
    image: foodItem.image || "https://images.unsplash.com/photo-1550547660-d9450f859349?w=600&auto=format&fit=crop&q=80",
    isVeg: true,
    available: foodItem.available !== false,
    stock: Number(foodItem.stock) || 20,
    badge: foodItem.badge || "New"
  };
  foods.unshift(newFood);
  saveFoods(foods);
  showToast(`Added "${newFood.name}" to menu!`, "success");
  return newFood;
}

function updateFood(id, updatedFields) {
  const foods = getFoods();
  const index = foods.findIndex(f => f.id === id);
  if (index > -1) {
    foods[index] = { ...foods[index], ...updatedFields };
    saveFoods(foods);
    showToast(`Updated "${foods[index].name}"!`, "success");
    return true;
  }
  return false;
}

function deleteFood(id) {
  let foods = getFoods();
  const food = foods.find(f => f.id === id);
  if (food) {
    foods = foods.filter(f => f.id !== id);
    saveFoods(foods);
    showToast(`Deleted "${food.name}" from catalog`, "info");
    return true;
  }
  return false;
}

function toggleFoodAvailability(id) {
  const foods = getFoods();
  const food = foods.find(f => f.id === id);
  if (food) {
    food.available = !food.available;
    saveFoods(foods);
    showToast(`${food.name} is now ${food.available ? 'Available' : 'Sold Out'}`, food.available ? 'success' : 'warning');
    return food.available;
  }
  return false;
}

function updateFoodStock(id, newStock) {
  const foods = getFoods();
  const food = foods.find(f => f.id === id);
  if (food) {
    food.stock = Math.max(0, parseInt(newStock) || 0);
    if (food.stock === 0) food.available = false;
    else if (food.stock > 0 && !food.available) food.available = true;
    saveFoods(foods);
    showToast(`Stock updated for ${food.name}: ${food.stock}`, "info");
    return food.stock;
  }
  return 0;
}

// Category CRUD
function addCategory(cat) {
  const categories = getCategories();
  if (categories.some(c => c.name.toLowerCase() === cat.name.toLowerCase())) {
    showToast("Category already exists!", "warning");
    return false;
  }
  categories.push({
    name: cat.name,
    icon: cat.icon || "bi-tag-fill",
    desc: cat.desc || "Delicious vegetarian selection"
  });
  saveCategories(categories);
  showToast(`Category "${cat.name}" added!`, "success");
  return true;
}

function deleteCategory(catName) {
  let categories = getCategories();
  categories = categories.filter(c => c.name !== catName);
  saveCategories(categories);
  showToast(`Category "${catName}" deleted`, "info");
  return true;
}

// User Status Toggle
function toggleUserStatus(userId) {
  const users = getUsers();
  const user = users.find(u => u.id === userId);
  if (user) {
    user.status = user.status === "Active" ? "Inactive" : "Active";
    saveUsers(users);
    showToast(`User ${user.name} is now ${user.status}`, "info");
    return user.status;
  }
  return null;
}

// ==========================================
// 7. EXPORT CSV & PRINT UTILITY
// ==========================================

function exportOrdersToCSV() {
  const orders = getOrders();
  if (orders.length === 0) {
    showToast("No orders available to export", "warning");
    return;
  }

  let csvContent = "data:text/csv;charset=utf-8,";
  csvContent += "Order ID,Token,Customer,Items Count,Total (INR),Status,Pickup Slot,Date\n";

  orders.forEach(o => {
    const itemsCount = o.items.reduce((sum, i) => sum + i.quantity, 0);
    const date = new Date(o.createdAt).toLocaleDateString();
    csvContent += `"${o.orderId}","${o.token}","${o.customerName}",${itemsCount},${o.total},"${o.status}","${o.pickupSlot}","${date}"\n`;
  });

  const encodedUri = encodeURI(csvContent);
  const link = document.createElement("a");
  link.setAttribute("href", encodedUri);
  link.setAttribute("download", `QuickBite_Sales_Report_${new Date().toISOString().slice(0, 10)}.csv`);
  document.body.appendChild(link);
  link.click();
  document.body.removeChild(link);

  showToast("Sales report downloaded successfully!", "success");
}

function printDocument() {
  window.print();
}

// ==========================================
// 8. GLOBAL INITIALIZATIONS ON PAGE LOAD
// ==========================================

document.addEventListener("DOMContentLoaded", () => {
  updateCartBadge();

  // Setup sidebar toggles for mobile views in admin/staff
  const toggleBtn = document.getElementById("sidebarToggleBtn");
  const sidebar = document.querySelector(".sidebar");
  const backdrop = document.querySelector(".sidebar-backdrop");

  if (toggleBtn && sidebar) {
    toggleBtn.addEventListener("click", () => {
      sidebar.classList.toggle("show");
      if (backdrop) backdrop.classList.toggle("show");
    });
  }

  if (backdrop && sidebar) {
    backdrop.addEventListener("click", () => {
      sidebar.classList.remove("show");
      backdrop.classList.remove("show");
    });
  }

  // Update session username if available
  const session = getSession();
  const userNameElements = document.querySelectorAll(".session-user-name");
  userNameElements.forEach(el => {
    el.textContent = session.name || "Rahul Sharma";
  });
  const userEmailElements = document.querySelectorAll(".session-user-email");
  userEmailElements.forEach(el => {
    el.textContent = session.email || "rahul.sharma@college.edu";
  });
});

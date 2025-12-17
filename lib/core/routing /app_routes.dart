class AppRoutes {
  // --------------------
  // Root / App lifecycle
  // --------------------
  static const splash = '/splash';
  static const register = '/register';
  static const login = '/login';

  // --------------------
  // Main Shell (after login)
  // --------------------
  static const main = '/main';

  // ====================
  // MAIN BOTTOM NAV TABS
  // ====================

  // Restaurants (Tab 0)
  static const restaurants = '/main/restaurants';
  static const restaurantMenu = '/main/restaurants/:restaurantId';

  // Scanner (Tab 1)
  static const scanner = '/main/scanner';
  static const scannerMenu = '/main/scanner/menu/:restaurantId';

  // Profile (Tab 2)
  static const profile = '/main/profile';

  // Settings (Tab 3)
  static const settings = '/main/settings';

  // ====================
  // DRAWER ROUTES (App-wide)
  // ====================

  // Previous Orders
  static const previousOrders = '/drawer/previous-orders';

  // Info Page
  static const info = '/drawer/info';

  // ====================
  // ADMIN PANEL (Drawer → Admin)
  // ====================
  static const admin = '/admin';

  // Admin Bottom Tabs
  static const adminDashboard = '/admin/dashboard';
  static const adminTables = '/admin/tables';
  static const adminOrders = '/admin/orders';
  static const adminAnalytics = '/admin/analytics';
}

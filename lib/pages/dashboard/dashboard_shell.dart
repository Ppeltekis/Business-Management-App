import 'package:flutter/material.dart';

import '../../data/demo_data.dart';
import '../../models/customer_item.dart';
import '../../models/supplier_item.dart';
import '../../pages/customers/customers_page.dart';
import '../../pages/orders/orders_page.dart';
import '../../pages/reports/reports_page.dart';
import '../../pages/settings/settings_page.dart';
import '../../pages/stock/stock_management_page.dart';
import '../../pages/suppliers/suppliers_page.dart';
import '../../widgets/sidebar.dart';
import '../../widgets/top_bar.dart';
import 'dashboard_home_page.dart';

class DashboardShell extends StatefulWidget {
  const DashboardShell({super.key});

  @override
  State<DashboardShell> createState() => _DashboardShellState();
}

class _DashboardShellState extends State<DashboardShell> {
  int selectedIndex = 0;

  late final List<SupplierItem> suppliersState;
  late final List<CustomerItem> customersState;

  @override
  void initState() {
    super.initState();
    suppliersState = List<SupplierItem>.from(suppliers);
    customersState = List<CustomerItem>.from(customers);
  }

  int get lowStockCount =>
      dashboardProducts.where((product) => product.stock <= 8).length;

  String get pageTitle {
    switch (selectedIndex) {
      case 0:
        return 'Dashboard';
      case 1:
        return 'Παραγγελίες';
      case 2:
        return 'Διαχείριση Stock';
      case 3:
        return 'Αναφορές';
      case 4:
        return 'Πελάτες';
      case 5:
        return 'Προμηθευτές';
      case 6:
        return 'Ρυθμίσεις';
      default:
        return 'Dashboard';
    }
  }

  Widget buildPage() {
    switch (selectedIndex) {
      case 0:
        return DashboardHomePage(
          lowStockCount: lowStockCount,
          onGoToStock: () {
            setState(() {
              selectedIndex = 2;
            });
          },
        );
      case 1:
        return OrdersPage(orders: orders);
      case 2:
        return StockManagementPage(products: dashboardProducts);
      case 3:
        return const ReportsPage();
      case 4:
        return CustomersPage(
          customers: customersState,
          onAddCustomer: (customer) {
            setState(() {
              customersState.add(customer);
            });
          },
          onDeleteCustomer: (customer) {
            setState(() {
              customersState.remove(customer);
            });
          },
          onUpdateCustomer: (oldCustomer, updatedCustomer) {
            final index = customersState.indexOf(oldCustomer);
            if (index != -1) {
              setState(() {
                customersState[index] = updatedCustomer;
              });
            }
          },
        );
      case 5:
        return SuppliersPage(
          suppliers: suppliersState,
          onAddSupplier: (supplier) {
            setState(() {
              suppliersState.add(supplier);
            });
          },
          onDeleteSupplier: (supplier) {
            setState(() {
              suppliersState.remove(supplier);
            });
          },
        );
      case 6:
        return const SettingsPage();
      default:
        return DashboardHomePage(
          lowStockCount: lowStockCount,
          onGoToStock: () {
            setState(() {
              selectedIndex = 2;
            });
          },
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Sidebar(
                selectedIndex: selectedIndex,
                onItemTap: (index) {
                  setState(() {
                    selectedIndex = index;
                  });
                },
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  children: [
                    TopBar(title: pageTitle),
                    const SizedBox(height: 18),
                    Expanded(child: buildPage()),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
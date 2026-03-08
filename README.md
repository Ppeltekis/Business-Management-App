Bodydrop – Application Documentation
1. Project Overview

    Bodydrop is a business management dashboard built with Flutter designed for perfume stores.
    The application helps a store owner manage:

    Products

        Stock inventory

        Customer orders

        Customers

        Suppliers

        Business statistics

At the current stage, the application operates using demo data stored locally in the project.
In the future, the application will be connected to a backend database system to support real-time inventory updates and order management.

2. Technology Stack

    The application is built using:

        Flutter

        Dart

        Material UI

    Future backend technologies may include:

        SQLite (local database)

        Supabase

        Firebase

    Custom REST API
3. Project Structure
    lib/
    ├── main.dart
    ├── app.dart
    ├── data/
    │    └── demo_data.dart
    ├── models/
    │    ├── product_item.dart
    │    ├── order_item.dart
    │    ├── customer_item.dart
    │    └── supplier_item.dart
    ├── pages/
    │    ├── dashboard/
    │    ├── orders/
    │    ├── stock/
    │    ├── customers/
    │    ├── suppliers/
    │    ├── reports/
    │    └── settings/
    └── widgets/
4. Application Entry Point
    main.dart

        Location:

        lib/main.dart
        Purpose

        This file is the entry point of the Flutter application.

        It starts the application and loads the main widget.

        Example:

        void main() {
        runApp(const BusinessDashboardApp());
        }

        This function launches the root widget of the application.

5. Application Configuration
    app.dart

        Location:

        lib/app.dart
        Purpose

        This file defines the global application configuration.

        It includes:

        MaterialApp configuration

        Application theme

        Dark mode setup

        Initial screen of the application

        The root screen loaded here is:

        DashboardShell

        which manages navigation between the different pages of the dashboard.

6. Demo Data
    demo_data.dart

        Location:

        lib/data/demo_data.dart
        Purpose

        This file contains temporary demo data used for development.

        Until a backend database is implemented, the application reads all data from this file.

        It includes sample data for:

        Products

        Orders

        Customers

        Suppliers

        Products

        Variable:

        dashboardProducts

        Each product contains:

        product code

        product name

        price

        stock quantity

        supplier

        Example product codes:

        W01 → Women perfume
        U26 → Unisex perfume
        M34 → Men perfume

        The first letter of the code determines the product category.

        Orders

        Variable:

        orders

        Each order contains:

        order ID

        customer information

        order status

        order date

        total price

        list of ordered products

        Each order also includes a list of OrderLineItems.

        Customers

        Variable:

        customers

        Represents all customers stored in the system.

        Each customer contains:

        name

        email

        phone

        number of orders

        Suppliers

        Variable:

        suppliers

        Represents suppliers that provide perfume products.

        Each supplier contains:

        supplier name

        contact person

        phone

        email

        address

        products supplied

7. Models

    The models folder defines the data structures used across the application.

    Models are used to represent business entities such as products, orders, customers, and suppliers.

    product_item.dart

    Represents a product stored in the inventory.

    Fields:

    code
    name
    price
    stock
    supplier
    Category Logic

    The category of the perfume is automatically determined from the product code.

    W → Women perfumes
    U → Unisex perfumes
    M → Men perfumes
    order_item.dart

    Represents a customer order.

    Fields:

    orderId
    customerName
    customerEmail
    customerPhone
    customerAddress
    status
    date
    total
    items

    Each order contains a list of OrderLineItem objects.

    OrderLineItem

    Represents a product inside an order.

    Fields:

    productCode
    productName
    quantity
    unitPrice

    The total price of the line item is calculated as:

    quantity × unitPrice
    customer_item.dart

    Represents a store customer.

    Fields:

    name
    email
    phone
    orders

    The model includes a copyWith() method that allows editing customer data while keeping the object immutable.

    supplier_item.dart

    Represents a product supplier.

    Fields:

    name
    contactPerson
    phone
    email
    address
    products
    notes
    8. Pages

    The pages folder contains all major screens of the application.

    Each page represents a functional area of the system.

    Dashboard Page

    File:

    dashboard_home_page.dart
    Purpose

    This page displays the main business dashboard.

    It includes:

    revenue statistics

    order statistics

    stock health indicators

    charts

    quick navigation actions

    This page gives the business owner an overview of the store’s performance.

    Dashboard Shell

    File:

    dashboard_shell.dart
    Purpose

    This file manages the main layout and navigation of the application.

    The layout consists of:

    Sidebar navigation

    Top navigation bar

    Dynamic content area

    Navigation options include:

    Dashboard
    Orders
    Stock
    Reports
    Customers
    Suppliers
    Settings

    The selected page is displayed in the main content area.

    Orders Page

    File:

    orders_page.dart
    Purpose

    Displays a list of customer orders.

    Information displayed:

    order ID

    customer name

    total order price

    order status

    order date

    Clicking on an order opens:

    OrderDetailsPage
    Order Details Page

    File:

    order_details_page.dart
    Purpose

    Displays the full details of a specific order.

    Information displayed:

    customer information

    ordered products

    quantities

    unit prices

    total order price

    order status

    Features

    Users can:

    edit the order

    change product quantities

    add new products to the order

    remove products

    update the order status

    Stock Management Page

    File:

    stock_management_page.dart
    Purpose

    Displays all products in the store inventory.

    Features:

    product list

    stock quantity display

    low stock warning

    category filters

    Filters available:

    All
    Women
    Unisex
    Men

    Products with stock ≤ 8 units are marked as Low Stock.

    Customers Page

    File:

    customers_page.dart
    Purpose

    Manages customer records.

    Features include:

    adding new customers

    editing customer information

    deleting customers

    viewing number of orders per customer

    Customers can be edited by clicking:

    the edit icon

    the customer card

    Suppliers Page

    File:

    suppliers_page.dart
    Purpose

    Manages supplier information.

    Features include:

    viewing supplier details

    adding new suppliers

    deleting suppliers

    displaying supplier contact information

    Reports Page

    File:

    reports_page.dart
    Purpose

    This page will display business analytics and reporting tools.

    Currently under development.

    Future reports may include:

    revenue analytics

    product performance

    sales trends

    inventory movement

    Settings Page

    File:

    settings_page.dart
        Purpose

        Contains application settings and configuration options.

        Examples:

        theme settings

        account preferences

        system configuration

9. Widgets

The widgets folder contains reusable UI components used throughout the application.

    Examples include:

    sidebar.dart

        Sidebar navigation component used to switch between pages.

    top_bar.dart

        Top navigation bar displaying the current page title and controls.

    stat_card.dart

        Displays business metrics such as:

            total revenue

            number of orders

            stock alerts

    chart_card.dart

        Displays charts used for business analytics.

    action_button.dart

        Reusable styled button used across multiple pages.

    page_card.dart

        Provides a consistent layout container used by pages.

    filter_chip_button.dart

        Used in the stock management page for product category filtering.

10. Future Backend Implementation

    The application currently uses local demo data.

    The next phase of development will integrate a database system.

    Possible database solution:

    SQLite (local database)

    Future database tables may include:

        Products
        Orders
        OrderItems
        Customers
        Suppliers
        StockMovements
11. Inventory Logic (Future)

    Inventory will be automatically updated based on system actions.

        Sale

            When a product is sold:

            stock = stock - quantity
            Restock

            When new inventory arrives:

            stock = stock + quantity
            Order Update

    When an order is edited:

        Previous product quantities are returned to stock

        New product quantities are subtracted from stock

        This ensures stock values remain accurate.

12. Future Improvements

Planned future features include:

    database integration

    automatic stock updates

    e-commerce integration

    customer order history

    supplier order tracking

    advanced business analytics

    multi-device synchronization

    user authentication

    role-based access

Conclusion

Bodydrop is designed as a scalable business management platform.

The architecture separates responsibilities into layers:

UI Layer → pages & widgets
Data Layer → demo_data
Model Layer → data models
import '../models/product_item.dart';
import '../models/order_item.dart';
import '../models/customer_item.dart';
import '../models/supplier_item.dart';

/// =======================
/// PRODUCTS
/// =======================

final List<ProductItem> dashboardProducts = [
  ProductItem(
    code: 'W01',
    name: 'Rose Velvet',
    price: 79.00,
    stock: 12,
    supplier: 'Luxury Scents',
  ),
  ProductItem(
    code: 'W12',
    name: 'Floral Bloom',
    price: 69.00,
    stock: 6,
    supplier: 'Luxury Scents',
  ),
  ProductItem(
    code: 'W19',
    name: 'Cherry Kiss',
    price: 36.00,
    stock: 15,
    supplier: 'Paris Aroma',
  ),
  ProductItem(
    code: 'U08',
    name: 'Amber Mist',
    price: 45.90,
    stock: 7,
    supplier: 'Elite Perfumes',
  ),
  ProductItem(
    code: 'U26',
    name: 'Oud Harmony',
    price: 95.00,
    stock: 5,
    supplier: 'Arabian Oud',
  ),
  ProductItem(
    code: 'U31',
    name: 'White Musk Pure',
    price: 56.30,
    stock: 18,
    supplier: 'Elite Perfumes',
  ),
  ProductItem(
    code: 'M10',
    name: 'Ocean Musk',
    price: 9.40,
    stock: 30,
    supplier: 'Fresh Fragrance',
  ),
  ProductItem(
    code: 'M34',
    name: 'Dark Leather',
    price: 88.00,
    stock: 4,
    supplier: 'Gentleman Scents',
  ),
];

/// =======================
/// ORDERS
/// =======================

final List<OrderItem> orders = [
  OrderItem(
    orderId: '#ORD-1001',
    customerName: 'Γιώργος Παπαδόπουλος',
    customerEmail: 'giorgos@email.com',
    customerPhone: '6941234567',
    customerAddress: 'Πατησίων 18, Αθήνα',
    total: 124.90,
    status: 'Ολοκληρώθηκε',
    date: '07/03/2026',
    items: [
      OrderLineItem(
        productCode: 'W01',
        productName: 'Rose Velvet',
        quantity: 1,
        unitPrice: 79.00,
      ),
      OrderLineItem(
        productCode: 'U08',
        productName: 'Amber Mist',
        quantity: 1,
        unitPrice: 45.90,
      ),
    ],
  ),
  OrderItem(
    orderId: '#ORD-1002',
    customerName: 'Μαρία Κωνσταντίνου',
    customerEmail: 'maria@email.com',
    customerPhone: '6939876543',
    customerAddress: 'Εγνατία 42, Θεσσαλονίκη',
    total: 78.40,
    status: 'Σε εξέλιξη',
    date: '07/03/2026',
    items: [
      OrderLineItem(
        productCode: 'W12',
        productName: 'Floral Bloom',
        quantity: 1,
        unitPrice: 69.00,
      ),
      OrderLineItem(
        productCode: 'M10',
        productName: 'Ocean Musk',
        quantity: 1,
        unitPrice: 9.40,
      ),
    ],
  ),
  OrderItem(
    orderId: '#ORD-1003',
    customerName: 'Νίκος Αντωνίου',
    customerEmail: 'nikos@email.com',
    customerPhone: '6971112233',
    customerAddress: 'Τσιμισκή 80, Θεσσαλονίκη',
    total: 219.00,
    status: 'Αναμονή',
    date: '06/03/2026',
    items: [
      OrderLineItem(
        productCode: 'M34',
        productName: 'Dark Leather',
        quantity: 1,
        unitPrice: 88.00,
      ),
      OrderLineItem(
        productCode: 'U26',
        productName: 'Oud Harmony',
        quantity: 1,
        unitPrice: 95.00,
      ),
      OrderLineItem(
        productCode: 'W19',
        productName: 'Cherry Kiss',
        quantity: 1,
        unitPrice: 36.00,
      ),
    ],
  ),
  OrderItem(
    orderId: '#ORD-1004',
    customerName: 'Ελένη Σταματίου',
    customerEmail: 'eleni@email.com',
    customerPhone: '6985554433',
    customerAddress: 'Ηρώων Πολυτεχνείου 12, Πάτρα',
    total: 56.30,
    status: 'Ολοκληρώθηκε',
    date: '06/03/2026',
    items: [
      OrderLineItem(
        productCode: 'U31',
        productName: 'White Musk Pure',
        quantity: 1,
        unitPrice: 56.30,
      ),
    ],
  ),
];

/// =======================
/// CUSTOMERS
/// =======================

final List<CustomerItem> customers = [
  CustomerItem(
    name: 'Γιώργος Παπαδόπουλος',
    email: 'giorgos@email.com',
    phone: '6941234567',
    orders: 5,
  ),
  CustomerItem(
    name: 'Μαρία Κωνσταντίνου',
    email: 'maria@email.com',
    phone: '6939876543',
    orders: 3,
  ),
  CustomerItem(
    name: 'Νίκος Αντωνίου',
    email: 'nikos@email.com',
    phone: '6971112233',
    orders: 7,
  ),
  CustomerItem(
    name: 'Ελένη Σταματίου',
    email: 'eleni@email.com',
    phone: '6985554433',
    orders: 2,
  ),
];

/// =======================
/// SUPPLIERS
/// =======================

final List<SupplierItem> suppliers = [
  SupplierItem(
    name: 'Luxury Scents',
    contactPerson: 'Alex Martin',
    phone: '+30 210 555 1111',
    email: 'sales@luxuryscents.com',
    address: 'Λεωφ. Κηφισίας 200, Αθήνα',
    products: ['Rose Velvet', 'Floral Bloom'],
    notes: 'Προμηθευτής premium αρωμάτων.',
  ),
  SupplierItem(
    name: 'Elite Perfumes',
    contactPerson: 'Sophia Laurent',
    phone: '+30 2310 444 222',
    email: 'contact@eliteperfumes.com',
    address: 'Τσιμισκή 45, Θεσσαλονίκη',
    products: ['Amber Mist', 'White Musk Pure'],
    notes: '',
  ),
  SupplierItem(
    name: 'Arabian Oud',
    contactPerson: 'Omar Al Khalid',
    phone: '+971 55 123 4567',
    email: 'info@arabianoud.com',
    address: 'Dubai Mall, UAE',
    products: ['Oud Harmony'],
    notes: 'Εξειδίκευση σε oud fragrances.',
  ),
  SupplierItem(
    name: 'Gentleman Scents',
    contactPerson: 'James Carter',
    phone: '+44 20 5555 8888',
    email: 'sales@gentlemanscents.co.uk',
    address: 'London, UK',
    products: ['Dark Leather'],
    notes: '',
  ),
];
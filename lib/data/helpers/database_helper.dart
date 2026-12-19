import '../models/customer.dart';

class DatabaseHelper {
  DatabaseHelper._();
  static final instance = DatabaseHelper._();

  final List<Customer> _customers = List<Customer>.from(demoCustomers);

  List<Customer> get customers => List.unmodifiable(_customers);
  void insertCustomer(Customer customer) => _customers.insert(0, customer);
  void updateCustomer(Customer customer) {
    final index = _customers.indexWhere((item) => item.id == customer.id);
    if (index != -1) _customers[index] = customer;
  }
  void deleteCustomer(int id) => _customers.removeWhere((item) => item.id == id);
}

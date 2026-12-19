import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/shapes/app_clippers.dart';
import '../../../../data/helpers/database_helper.dart';
import '../../../../data/models/customer.dart';
import '../widgets/customer_card.dart';
import 'customer_form_page.dart';

class CustomersPage extends StatefulWidget {
  const CustomersPage({super.key});
  @override State<CustomersPage> createState() => _CustomersPageState();
}

class _CustomersPageState extends State<CustomersPage> {
  final database = DatabaseHelper.instance;

  Future<void> _openForm([Customer? customer]) async {
    final result = await Navigator.push<Customer>(context, MaterialPageRoute(builder: (_) => CustomerFormPage(customer: customer)));
    if (result == null) return;
    setState(() => customer == null ? database.insertCustomer(result) : database.updateCustomer(result));
  }

  Future<void> _delete(Customer customer) async {
    final confirm = await showDialog<bool>(context: context, builder: (context) => AlertDialog(title: const Text('Delete customer'), content: Text('Are you sure you want to delete ${customer.fullName}?'), actions: [TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')), FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete'))]));
    if (confirm == true) setState(() => database.deleteCustomer(customer.id));
  }

  @override
  Widget build(BuildContext context) {
    final customers = database.customers;
    return Scaffold(
      body: Stack(children: [
        ClipPath(clipper: const WaveClipper(), child: Container(height: 225, color: AppColors.wave)),
        SafeArea(child: Column(children: [
          Padding(padding: const EdgeInsets.fromLTRB(22, 18, 22, 20), child: Row(children: [
            Container(width: 44, height: 44, decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.people_alt_rounded, color: Colors.white)),
            const SizedBox(width: 13), const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Customers', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: AppColors.navy)), Text('Manage your customer information', style: TextStyle(color: AppColors.muted, fontSize: 12))])),
            IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded, color: AppColors.navy)),
          ])),
          Expanded(child: ListView(padding: const EdgeInsets.fromLTRB(18, 10, 18, 100), children: [
            Row(children: [Text('${customers.length} Customers', style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.navy)), const Spacer(), const Icon(Icons.filter_list_rounded, size: 20, color: AppColors.muted)]),
            const SizedBox(height: 12),
            ...customers.map((customer) => CustomerCard(customer: customer, onEdit: () => _openForm(customer), onDelete: () => _delete(customer))),
          ])),
        ])),
      ]),
      floatingActionButton: FloatingActionButton.extended(onPressed: () => _openForm(), backgroundColor: AppColors.primary, foregroundColor: Colors.white, icon: const Icon(Icons.add_rounded), label: const Text('New Customer')),
    );
  }
}

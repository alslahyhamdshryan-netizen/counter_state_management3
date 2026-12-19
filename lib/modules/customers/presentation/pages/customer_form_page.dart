import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../data/models/customer.dart';
import '../controllers/customer_form_controller.dart';

class CustomerFormPage extends StatefulWidget {
  const CustomerFormPage({super.key, this.customer});
  final Customer? customer;
  @override State<CustomerFormPage> createState() => _CustomerFormPageState();
}

class _CustomerFormPageState extends State<CustomerFormPage> {
  late final CustomerFormController controller;
  final formKey = GlobalKey<FormState>();

  @override
  void initState() { super.initState(); controller = CustomerFormController(widget.customer); }
  @override
  void dispose() { controller.dispose(); super.dispose(); }

  void _save() {
    if (!formKey.currentState!.validate()) return;
    final customer = controller.save();
    if (customer != null) Navigator.pop(context, customer);
  }

  String? _required(String? value, String label) => value == null || value.trim().isEmpty ? '$label is required' : null;
  String? _email(String? value) => value == null || !RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(value.trim()) ? 'Enter a valid email address' : null;

  @override
  Widget build(BuildContext context) {
    final editing = widget.customer != null;
    return Scaffold(appBar: AppBar(title: Text(editing ? 'Edit Customer' : 'New Customer'), centerTitle: false, backgroundColor: Colors.transparent, leading: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back_rounded))), body: Form(key: formKey, child: ListView(padding: const EdgeInsets.fromLTRB(20, 8, 20, 35), children: [
      const Text('Personal Information', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: AppColors.navy)),
      const SizedBox(height: 5), const Text('Enter the customer details below', style: TextStyle(color: AppColors.muted, fontSize: 12)),
      const SizedBox(height: 22),
      _field('Full Name', controller.fullName, Icons.person_outline_rounded, (v) => _required(v, 'Full name')),
      _field('Email', controller.email, Icons.email_outlined, _email, keyboard: TextInputType.emailAddress),
      _field('Phone', controller.phone, Icons.phone_outlined, (v) => _required(v, 'Phone'), keyboard: TextInputType.phone),
      _field('Address', controller.address, Icons.location_on_outlined, (v) => _required(v, 'Address'), maxLines: 2),
      const SizedBox(height: 10),
      const Text('Membership', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.navy)),
      const SizedBox(height: 10),
      DropdownButtonFormField<Membership>(value: controller.membership, decoration: const InputDecoration(prefixIcon: Icon(Icons.card_membership_outlined), hintText: 'Membership'), items: Membership.values.map((item) => DropdownMenuItem(value: item, child: Text(item.label))).toList(), onChanged: (value) => setState(() => controller.membership = value ?? Membership.standard)),
      const SizedBox(height: 20),
      const Text('Subscriptions', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.navy)),
      const SizedBox(height: 5),
      _switchTile('Newsletter', 'Receive our latest news', controller.newsletter, (v) => setState(() => controller.newsletter = v)),
      _switchTile('Promotions', 'Receive special offers', controller.promotions, (v) => setState(() => controller.promotions = v)),
      _switchTile('Product Updates', 'Get product announcements', controller.productUpdates, (v) => setState(() => controller.productUpdates = v)),
      _switchTile('Active customer', 'Show customer in the active list', controller.active, (v) => setState(() => controller.active = v)),
      const SizedBox(height: 20),
      SizedBox(height: 52, child: FilledButton.icon(onPressed: _save, icon: Icon(editing ? Icons.save_outlined : Icons.person_add_alt_1_rounded), label: Text(editing ? 'Save Changes' : 'Add Customer'))),
    ]));
  }

  Widget _field(String label, TextEditingController textController, IconData icon, String? Function(String?) validator, {TextInputType? keyboard, int maxLines = 1}) => Padding(padding: const EdgeInsets.only(bottom: 15), child: TextFormField(controller: textController, validator: validator, keyboardType: keyboard, maxLines: maxLines, decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon))));

  Widget _switchTile(String title, String subtitle, bool value, ValueChanged<bool> onChanged) => SwitchListTile(contentPadding: EdgeInsets.zero, title: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.navy)), subtitle: Text(subtitle, style: const TextStyle(fontSize: 11, color: AppColors.muted)), value: value, activeColor: AppColors.primary, onChanged: onChanged);
}

import 'package:flutter/material.dart';
import '../../../../data/models/customer.dart';

class CustomerFormController {
  CustomerFormController([Customer? customer]) : editingCustomer = customer {
    fullName.text = customer?.fullName ?? '';
    email.text = customer?.email ?? '';
    phone.text = customer?.phone ?? '';
    address.text = customer?.address ?? '';
    membership = customer?.membership ?? Membership.standard;
    newsletter = customer?.newsletter ?? true;
    promotions = customer?.promotions ?? false;
    productUpdates = customer?.productUpdates ?? true;
    active = customer?.active ?? true;
  }

  final Customer? editingCustomer;
  final fullName = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final address = TextEditingController();
  Membership membership = Membership.standard;
  bool newsletter = true;
  bool promotions = false;
  bool productUpdates = true;
  bool active = true;

  Customer? save() {
    if (fullName.text.trim().isEmpty || !_validEmail(email.text) || phone.text.trim().isEmpty || address.text.trim().isEmpty) return null;
    return Customer(id: editingCustomer?.id ?? DateTime.now().millisecondsSinceEpoch, fullName: fullName.text.trim(), email: email.text.trim(), phone: phone.text.trim(), address: address.text.trim(), membership: membership, newsletter: newsletter, promotions: promotions, productUpdates: productUpdates, active: active);
  }

  bool _validEmail(String value) => RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(value.trim());

  void dispose() {
    fullName.dispose(); email.dispose(); phone.dispose(); address.dispose();
  }
}

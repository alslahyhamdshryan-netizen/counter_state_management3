import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../data/models/customer.dart';

class CustomerCard extends StatelessWidget {
  const CustomerCard({super.key, required this.customer, required this.onEdit, required this.onDelete});
  final Customer customer;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(margin: const EdgeInsets.only(bottom: 12), elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: const BorderSide(color: AppColors.border)), child: Padding(padding: const EdgeInsets.all(15), child: Row(children: [
      CircleAvatar(radius: 25, backgroundColor: customer.active ? const Color(0xFFE5EDFF) : const Color(0xFFF0F1F4), child: Text(customer.fullName.characters.first.toUpperCase(), style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800))),
      const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(customer.fullName, style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.navy, fontSize: 15)), const SizedBox(height: 4), Text(customer.email, style: const TextStyle(color: AppColors.muted, fontSize: 11)), const SizedBox(height: 8), Row(children: [Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: customer.active ? const Color(0xFFE7F7EF) : const Color(0xFFF2F3F5), borderRadius: BorderRadius.circular(20)), child: Text(customer.active ? 'Active' : 'Inactive', style: TextStyle(color: customer.active ? AppColors.success : AppColors.muted, fontSize: 10, fontWeight: FontWeight.w700))), const SizedBox(width: 7), Text(customer.membership.label, style: const TextStyle(color: AppColors.muted, fontSize: 10))])])),
      PopupMenuButton<String>(onSelected: (value) { if (value == 'edit') onEdit(); if (value == 'delete') onDelete(); }, itemBuilder: (_) => const [PopupMenuItem(value: 'edit', child: Text('Edit')), PopupMenuItem(value: 'delete', child: Text('Delete'))], icon: const Icon(Icons.more_vert_rounded, color: AppColors.muted)),
    ])));
  }
}

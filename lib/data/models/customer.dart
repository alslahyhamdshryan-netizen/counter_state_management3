enum Membership { standard, premium, vip }

class Customer {
  Customer({required this.id, required this.fullName, required this.email, required this.phone, required this.address, required this.membership, required this.newsletter, required this.promotions, required this.productUpdates, required this.active});

  final int id;
  String fullName;
  String email;
  String phone;
  String address;
  Membership membership;
  bool newsletter;
  bool promotions;
  bool productUpdates;
  bool active;
}

final demoCustomers = <Customer>[
  Customer(id: 1, fullName: 'dasdas', email: 'dasdas@example.com', phone: '+966 50 000 0000', address: 'Riyadh, Saudi Arabia', membership: Membership.standard, newsletter: true, promotions: false, productUpdates: true, active: true),
  Customer(id: 2, fullName: 'DASDAS1111', email: 'dasdas1111@example.com', phone: '+966 55 111 1111', address: 'Jeddah, Saudi Arabia', membership: Membership.premium, newsletter: false, promotions: true, productUpdates: false, active: false),
];

extension MembershipLabel on Membership {
  String get label => switch (this) { Membership.standard => 'Standard', Membership.premium => 'Premium', Membership.vip => 'VIP' };
}

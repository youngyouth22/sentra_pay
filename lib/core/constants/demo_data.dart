class DemoUser {
  final String name;
  final String phoneNumber;
  final String avatar;
  final String role;
  final String scenarioDescription;

  const DemoUser({
    required this.name,
    required this.phoneNumber,
    required this.avatar,
    required this.role,
    required this.scenarioDescription,
  });
}

const List<DemoUser> kDemoUsers = [
  DemoUser(
    name: 'Alice (Trusted Seller)',
    phoneNumber: '+99999991001',
    avatar: 'https://randomuser.me/api/portraits/women/44.jpg',
    role: 'Verified Seller',
    scenarioDescription: 'Perfect profile: No suspicious activity detected on the network.',
  ),
  DemoUser(
    name: 'Bob (Suspicious Buyer)',
    phoneNumber: '+99999991000',
    avatar: 'https://randomuser.me/api/portraits/men/32.jpg',
    role: 'New User',
    scenarioDescription: 'Alert: Recent SIM card and device change detected.',
  ),
  DemoUser(
    name: 'Charlie (Network Error)',
    phoneNumber: '+99999990500',
    avatar: 'https://randomuser.me/api/portraits/men/86.jpg',
    role: 'Unknown User',
    scenarioDescription: 'Simulates a 500 error to test app resilience.',
  ),
  DemoUser(
    name: 'Dave (Roaming User)',
    phoneNumber: '+99999991002',
    avatar: 'https://randomuser.me/api/portraits/men/45.jpg',
    role: 'High Risk',
    scenarioDescription: 'Alert: User is currently roaming internationally.',
  ),
  DemoUser(
    name: 'Eve (KYC Mismatch)',
    phoneNumber: '+99999991003',
    avatar: 'https://randomuser.me/api/portraits/women/68.jpg',
    role: 'Unverified',
    scenarioDescription: 'Alert: Identity mismatch detected with telecom operator data.',
  ),
  DemoUser(
    name: 'Frank (New Device)',
    phoneNumber: '+99999991004',
    avatar: 'https://randomuser.me/api/portraits/men/22.jpg',
    role: 'New User',
    scenarioDescription: 'Alert: Recent device change detected (IMEI mismatch).',
  ),
];

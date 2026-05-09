abstract class CamaraService {
  Future<bool> checkSimSwap(String phoneNumber);
  Future<bool> checkRoamingStatus(String phoneNumber);
}

class MockCamaraServiceImpl implements CamaraService {
  @override
  Future<bool> checkSimSwap(String phoneNumber) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    // Mock logic: 10% chance of returning true (SIM swap detected)
    return phoneNumber.endsWith('999'); 
  }

  @override
  Future<bool> checkRoamingStatus(String phoneNumber) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    // Mock logic: 10% chance of returning true (Roaming detected)
    return phoneNumber.endsWith('888');
  }
}

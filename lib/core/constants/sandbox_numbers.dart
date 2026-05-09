/// Enum representing the different sandbox test scenarios.
enum SandboxScenario {
  simSwap,
  deviceSwap,
  numberVerification,
  numberVerificationError,
}

/// Extension to get a human-readable label for each scenario.
extension SandboxScenarioLabel on SandboxScenario {
  String get label {
    switch (this) {
      case SandboxScenario.simSwap:
        return 'SIM Swap';
      case SandboxScenario.deviceSwap:
        return 'Device Swap';
      case SandboxScenario.numberVerification:
        return 'Number Verification';
      case SandboxScenario.numberVerificationError:
        return 'Number Verification Error';
    }
  }
}

/// A single sandbox test number with its associated scenario and description.
class SandboxNumber {
  final String phoneNumber;
  final SandboxScenario scenario;
  final String description;

  const SandboxNumber({
    required this.phoneNumber,
    required this.scenario,
    required this.description,
  });

  @override
  String toString() =>
      'SandboxNumber(phone: $phoneNumber, scenario: ${scenario.label})';
}

/// The complete list of sandbox test numbers for the Sentra Gateway demo.
///
/// Use these phone numbers to trigger specific network-level responses
/// (SIM Swap, Device Swap, Number Verification, and error codes).
const List<SandboxNumber> kSandboxNumbers = [
  // --- SIM Swap ---
  SandboxNumber(
    phoneNumber: '+99999991000',
    scenario: SandboxScenario.simSwap,
    description: 'SIM Swap: A SIM swap has occurred.',
  ),
  SandboxNumber(
    phoneNumber: '+99999991001',
    scenario: SandboxScenario.simSwap,
    description: 'SIM Swap: No SIM swap has occurred.',
  ),

  // --- Device Swap ---
  SandboxNumber(
    phoneNumber: '+99999991000',
    scenario: SandboxScenario.deviceSwap,
    description: 'Device Swap: A device swap has occurred.',
  ),
  SandboxNumber(
    phoneNumber: '+99999991001',
    scenario: SandboxScenario.deviceSwap,
    description: 'Device Swap: No device swap has occurred.',
  ),
  SandboxNumber(
    phoneNumber: '+99999991004',
    scenario: SandboxScenario.deviceSwap,
    description: 'Device Swap: Recent device change detected (IMEI mismatch).',
  ),

  // --- Roaming & Location ---
  SandboxNumber(
    phoneNumber: '+99999991002',
    scenario: SandboxScenario.numberVerification,
    description: 'Roaming Status: User is currently roaming internationally.',
  ),

  // --- KYC ---
  SandboxNumber(
    phoneNumber: '+99999991003',
    scenario: SandboxScenario.numberVerification,
    description: 'KYC Match: Identity mismatch detected with telecom operator data.',
  ),

  // --- Number Verification (Success) ---
  SandboxNumber(
    phoneNumber: '+99999991000',
    scenario: SandboxScenario.numberVerification,
    description: 'Number Verification: Success — the number is correctly verified.',
  ),
  SandboxNumber(
    phoneNumber: '+99999991001',
    scenario: SandboxScenario.numberVerification,
    description: 'Number Verification: Success — the number is not verified.',
  ),

  // --- Number Verification (Errors) ---
  SandboxNumber(
    phoneNumber: '+99999990400',
    scenario: SandboxScenario.numberVerificationError,
    description: 'Number Verification Error: Bad Request (400).',
  ),
  SandboxNumber(
    phoneNumber: '+99999990404',
    scenario: SandboxScenario.numberVerificationError,
    description: 'Number Verification Error: Not Found (404).',
  ),
  SandboxNumber(
    phoneNumber: '+99999990422',
    scenario: SandboxScenario.numberVerificationError,
    description: 'Number Verification Error: Unprocessable Content (422).',
  ),
  SandboxNumber(
    phoneNumber: '+99999990500',
    scenario: SandboxScenario.numberVerificationError,
    description: 'Number Verification Error: Internal Server Error (500).',
  ),
  SandboxNumber(
    phoneNumber: '+99999990502',
    scenario: SandboxScenario.numberVerificationError,
    description: 'Number Verification Error: Bad Gateway (502).',
  ),
  SandboxNumber(
    phoneNumber: '+99999990503',
    scenario: SandboxScenario.numberVerificationError,
    description: 'Number Verification Error: Service Unavailable (503).',
  ),
  SandboxNumber(
    phoneNumber: '+99999990504',
    scenario: SandboxScenario.numberVerificationError,
    description: 'Number Verification Error: Gateway Timeout (504).',
  ),
];

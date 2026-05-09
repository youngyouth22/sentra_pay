 import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../features/auth/domain/entities/user_session.dart';
import '../../features/auth/data/models/user_session_model.dart';
import '../../features/trust/domain/entities/trust_evaluation.dart';
import '../../features/trust/data/models/trust_evaluation_model.dart';

class LocalStorageService {
  final SharedPreferences sharedPreferences;

  LocalStorageService(this.sharedPreferences);

  static const _lastTrustScoreKey = 'LAST_TRUST_SCORE';
  static const _simulationSettingsKey = 'SIMULATION_SETTINGS';
  static const _hasSeenOnboardingKey = 'HAS_SEEN_ONBOARDING';
  static const _userSessionKey = 'USER_SESSION';

  bool hasSeenOnboarding() {
    return sharedPreferences.getBool(_hasSeenOnboardingKey) ?? false;
  }

  Future<void> setHasSeenOnboarding() async {
    await sharedPreferences.setBool(_hasSeenOnboardingKey, true);
  }

  Future<void> cacheUserSession(UserSession session) async {
    final model = UserSessionModel(
      fullName: session.fullName,
      address: session.address,
      email: session.email,
      dateOfBirth: session.dateOfBirth,
      phoneNumber: session.phoneNumber,
      isVerified: session.isVerified,
    );
    await sharedPreferences.setString(_userSessionKey, jsonEncode(model.toJson()));
  }

  UserSession? getUserSession() {
    final jsonString = sharedPreferences.getString(_userSessionKey);
    if (jsonString != null) {
      try {
        final decoded = jsonDecode(jsonString);
        return UserSessionModel.fromJson(decoded, decoded['phoneNumber'] ?? '');
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  Future<void> clearUserSession() async {
    await sharedPreferences.remove(_userSessionKey);
  }

  Future<void> cacheLastTrustScore(TrustEvaluation evaluation) async {
    final model = TrustEvaluationModel(
      phoneNumber: evaluation.phoneNumber,
      riskScore: evaluation.riskScore,
      riskLevel: evaluation.riskLevel,
      decision: evaluation.decision,
      confidence: evaluation.confidence,
      signals: evaluation.signals,
      recommendedAction: evaluation.recommendedAction,
      explanation: evaluation.explanation,
      evaluatedAt: evaluation.evaluatedAt,
    );
    await sharedPreferences.setString(_lastTrustScoreKey, jsonEncode(model.toJson()));
  }

  TrustEvaluation? getLastTrustScore() {
    final jsonString = sharedPreferences.getString(_lastTrustScoreKey);
    if (jsonString != null) {
      return TrustEvaluationModel.fromJson(jsonDecode(jsonString));
    }
    return null;
  }

  Future<void> saveSimulationSettings(Map<String, dynamic> settings) async {
    await sharedPreferences.setString(_simulationSettingsKey, jsonEncode(settings));
  }

  Map<String, dynamic>? getSimulationSettings() {
    final jsonString = sharedPreferences.getString(_simulationSettingsKey);
    if (jsonString != null) {
      return jsonDecode(jsonString);
    }
    return null;
  }
}

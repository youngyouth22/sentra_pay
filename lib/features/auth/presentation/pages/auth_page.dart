import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
import 'package:sentra_pay/common/app_colors.dart';
import 'package:sentra_pay/common/app_typography.dart';
import 'package:sentra_pay/common/common_widgets/app_spacing.dart';
import 'package:sentra_pay/common/image_resources.dart';
import 'package:sentra_pay/features/auth/presentation/widgets/network_scan_overlay.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:go_router/go_router.dart';
import '../../../../common/app_routes.dart';
import '../../../../core/routing/auth_status_notifier.dart';
import '../../../../core/routing/session_controller.dart';

import '../../../../common/common_widgets/rounded_button.dart';
import '../../../../core/utils/display_phone_number.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../widgets/consent_dialog.dart';
import '../widgets/verification_failed_view.dart';

class NACTestCase {
  final String phoneNumber;
  final String status;
  final String description;
  final int statusCode;

  const NACTestCase({
    required this.phoneNumber,
    required this.status,
    required this.description,
    required this.statusCode,
  });
}

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  createState() => _AuthPage();
}

class _AuthPage extends State<AuthPage> {
  final MultiSelectController<NACTestCase> _controller =
      MultiSelectController<NACTestCase>();

  final List<NACTestCase> _testCases = const [
    NACTestCase(
      phoneNumber: '+99999991000',
      status: 'Success',
      statusCode: 200,
      description: 'Number verifies correctly',
    ),
    NACTestCase(
      phoneNumber: '+99999991001',
      status: 'Success',
      statusCode: 200,
      description: 'Number is not verified',
    ),
    NACTestCase(
      phoneNumber: '+99999990400',
      status: 'Bad Request',
      statusCode: 400,
      description: 'Invalid request parameters',
    ),
    NACTestCase(
      phoneNumber: '+99999990404',
      status: 'Not found',
      statusCode: 404,
      description: 'Resource not found',
    ),
    NACTestCase(
      phoneNumber: '+99999990422',
      status: 'Unprocessable Content',
      statusCode: 422,
      description: 'Validation error',
    ),
    NACTestCase(
      phoneNumber: '+99999990500',
      status: 'Internal Server Error',
      statusCode: 500,
      description: 'Server side error',
    ),
    NACTestCase(
      phoneNumber: '+99999990502',
      status: 'Bad Gateway',
      statusCode: 502,
      description: 'Upstream server error',
    ),
    NACTestCase(
      phoneNumber: '+99999990503',
      status: 'Service Unavailable',
      statusCode: 503,
      description: 'Server overloaded',
    ),
    NACTestCase(
      phoneNumber: '+99999990504',
      status: 'Gateway Timeout',
      statusCode: 504,
      description: 'Request timed out',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetIt.instance<AuthBloc>(),
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) async {
          if (state is AuthError) {
            // No snackbar for AuthError, we show the full page
          } else if (state is AuthConsentRequired) {
            // _showConsentDialog(context, state.phoneNumber);
            ConsentDialog.show(
              context,
              onAccept: () {
                context.read<AuthBloc>().add(
                  GiveConsentEvent(phoneNumber: state.phoneNumber),
                );
              },
              phoneNumber: state.phoneNumber,
            );
          } else if (state is AuthFraudDetected) {
            // No fraud alert dialog, we show the full page
          } else if (state is AuthAwaitingCallback) {
            final url = Uri.parse(state.authorizationUrl);
            if (await canLaunchUrl(url)) {
              await launchUrl(url, mode: LaunchMode.externalApplication);
            }
          } else if (state is AuthSuccess) {
            GetIt.instance<SessionController>().setSession(state.userSession);
            GetIt.instance<AuthStatusNotifier>().login();
            context.go(AppRoutes.root);
          }
        },
        child: Stack(
          children: [
            Scaffold(
              appBar: AppBar(),
              persistentFooterAlignment: AlignmentDirectional.center,
              persistentFooterButtons: [
                Text(
                  "Sentra Pay Demo",
                  style: AppTypography.bodyLMedium.copyWith(
                    color: AppColors.gray700,
                  ),
                ),
              ],
              body: SafeArea(
                child: BlocBuilder<AuthBloc, AuthState>(
                  buildWhen: (previous, current) =>
                      current is AuthInitial ||
                      current is AuthVerificationFailed ||
                      current is AuthError ||
                      current is AuthFraudDetected,
                  builder: (context, state) {
                    if (state is AuthVerificationFailed) {
                      return verificationFailedView(
                        context,
                        state.message,
                        onRetry: () => context.read<AuthBloc>().add(
                          const ResetAuthEvent(),
                        ),
                      );
                    }
                    if (state is AuthError) {
                      return verificationFailedView(
                        context,
                        state.message,
                        onRetry: () => context.read<AuthBloc>().add(
                          const ResetAuthEvent(),
                        ),
                      );
                    }
                    if (state is AuthFraudDetected) {
                      return verificationFailedView(
                        context,
                        state.reason,
                        onRetry: () => context.read<AuthBloc>().add(
                          const ResetAuthEvent(),
                        ),
                      );
                    }
                    return _buildLoginForm(context);
                  },
                ),
              ),
            ),
            BlocBuilder<AuthBloc, AuthState>(
              builder: (context, state) {
                if (state is AuthLoading) {
                  return NetworkScanOverlay(
                    message: state.message ?? 'Connecting to Sentra Shield™...',
                  );
                }
                if (state is AuthAwaitingCallback) {
                  return const NetworkScanOverlay(
                    message: 'Waiting for secure network callback...',
                  );
                }
                if (state is AuthKycAutoFilling) {
                  return NetworkScanOverlay(message: state.message);
                }
                if (state is AuthDeviceBinding) {
                  return NetworkScanOverlay(message: state.message);
                }
                if (state is AuthSuccess) {
                  return const NetworkScanOverlay(
                    message: 'Identity Secured. Welcome to Sentra!',
                  );
                }
                if (state is AuthFraudDetected) {
                  return NetworkScanOverlay(
                    message: state.reason,
                    isError: true,
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoginForm(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.twenty),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                spacing: 10,
                children: [
                  SizedBox(
                    child: SvgPicture.asset(
                      ImageResources.appLogo,
                      colorFilter: ColorFilter.mode(
                        AppColors.gray900,
                        BlendMode.srcIn,
                      ),
                      height: 30,
                    ),
                  ),
                  Text(
                    'Sentra Pay',
                    style: AppTypography.h3SemiBold.copyWith(
                      color: AppColors.gray900,
                    ),
                  ),
                ],
              ),
              Text(
                'Secure Login',
                textAlign: TextAlign.left,
                style: AppTypography.h3SemiBold.copyWith(
                  color: AppColors.gray900,
                ),
              ),
              Text(
                'Access your account through your phone number.',
                textAlign: TextAlign.left,
                style: AppTypography.bodyMRegular.copyWith(
                  color: AppColors.gray600,
                ),
              ),
              SizedBox(height: AppSpacing.twenty),
              MultiDropdown<NACTestCase>(
                items: _testCases
                    .map(
                      (tc) => DropdownItem<NACTestCase>(
                        label: displayPhoneNumber(tc.phoneNumber),
                        value: tc,
                      ),
                    )
                    .toList(),
                controller: _controller,
                enabled: true,
                searchEnabled: false,
                onSelectionChange: (selectedItems) {
                  setState(() {});
                },
                fieldDecoration: FieldDecoration(
                  hintText: 'Select a number...',
                  hintStyle: AppTypography.bodyMRegular.copyWith(
                    color: AppColors.gray500,
                  ),
                  showClearIcon: false,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(100),
                    borderSide: const BorderSide(color: AppColors.gray200),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(100),
                    borderSide: const BorderSide(
                      color: AppColors.gray800,
                      width: 2,
                    ),
                  ),
                ),
                singleSelect: true,
                dropdownDecoration: DropdownDecoration(
                  backgroundColor: AppColors.textWhite,
                  marginTop: 8,
                  borderRadius: BorderRadius.circular(12),
                  elevation: 8,
                ),
                itemSeparator: Divider(color: AppColors.gray150),
                dropdownItemDecoration: DropdownItemDecoration(
                  textStyle: AppTypography.bodyMRegular.copyWith(
                    color: AppColors.gray900,
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.twenty),
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, state) {
                  final isLoading =
                      state is AuthLoading ||
                      state is AuthKycAutoFilling ||
                      state is AuthDeviceBinding;
                  final hasSelection = _controller.selectedItems.isNotEmpty;

                  return RoundedButton(
                    label: 'Continue with Silent Auth',
                    isLoading: isLoading,
                    onTap: hasSelection
                        ? () {
                            final selected =
                                _controller.selectedItems.first.value;
                            context.read<AuthBloc>().add(
                              InitSilentVerifyEvent(
                                phoneNumber: selected.phoneNumber.replaceAll(
                                  ' ',
                                  '',
                                ),
                              ),
                            );
                          }
                        : null,
                  );
                },
              ),

              const SizedBox(height: 10),

              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 300),
                child: Text.rich(
                  maxLines: 2,
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'I agree to the ',
                        style: AppTypography.bodyLMedium.copyWith(
                          color: AppColors.gray500,
                        ),
                      ),
                      TextSpan(
                        text: 'Sentra Terms, \n & Privacy Policy.',
                        style: AppTypography.bodyLSemiBold.copyWith(
                          color: AppColors.gray900,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () async {
                            // TODO: Navigate to Terms & Privacy
                          },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

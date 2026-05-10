import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sentra_pay/common/app_colors.dart';
import 'package:sentra_pay/common/common_widgets/app_spacing.dart';
import 'package:sentra_pay/common/image_resources.dart';
import 'package:sentra_pay/di/injection_container.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../common/common_widgets/rounded_button.dart';
import '../../../../common/common_widgets/rounded_button_lite.dart';
import '../bloc/onboarding_bloc.dart';
import '../bloc/onboarding_event.dart';
import '../bloc/onboarding_state.dart';
import '../widgets/onboading_step_page_widget.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  PageController pageController = PageController();
  bool isLast = false;

  void _stepNextPage() async {
    await pageController.nextPage(
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeIn,
    );
  }

  void _stepPreviousPage() async {
    await pageController.previousPage(
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeIn,
    );
  }

  @override
  void initState() {
    pageController.addListener(() {
      setState(() {
        isLast = pageController.page == 2;
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  final List<OnbaordingModel> onboardingDatas = const [
    OnbaordingModel(
      image: ImageResources.onboarding1,
      title: 'Secure payments, instantly',
      subTitle:
          'Every transaction is verified in real time using advanced network intelligence. No passwords, no friction.',
      backColor: AppColors.success900,
    ),
    OnbaordingModel(
      image: ImageResources.onboarding2,
      title: 'Detect fraud before it happens',
      subTitle:
          'Our AI models track spending patterns and flag suspicious activity instantly.',
      backColor: AppColors.error500,
    ),
    OnbaordingModel(
      image: ImageResources.onboarding3,
      title: 'Stay in control',
      subTitle:
          'Approve, block, or trigger extra verification based on real-time trust scores.',
      backColor: AppColors.primary500,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<OnboardingBloc>(),
      child: AnnotatedRegion(
        value: const SystemUiOverlayStyle(
          systemNavigationBarColor: AppColors.white,
          statusBarColor: AppColors.white,
          systemNavigationBarIconBrightness: Brightness.dark,
        ),
        child: Scaffold(
          backgroundColor: AppColors.white,
          body: BlocListener<OnboardingBloc, OnboardingState>(
            listener: (context, state) {
              if (state is OnboardingSuccess) {
                context.go('/login');
              } else if (state is OnboardingFailure) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
            child: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: Stack(
                      children: [
                        PageView(
                          controller: pageController,
                          children: onboardingDatas
                              .map(
                                (onboarding) => OnboadingStepPageWidget(
                                  theme: Theme.of(context),
                                  image: onboarding.image,
                                  title: onboarding.title,
                                  subTitle: onboarding.subTitle,
                                  backColor: onboarding.backColor,
                                ),
                              )
                              .toList(),
                        ),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: SmoothPageIndicator(
                              controller: pageController,
                              effect: const ExpandingDotsEffect(
                                activeDotColor: AppColors.gray900,
                                dotColor: AppColors.gray300,
                                dotHeight: 12,
                                dotWidth: 12,
                                expansionFactor: 2.2,
                              ),
                              count: 3,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  BlocBuilder<OnboardingBloc, OnboardingState>(
                    builder: (context, state) {
                      return Container(
                        width: double.infinity,
                        height: 100, // Slightly reduced height
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.fifteen,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          spacing: AppSpacing.twenty,
                          children: [
                            if (!isLast)
                              RoundedButtonLite(
                                onTap: () {
                                  // context.go('/login');
                                  _stepPreviousPage();
                                },
                                label: 'Back',
                              ),
                            Expanded(
                              child: RoundedButton(
                                onTap: isLast
                                    ? () {
                                        BlocProvider.of<OnboardingBloc>(
                                          context,
                                        ).add(
                                          const CompleteOnboardingRequested(),
                                        );
                                      }
                                    : _stepNextPage,
                                width: isLast ? double.infinity : 200,
                                label: isLast ? 'Let\'s Get Started' : 'Next',
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class OnbaordingModel {
  final String image;
  final String title;
  final String subTitle;
  final Color backColor;

  const OnbaordingModel({
    required this.image,
    required this.subTitle,
    required this.title,
    required this.backColor,
  });
}

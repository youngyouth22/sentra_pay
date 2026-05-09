import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sentra_pay/common/image_resources.dart';
import 'package:sentra_pay/features/home/presentation/widgets/home_header.dart';
import 'package:sentra_pay/features/payment/presentation/bloc/payment_bloc.dart';
import 'package:sentra_pay/features/payment/presentation/bloc/payment_event.dart';
import 'package:sentra_pay/features/payment/presentation/bloc/payment_state.dart';

import '../../../payment/presentation/pages/payment_page.dart';
import '../widgets/transaction_list.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  createState() => _HomePage();
}

class _HomePage extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    // Load transactions when page is initialized
    context.read<PaymentBloc>().add(LoadTransactionsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        floatingActionButton: OpenContainer(
          transitionDuration: const Duration(milliseconds: 500),
          openColor: Colors.black,
          closedColor: Colors.black,
          closedShape: const CircleBorder(eccentricity: 0.4),
          closedElevation: 6.0,
          openBuilder: (context, action) {
            return const PaymentPage();
          },
          closedBuilder: (context, openContainer) {
            return SizedBox(
              height: 56,
              width: 56,
              child: Center(
                child: SvgPicture.asset(
                  ImageResources.sendIcon,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                  width: 30,
                ),
              ),
            );
          },
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              const HomeHeader(),
              BlocBuilder<PaymentBloc, PaymentState>(
                builder: (context, state) {
                  if (state is TransactionsLoaded) {
                    return TransactionList(transactions: state.transactions);
                  } else if (state is PaymentLoading && state is! TransactionsLoaded) {
                     // If we are loading and haven't loaded transactions yet
                    return const Center(child: Padding(
                      padding: EdgeInsets.all(40.0),
                      child: CircularProgressIndicator(),
                    ));
                  } else if (state is PaymentError) {
                    return Center(child: Padding(
                      padding: const EdgeInsets.all(40.0),
                      child: Text('Error: ${state.message}'),
                    ));
                  }
                  
                  // Fallback for initial state or other states
                  return const TransactionList(transactions: []);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

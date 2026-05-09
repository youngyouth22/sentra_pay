import 'package:flutter/material.dart';
import 'package:sentra_pay/common/app_colors.dart';

import 'animated_flip_counter.dart';

class NumberKeyboard extends StatelessWidget {
  final double amount;
  final Widget child;
  final ValueChanged<String> onKeyPress;

  const NumberKeyboard({
    super.key,
    required this.amount,
    required this.child,
    required this.onKeyPress,
  });

  String _formatAmount(double value) {
    String str = value == value.toInt()
        ? value.toInt().toString()
        : value.toString();
    List<String> parts = str.split('.');
    RegExp reg = RegExp(r'\B(?=(\d{3})+(?!\d))');
    parts[0] = parts[0].replaceAll(reg, ',');
    return parts.join('.');
  }

  @override
  Widget build(BuildContext context) {
    // Format the amount for display
    String displayAmount = _formatAmount(amount);

    return Column(
      children: [
        // --- Affichage du montant ---
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // const Text(
                //   "\$",
                //   style: TextStyle(
                //     color: Colors.white,
                //     fontSize: 64,
                //     fontWeight: FontWeight.w400,
                //   ),
                // ),
                ...List.generate(20, (index) {
                  final bool hasChar = index < displayAmount.length;
                  final String char = hasChar ? displayAmount[index] : '';
                  return AnimatedSize(
                    key: ValueKey('size-$index'),
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOutCubic,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeOutCubic,
                      layoutBuilder:
                          (
                            Widget? currentChild,
                            List<Widget> previousChildren,
                          ) {
                            return Stack(
                              alignment: Alignment.center,
                              clipBehavior: Clip.none,
                              children: <Widget>[
                                ...previousChildren.map(
                                  (child) => Positioned(child: child),
                                ),
                                ?currentChild,
                              ],
                            );
                          },
                      transitionBuilder:
                          (Widget child, Animation<double> animation) {
                            final slideAnim = Tween<Offset>(
                              begin: const Offset(0.0, 0.5),
                              end: Offset.zero,
                            ).animate(animation);

                            return FadeTransition(
                              opacity: animation,
                              child: SlideTransition(
                                position: slideAnim,
                                child: child,
                              ),
                            );
                          },
                      child: hasChar
                          ? Text(
                              char,
                              key: ValueKey('$index-$char'),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 64,
                                fontWeight: FontWeight.w400,
                              ),
                            )
                          : SizedBox(key: ValueKey('$index-empty'), width: 0),
                    ),
                  );
                }),
                // Le curseur clignotant
                const _BlinkingCursor(),
              ],
            ),
          ),
        ),
        AnimatedFlipCounter(
          value: double.parse((amount * 0.01).toStringAsFixed(2)),
          textStyle: const TextStyle(color: Colors.grey, fontSize: 16),
          decimalSeparator: '.',
          wholeDigits: 1,
          fractionDigits: 2,
          suffix: ' Fees',
          prefix: '+ ',
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: child,
        ),

        const SizedBox(height: 16),
        // --- Section Clavier ---
        Expanded(
          flex: 2, // The keyboard takes 2/3 of the flexible space
          child: Column(
            children: [
              // Lignes du clavier
              _buildKeyboardRow(["1", "2", "3"]),
              _buildKeyboardRow(["4", "5", "6"]),
              _buildKeyboardRow(["7", "8", "9"]),
              _buildKeyboardRow([".", "0", "back"]),
            ],
          ),
        ),
      ],
    );
  }

  // Widget pour créer une ligne de touches
  Widget _buildKeyboardRow(List<String> keys) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: keys.map((key) {
            return Expanded(
              child: InkWell(
                onTap: () => onKeyPress(key),
                borderRadius: BorderRadius.circular(50),
                child: Container(
                  alignment: Alignment.center,
                  child: _buildKeyChild(key),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  // Widget pour le contenu de chaque touche (chiffre ou icône)
  Widget _buildKeyChild(String key) {
    if (key == "back") {
      return const Icon(
        Icons.backspace_outlined,
        color: Colors.white,
        size: 24,
      );
    }
    return Text(
      key,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 28,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}

class _BlinkingCursor extends StatefulWidget {
  const _BlinkingCursor();

  @override
  State<_BlinkingCursor> createState() => _BlinkingCursorState();
}

class _BlinkingCursorState extends State<_BlinkingCursor>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller,
      child: Container(
        width: 3,
        height: 50,
        margin: const EdgeInsets.only(left: 4),
        decoration: BoxDecoration(
          color: AppColors.textWhite,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}

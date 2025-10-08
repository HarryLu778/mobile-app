import 'package:flutter/material.dart';
import 'package:winclub/utils/function/function_utils.dart';

class UserInfoCard extends StatelessWidget {
  final String proCode;
  final double? runningTotal;
  final double lastChange;
  final double? cap;
  final VoidCallback onAddPressed;

  const UserInfoCard({
    super.key,
    this.proCode = 'Account No',
    this.runningTotal = 0,
    this.lastChange = 0,
    this.cap = 0,
    required this.onAddPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color.fromARGB(255, 253, 148, 56),
            Color.fromARGB(255, 254, 222, 80),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${proCode}',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontSize: 14, color: Colors.green),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    // InkWell(
                    //   onTap: onAddPressed,
                    //   child: const Icon(Icons.add_circle_outline_rounded,
                    //       size: 20, color: Colors.white),
                    // ),
                    // const SizedBox(width: 2),
                    Text(
                      'Cap: ${FunctionUtils().formatNumber(cap)}',
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontSize: 14, color: Colors.black),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    text: 'Last: ',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontSize: 14, color: Colors.black),
                    children: [
                      TextSpan(
                        text:
                            '${FunctionUtils().formatNumber(lastChange)}',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontSize: 14,
                            color: FunctionUtils().negativeNumber(lastChange)
                                ? Colors.green
                                : Colors.red),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'W/L: ${FunctionUtils().formatNumber(runningTotal)}',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontSize: 14, color: Colors.black),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:winclub/domain/entity/transaction/transaction.dart';
import 'package:winclub/utils/function/function_utils.dart';

class TransactionCard extends StatelessWidget {
  final TransactionModel transaction;
  final VoidCallback onDetailsPressed;

  const TransactionCard({
    Key? key,
    required this.transaction,
    required this.onDetailsPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isNegative = transaction.result != null && transaction.result! >= 0;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCF5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: const Color.fromARGB(210, 255, 224, 130), width: 2),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.orange),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${FunctionUtils().formattedStringtoDateTime(transaction.createdDate)}',
                        style: const TextStyle(
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                            fontSize: 13),
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Text(
                      'B ${FunctionUtils().formatNumber(transaction.insuranceAmount)} | ',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'x${FunctionUtils().formatNumber(transaction.rate)}',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.green),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Text(
                  'Total ${FunctionUtils().formatNumber(transaction.captureBalance)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),

          // Right info
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  Icon(
                    isNegative ? Icons.trending_up : Icons.trending_down,
                    color: isNegative ? Colors.green : Colors.red,
                    size: 20,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${FunctionUtils().formatNumber(transaction.result)}',
                    style: TextStyle(
                      color: isNegative ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: onDetailsPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  shadowColor: Colors.grey.shade200,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                label: Text(
                      '${transaction.isWin ? 'B WIN' : 'B LOSS'}',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                          fontSize: 16),
                    )
              ),
            ],
          ),
        ],
      ),
    );
  }
}

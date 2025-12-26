import 'package:flutter/material.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final buttons = [
      '7', '8', '9',
      '4', '5', '6',
      '1', '2', '3',
      '0', '+', '-',
      '*', '/', '',
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Display screen
            Container(
              height: 150,
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              alignment: Alignment.bottomRight,
              color: Colors.grey.shade200,
              child: const Text(
                '2025',
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Buttons
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: GridView.builder(
                  itemCount: buttons.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemBuilder: (context, index) {
                    final text = buttons[index];

                    return ElevatedButton(
                      onPressed: null, // No functionality
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isOperator(text)
                            ? Colors.orange
                            : Colors.grey.shade300,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(
                        text,
                        style:  TextStyle(fontSize: 30,color: const Color.fromARGB(255, 53, 50, 50)),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static bool _isOperator(String text) {
    return text == '+' || text == '-' || text == '*' || text == '/';
  }
}

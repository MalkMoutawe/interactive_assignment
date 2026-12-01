
import 'package:flutter/material.dart';
import 'package:malika_assignment/core/theme/m_colors.dart';
import 'package:malika_assignment/core/theme/m_texts.dart';
import 'package:malika_assignment/features/About/viewmodels/about_view_model.dart';

class AboutView extends StatelessWidget {
  AboutView({super.key});

  final AboutViewModel viewModel = AboutViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 150,
              width: 150,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: MColors.secondary,
              ),
              child: const Icon(
                Icons.shopping_bag,
                size: 75,
                color: MColors.primary,
              ),
            ),

            const SizedBox(height: 30),

            Text(
              viewModel.title,
              style: MText.heading,
            ),

            const SizedBox(height: 20),

            Text(
              viewModel.description,
              textAlign: TextAlign.center,
              style: MText.body,
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, '/contact');
              },
              icon: const Icon(Icons.arrow_forward),
              label: Text(viewModel.buttonText),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/home');
          } else if (index == 2) {
            Navigator.pushReplacementNamed(context, '/contact');
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            label: 'About',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.phone),
            label: 'Contact',
          ),
        ],
      ),
    );
  }
}

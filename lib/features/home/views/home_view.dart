
import 'package:flutter/material.dart';
import 'package:malika_assignment/core/theme/m_colors.dart';
import 'package:malika_assignment/core/theme/m_texts.dart';
import 'package:malika_assignment/features/Home/viewmodels/home_view_model.dart';


class HomeView extends StatelessWidget {
  HomeView({super.key});

  final HomeViewModel viewModel = HomeViewModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Malika'),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                viewModel.imageUrl,
                height: 300,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 300,
                    color: MColors.lightPink,
                    child: const Center(
                      child: Icon(
                        Icons.shopping_bag_outlined,
                        size: 80,
                        color: MColors.primary,
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 25),

            Text(
              viewModel.title,
              style: MText.heading,
            ),

            const SizedBox(height: 10),

            Text(
              viewModel.subtitle,
              style: MText.subHeading,
            ),

            const SizedBox(height: 25),

            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, '/about');
              },
              icon: const Icon(Icons.arrow_forward),
              label: Text(viewModel.buttonText),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) {
            Navigator.pushReplacementNamed(context, '/about');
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

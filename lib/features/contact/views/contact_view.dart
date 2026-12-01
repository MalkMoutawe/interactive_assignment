
import 'package:flutter/material.dart';
import 'package:malika_assignment/core/theme/m_colors.dart';
import 'package:malika_assignment/core/theme/m_texts.dart';
import 'package:malika_assignment/features/Contact/viewmodels/contact_view_model.dart';


class ContactView extends StatelessWidget {
  ContactView({super.key});

  final ContactViewModel viewModel = ContactViewModel();

  Widget contactItem(IconData icon, String value) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: MColors.lightPink,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: MColors.primary,
            size: 28,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              value,
              style: MText.body,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact'),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.mail_outline,
              size: 100,
              color: MColors.primary,
            ),

            const SizedBox(height: 20),

            Text(
              viewModel.title,
              style: MText.heading,
            ),

            const SizedBox(height: 10),

            Text(
              viewModel.subtitle,
              style: MText.subHeading,
            ),

            const SizedBox(height: 30),

            contactItem(
              Icons.email_outlined,
              viewModel.email,
            ),

            contactItem(
              Icons.phone,
              viewModel.phone,
            ),

            contactItem(
              Icons.location_on_outlined,
              viewModel.location,
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/home');
          } else if (index == 1) {
            Navigator.pushReplacementNamed(context, '/about');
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

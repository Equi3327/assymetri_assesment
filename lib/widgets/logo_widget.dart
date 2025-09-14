import 'package:flutter/material.dart';

class LogoWidget extends StatelessWidget {
  const LogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 300, // logo never grows wider than 300
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16.0),
          child: SizedBox(
            height: 100, // fixed height (will not shrink)
            width: double.infinity, // takes full available width up to 300
            child: Image.network(
              "https://tinyurl.com/3hfa26cx",
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}


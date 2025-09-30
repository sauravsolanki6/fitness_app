import 'dart:async';
import 'package:flutter/material.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  _SplashViewState createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  bool _showFirstImage = true;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Switch image after 1 second
    _timer = Timer(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _showFirstImage = false;
          debugPrint('Switched to logo');
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;

    final bool isDarkMode =
        MediaQuery.of(context).platformBrightness == Brightness.dark ||
            Theme.of(context).brightness == Brightness.dark;
    debugPrint('Dark mode: $isDarkMode');

    final pinImageSize = screenWidth * 0.25;
    final logoWidth = screenWidth * 0.45;
    final logoHeight = screenHeight * 0.1;
    final textFontSize = screenWidth * 0.05;
    final spacing = screenHeight * 0.015;

    return Scaffold(
      body: Center(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          transitionBuilder: (Widget child, Animation<double> animation) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
          child: _showFirstImage
              ? Image.asset(
                  'assets/images/pin.png',
                  key: const ValueKey('pin'),
                  width: pinImageSize,
                  height: pinImageSize,
                  errorBuilder: (context, error, stackTrace) {
                    debugPrint('Error loading pin.png: $error');
                    return const Text('Error loading pin image');
                  },
                )
              : Column(
                  key: const ValueKey('logo'),
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      isDarkMode
                          ? 'assets/images/logo2.png'
                          : 'assets/images/logo.png',
                      width: logoWidth,
                      height: logoHeight,
                      errorBuilder: (context, error, stackTrace) {
                        debugPrint('Error loading logo: $error');
                        return Text(
                            'Error loading ${isDarkMode ? 'logo2.png' : 'logo.png'}');
                      },
                    ),
                    SizedBox(height: spacing),
                    Text(
                      'Fitness',
                      style: TextStyle(
                        fontSize: textFontSize,
                        fontWeight: FontWeight.w400,
                        color: isDarkMode ? Colors.white : Colors.black,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

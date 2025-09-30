import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_controller.dart';

class HomeView extends GetView<HomeController> {
  @override
  Widget build(BuildContext context) {
    // Access MediaQuery data
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;

    // Access the current theme
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    // Define colors based on theme
    final boxColor = isDarkMode ? Colors.grey[900]! : Color(0xFFF0F0F0);
    final textColor =
        isDarkMode ? theme.textTheme.bodyMedium!.color! : Color(0xFF000000);
    final progressBackgroundColor =
        isDarkMode ? Colors.grey[700]! : Colors.grey[300]!;
    final progressColor = isDarkMode ? Colors.white : Color(0xFF000000);

    // Responsive font sizes
    final titleFontSize = screenWidth * 0.08;
    final bodyFontSize = screenWidth * 0.04;
    final smallFontSize = screenWidth * 0.03;

    // Responsive padding and sizes
    final containerPadding = screenWidth * 0.04;
    final sectionSpacing = screenHeight * 0.03;
    final progressBarWidth = screenWidth * 0.6;
    final iconSize = screenWidth * 0.13;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Hi!',
          style: theme.textTheme.displayLarge?.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: titleFontSize,
                color: textColor,
              ) ??
              GoogleFonts.nunito(
                fontWeight: FontWeight.w700,
                fontSize: titleFontSize,
                color: textColor,
              ),
        ),
        centerTitle: false,
      ),
      body: RefreshIndicator(
        onRefresh: controller.fetchHealthData,
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: sectionSpacing),
                // Steps section in a rounded rectangle
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: containerPadding),
                  child: Obx(() => DecoratedBox(
                        decoration: BoxDecoration(
                          color: boxColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: containerPadding,
                            vertical: containerPadding,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    "Steps: ",
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                          fontFamily: GoogleFonts.montserrat()
                                              .fontFamily,
                                          fontWeight: FontWeight.w400,
                                          fontSize: bodyFontSize,
                                          height: 1.0,
                                          letterSpacing: 0,
                                          color: textColor,
                                        ) ??
                                        GoogleFonts.montserrat(
                                          fontWeight: FontWeight.w400,
                                          fontSize: bodyFontSize,
                                          height: 1.0,
                                          letterSpacing: 0,
                                          color: textColor,
                                        ),
                                  ),
                                  Text(
                                    "${controller.steps.value}",
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                          fontFamily:
                                              GoogleFonts.nunito().fontFamily,
                                          fontWeight: FontWeight.w600,
                                          fontSize: bodyFontSize,
                                          height: 1.0,
                                          letterSpacing: 0,
                                          color: textColor,
                                        ) ??
                                        GoogleFonts.nunito(
                                          fontWeight: FontWeight.w600,
                                          fontSize: bodyFontSize,
                                          height: 1.0,
                                          letterSpacing: 0,
                                          color: textColor,
                                        ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: progressBarWidth,
                                    height: screenHeight * 0.02,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(13),
                                      child: LinearProgressIndicator(
                                        value: controller.steps.value / 15000,
                                        backgroundColor:
                                            progressBackgroundColor,
                                        color: progressColor,
                                        minHeight: 10,
                                      ),
                                    ),
                                  ),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: ColorFiltered(
                                      colorFilter: isDarkMode
                                          ? ColorFilter.mode(
                                              Colors.transparent,
                                              BlendMode.dst,
                                            )
                                          : ColorFilter.mode(
                                              Colors.black,
                                              BlendMode.srcIn,
                                            ),
                                      child: Image.asset(
                                        'assets/images/foot.png',
                                        width: iconSize,
                                        height: iconSize,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: EdgeInsets.only(
                                    right: containerPadding * 6),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "0",
                                      style: TextStyle(
                                        fontSize: smallFontSize,
                                        fontWeight: FontWeight.w500,
                                        color: textColor,
                                      ),
                                    ),
                                    Text(
                                      "Goal: 15000",
                                      style: TextStyle(
                                        fontSize: smallFontSize,
                                        fontWeight: FontWeight.w500,
                                        color: textColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      )),
                ),
                SizedBox(height: sectionSpacing),
                // Calories section in a rounded rectangle
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: containerPadding),
                  child: Obx(() => DecoratedBox(
                        decoration: BoxDecoration(
                          color: boxColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: containerPadding,
                            vertical: containerPadding,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    "Calories: ",
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                          fontFamily: GoogleFonts.montserrat()
                                              .fontFamily,
                                          fontWeight: FontWeight.w400,
                                          fontSize: bodyFontSize,
                                          height: 1.0,
                                          letterSpacing: 0,
                                          color: textColor,
                                        ) ??
                                        GoogleFonts.montserrat(
                                          fontWeight: FontWeight.w400,
                                          fontSize: bodyFontSize,
                                          height: 1.0,
                                          letterSpacing: 0,
                                          color: textColor,
                                        ),
                                  ),
                                  Text(
                                    "${controller.calories.value.toStringAsFixed(2)} kcal",
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                          fontFamily:
                                              GoogleFonts.nunito().fontFamily,
                                          fontWeight: FontWeight.w600,
                                          fontSize: bodyFontSize,
                                          height: 1.0,
                                          letterSpacing: 0,
                                          color: textColor,
                                        ) ??
                                        GoogleFonts.nunito(
                                          fontWeight: FontWeight.w600,
                                          fontSize: bodyFontSize,
                                          height: 1.0,
                                          letterSpacing: 0,
                                          color: textColor,
                                        ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: progressBarWidth,
                                    height: screenHeight * 0.02,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(13),
                                      child: LinearProgressIndicator(
                                        value: controller.calories.value / 2000,
                                        backgroundColor:
                                            progressBackgroundColor,
                                        color: progressColor,
                                        minHeight: 10,
                                      ),
                                    ),
                                  ),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: ColorFiltered(
                                      colorFilter: isDarkMode
                                          ? ColorFilter.mode(
                                              Colors.transparent,
                                              BlendMode.dst,
                                            )
                                          : ColorFilter.mode(
                                              Colors.black,
                                              BlendMode.srcIn,
                                            ),
                                      child: Image.asset(
                                        'assets/images/kcal.png',
                                        width: iconSize,
                                        height: iconSize,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: EdgeInsets.only(
                                    right: containerPadding * 6),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "0",
                                      style: TextStyle(
                                        fontSize: smallFontSize,
                                        fontWeight: FontWeight.w500,
                                        color: textColor,
                                      ),
                                    ),
                                    Text(
                                      "Goal: 1000",
                                      style: TextStyle(
                                        fontSize: smallFontSize,
                                        fontWeight: FontWeight.w500,
                                        color: textColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      )),
                ),
                SizedBox(height: sectionSpacing * 2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

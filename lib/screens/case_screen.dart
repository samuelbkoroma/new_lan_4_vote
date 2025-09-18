import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lan4vote/widgets/bottom_nav.dart';
import 'package:lan4vote/widgets/count_down_timer.dart';

class Case extends StatefulWidget {
  const Case({super.key});

  @override
  State<Case> createState() => _CaseState();
}

class _CaseState extends State<Case> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const BottomBar(selectedIndex: 0),
          ),
        );
        return false;
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).primaryColor,
        body: SafeArea(
          child: Dismissible(
            key: UniqueKey(),
            direction: DismissDirection.horizontal,
            onDismissed: (DismissDirection direction) {
              if (direction == DismissDirection.endToStart) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BottomBar(selectedIndex: 2),
                  ),
                );
              } else if (direction == DismissDirection.startToEnd) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BottomBar(selectedIndex: 0),
                  ),
                );
              }
            },
            child: Column(
              children: [
                const CountdownTimerWidget(),
                Expanded(
                  child: ListView(
                    children: [
                      Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: width * (8 / 360),
                          vertical: width * (16 / 360),
                        ),
                        child: Row(
                          children: [
                            Image.asset(
                              './assets/splash.png',
                              width: width * (90 / 360),
                            ),
                            SizedBox(width: width * (24 / 360)),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.check_box,
                                      color: Colors.green,
                                      size: width * (24 / 360),
                                    ),
                                    Text(
                                      'VALID VOTE',
                                      style: GoogleFonts.dmSans(
                                        fontStyle: FontStyle.normal,
                                        fontWeight: FontWeight.w700,
                                        fontSize: width * (16 / 360),
                                        height: 1.2,
                                        color: const Color(0xFF062347),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: width * (8 / 360)),
                                SizedBox(
                                  width: width * (211 / 360),
                                  child: Text(
                                    'This vote is valid. Your finger print is within the designated voting box on the ballot paper.',
                                    style: GoogleFonts.dmSans(
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: width * (12 / 360),
                                      height: 1.4,
                                      color: const Color(0xFF062347),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: width * (25 / 360)),

                      // second container
                      Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: width * (8 / 360),
                        ),
                        child: Row(
                          children: [
                            Image.asset(
                              './assets/left1.png',
                              width: width * (90 / 360),
                            ),
                            SizedBox(width: width * (24 / 360)),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.check_box,
                                      color: Colors.red,
                                      size: width * (24 / 360),
                                    ),
                                    Text(
                                      'INVALID VOTE',
                                      style: GoogleFonts.dmSans(
                                        fontStyle: FontStyle.normal,
                                        fontWeight: FontWeight.w700,
                                        fontSize: width * (16 / 360),
                                        height: 1.2,
                                        color: const Color(0xFF062347),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: width * (8 / 360)),
                                SizedBox(
                                  width: width * (211 / 360),
                                  child: Text(
                                    'This vote is invalid. Your finger print strays outside the designated voting box on the ballot paper.',
                                    style: GoogleFonts.dmSans(
                                      fontWeight: FontWeight.w400,
                                      fontStyle: FontStyle.normal,
                                      fontSize: width * (12 / 360),
                                      height: 1.4,
                                      color: const Color(0xFF062347),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

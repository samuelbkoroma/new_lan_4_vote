import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/widgets.dart';

class Reference extends StatelessWidget {
  const Reference({super.key});

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const BottomBar(
              selectedIndex: 0,
            ),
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
              if (direction == DismissDirection.startToEnd) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BottomBar(
                      selectedIndex: 1,
                    ),
                  ),
                );
              } else if (direction == DismissDirection.endToStart) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BottomBar(
                      selectedIndex: 0,
                    ),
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
                      //first
                      Padding(
                        padding: EdgeInsets.only(
                            left: w * (16 / 360),
                            right: w * (16 / 360),
                            top: w * (16 / 360)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.check_box,
                                      color: Colors.red,
                                      size: w * (24 / 360),
                                    ),
                                    Text(
                                      'ERROR: TOP',
                                      style: GoogleFonts.dmSans(
                                        fontWeight: FontWeight.w700,
                                        fontSize: w * (16 / 360),
                                        height: 1.25,
                                        color: const Color(0xFF062347),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: w * (8 / 360)),
                                Row(
                                  //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    SizedBox(
                                      width: w * (211 / 360),
                                      child: Text(
                                        'This vote is invalid. Your finger print strays outside the top of the designated voting box on the ballot paper',
                                        style: GoogleFonts.dmSans(
                                          fontWeight: FontWeight.w400,
                                          fontSize: w * (12 / 360),
                                          height: 1.4,
                                          color: const Color(0xFF062347),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: w * (90 / 360),
                                  height: w * (120 / 360),
                                  child: Image.asset('./assets/up.png'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
//second
                      Padding(
                        padding: EdgeInsets.only(
                            left: w * (16 / 360),
                            right: w * (16 / 360),
                            top: w * (16 / 360)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.check_box,
                                      color: Colors.red,
                                      size: w * (24 / 360),
                                    ),
                                    Text(
                                      'ERROR: RIGHT',
                                      style: GoogleFonts.dmSans(
                                        fontWeight: FontWeight.w700,
                                        fontSize: w * (16 / 360),
                                        height: 1.25,
                                        color: const Color(0xFF062347),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: w * (8 / 360)),
                                Row(
                                  //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    SizedBox(
                                      width: w * (211 / 360),
                                      child: Text(
                                        'This vote is invalid. Your finger print strays outside the right of the designated voting box on the ballot paper',
                                        style: GoogleFonts.dmSans(
                                          fontWeight: FontWeight.w400,
                                          fontSize: w * (12 / 360),
                                          height: 1.4,
                                          color: const Color(0xFF062347),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: w * (90 / 360),
                                  height: w * (120 / 360),
                                  child: Image.asset('./assets/rights.png'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.only(
                            left: w * (16 / 360),
                            right: w * (16 / 360),
                            top: w * (16 / 360)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.check_box,
                                      color: Colors.red,
                                      size: w * (24 / 360),
                                    ),
                                    Text(
                                      'ERROR: LEFT',
                                      style: GoogleFonts.dmSans(
                                        fontWeight: FontWeight.w700,
                                        fontSize: w * (16 / 360),
                                        height: 1.25,
                                        color: const Color(0xFF062347),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: w * (8 / 360)),
                                Row(
                                  //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    SizedBox(
                                      width: w * (211 / 360),
                                      child: Text(
                                        'This vote is invalid. Your finger print strays outside the left of the designated voting box on the ballot paper',
                                        style: GoogleFonts.dmSans(
                                          fontWeight: FontWeight.w400,
                                          fontSize: w * (12 / 360),
                                          height: 1.4,
                                          color: const Color(0xFF062347),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: w * (90 / 360),
                                  height: w * (120 / 360),
                                  child: Image.asset('./assets/err-four.png'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.only(
                            left: w * (16 / 360),
                            right: w * (16 / 360),
                            top: w * (16 / 360)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.check_box,
                                      color: Colors.red,
                                      size: w * (24 / 360),
                                    ),
                                    Text(
                                      'ERROR: BOTTOM',
                                      style: GoogleFonts.dmSans(
                                        fontWeight: FontWeight.w700,
                                        fontSize: w * (16 / 360),
                                        height: 1.25,
                                        color: const Color(0xFF062347),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: w * (8 / 360)),
                                Row(
                                  //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    SizedBox(
                                      width: w * (211 / 360),
                                      child: Text(
                                        'This vote is invalid. Your finger print strays outside the bottom of the designated voting box on the ballot paper',
                                        style: GoogleFonts.dmSans(
                                          fontWeight: FontWeight.w400,
                                          fontSize: w * (12 / 360),
                                          height: 1.4,
                                          color: const Color(0xFF062347),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: w * (90 / 360),
                                  height: w * (120 / 360),
                                  child: Image.asset('./assets/down.png'),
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

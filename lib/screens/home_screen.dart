import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lan4vote/widgets/bottom_nav.dart';
import 'package:lan4vote/widgets/count_down_timer.dart';

class Candidate {
  final String candidateImage;
  final String name;
  final String partySymbol;

  Candidate({
    required this.name,
    required this.partySymbol,
    required this.candidateImage,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Candidate> candidates = [
    Candidate(
      name: "Samura\nMatthew\nWilson\nKamara",
      partySymbol: "assets/apc.png",
      candidateImage: "assets/samura_kamara.png",
    ),
    Candidate(
      name: "Julius\nMaada\nBio",
      partySymbol: "assets/slpp.png",
      candidateImage: "assets/maada_bio.png",
    ),
    Candidate(
      name: "Charles\nFrancis\nMargai",
      partySymbol: "assets/pmdc.png",
      candidateImage: "assets/charles_margai.png",
    ),
    Candidate(
      name: "Abdulahi\nDougakoro\nSaccoh",
      partySymbol: "assets/rufp.png",
      candidateImage: "assets/abdulahi_dougakoro_saccoh.png",
    ),
    Candidate(
      name: "Beresford\nVictor\nWilliams",
      partySymbol: "assets/renip.png",
      candidateImage: "assets/beresford_victor_williams.png",
    ),
    Candidate(
      name: "Mohamed\nChernor\nBah",
      partySymbol: "assets/nda.png",
      candidateImage: "assets/mohamed_chernor_bah.png",
    ),
    Candidate(
      name: "Iye\nKakay",
      partySymbol: "assets/adp.png",
      candidateImage: "assets/iye_kakay.png",
    ),
    Candidate(
      name: "Jonathan\nPatrick\nSandy",
      partySymbol: "assets/nurp.png",
      candidateImage: "assets/jonathan_patrick_sandy.png",
    ),
    Candidate(
      name: "Mohamed\nJonjo",
      partySymbol: "assets/cdp.png",
      candidateImage: "assets/mohamed_jonjo.png",
    ),
    Candidate(
      name: "Nabieu\nMusa\nKamara",
      partySymbol: "assets/plp.png",
      candidateImage: "assets/nabieu_musa_kamara.png",
    ),
    Candidate(
      name: "Prince\nCoker",
      partySymbol: "assets/pdp.png",
      candidateImage: "assets/prince_coker.png",
    ),
    Candidate(
      name: "Mohamed\nSowah\n-\nTuray",
      partySymbol: "assets/udm.png",
      candidateImage: "assets/mohamed_sowah_turay.png",
    ),
    Candidate(
      name: "Saa\nHenry\nKabuta",
      partySymbol: "assets/unpp.png",
      candidateImage: "assets/saa_henry_kabuta.png",
    ),
  ];

  Set<int> selectedIndex = {};
  bool isButtonVisible = false;
  Object? get index => null;
  bool isImageVisible = false;
  Alignment imageAlignment = Alignment.center;
  bool outOfBound = false;
  Map<int, Alignment> imageAlignments = {};
  ScrollController scrollController = ScrollController();

  void toggleImageVisibility() {
    setState(() {
      isImageVisible = !isImageVisible;
    });
  }

  void _setImageAlignment(Offset localPosition, int index) {
    final z = MediaQuery.of(context).size.width * 0.06;
    final w = MediaQuery.of(context).size.width * 0.19;
    final x = localPosition.dx;
    final y = localPosition.dy;
    final double scrollPosition = scrollController.offset;
    Alignment alignment;

    if (x < z) {
      // Touch on the left border
      alignment = Alignment.centerLeft + const FractionalOffset(-2, 0.5);
      outOfBound = true;
    } else if (x > w) {
      // Touch on the right border
      alignment = Alignment.centerRight - const FractionalOffset(-2, 0.5);
      outOfBound = true;
    } else if (y < z) {
      // Touch on the top border
      alignment = Alignment.topCenter + const FractionalOffset(0.5, -4);
      outOfBound = true;
    } else if (y > w) {
      // Touch on the bottom border
      alignment = Alignment.bottomCenter - const FractionalOffset(0.5, -4);
      outOfBound = true;
    } else {
      // Inside the box
      alignment = Alignment.center;
      outOfBound = false;
    }
    setState(() {
      imageAlignments[index] = alignment;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      scrollController.animateTo(
        scrollPosition,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double boxSize = screenWidth * 0.25;
    double imageSize = screenWidth * 0.2;

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return Scaffold(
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
                  builder: (context) => const BottomBar(selectedIndex: 1),
                ),
              );
            } else if (direction == DismissDirection.startToEnd) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const BottomBar(selectedIndex: 2),
                ),
              );
            }
          },
          child: Column(
            children: [
              const CountdownTimerWidget(),
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  scrollDirection: Axis.vertical,
                  physics: const BouncingScrollPhysics(),
                  itemCount: candidates.length,
                  itemBuilder: (BuildContext context, int index) {
                    bool isGestureDisabled = selectedIndex.contains(index);
                    return Padding(
                      padding: EdgeInsets.only(
                        left: screenWidth * 0.045,
                        right: screenWidth * 0.045,
                        top: screenWidth * 0.045,
                      ),
                      child: Container(
                        width: screenWidth * 0.90,
                        height: screenWidth * 0.35,
                        padding: EdgeInsets.symmetric(
                          vertical: screenWidth * 0.06,
                          horizontal: screenWidth * 0.03,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xffffffff),
                          border: Border.all(
                            color: const Color(0xffd0d3d6),
                            width: 0.5,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: screenWidth * 0.2,
                              height: screenWidth * 0.2,
                              child: Image.asset(
                                candidates[index].candidateImage,
                                fit: BoxFit.fitWidth,
                              ),
                            ),
                            Expanded(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        width: screenWidth * 0.225,
                                        child: Text(
                                          candidates[index].name,
                                          style: GoogleFonts.dmSans(
                                            fontWeight: FontWeight.w700,
                                            fontSize: screenWidth * 0.03,
                                            height: 1.33,
                                            color: const Color(0xff062347),
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    width: screenWidth * 0.10,
                                    height: screenWidth * 0.10,
                                    child: Image.asset(
                                      candidates[index].partySymbol,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            GestureDetector(
                              behavior: HitTestBehavior.translucent,
                              onTapUp: (TapUpDetails details) {
                                if (isGestureDisabled) return;
                                setState(() {
                                  _setImageAlignment(
                                    details.localPosition,
                                    index,
                                  );
                                  if (!selectedIndex.contains(index)) {
                                    selectedIndex.add(index);
                                  }
                                  if (selectedIndex.isNotEmpty) {
                                    isButtonVisible = true;
                                    isImageVisible = true;
                                  } else {
                                    isButtonVisible = false;
                                    isImageVisible = false;
                                  }
                                });
                              },
                              child: Container(
                                width: boxSize,
                                height: boxSize,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: const Color(0xff86878a),
                                    width: 1.5,
                                  ),
                                ),
                                child: Stack(
                                  children: [
                                    if (isImageVisible &&
                                        selectedIndex.contains(index))
                                      Align(
                                        alignment:
                                            imageAlignments[index] ??
                                            Alignment.center,
                                        child: Image.asset(
                                          "assets/finger_print.png",
                                          width: imageSize,
                                          height: imageSize,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: isButtonVisible
          ? SizedBox(
              width: screenWidth * 0.375,
              height: screenWidth * 0.135,
              child: FloatingActionButton.extended(
                onPressed: () {
                  if (selectedIndex.length > 1) {
                    _showInvalidVoteMultipleDialog(
                      "You cannot vote for more than one candidate",
                    );
                  } else if (outOfBound == true) {
                    _showInvalidVoteDialog(
                      "You placed your finger out of bounds.\n\nSee error type on Reference Page.\n\nGet voting guide on Case Page",
                    );
                  } else {
                    _showValidVoteDialog("Thank you for voting!");
                  }
                },
                label: Text(
                  'Vote',
                  style: GoogleFonts.dmSans(
                    fontWeight: FontWeight.w500,
                    fontSize: screenWidth * 0.05,
                    height: 1.11,
                    color: const Color(0xff000000),
                  ),
                  textAlign: TextAlign.center,
                ),
                backgroundColor: const Color(0xffffffff),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                  side: BorderSide(
                    color: const Color(0xff000000).withOpacity(0.7),
                    width: 0.5,
                  ),
                ),
              ),
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  void _showValidVoteDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: IntrinsicHeight(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        "Valid Vote",
                        style: GoogleFonts.dmSans(
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                          height: 1.33,
                          color: const Color(0xff062347),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        message,
                        style: GoogleFonts.dmSans(
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                          height: 1.33,
                          color: const Color(0xff062347),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Image.asset(
                        'assets/correct.png',
                        width: 100,
                        height: 100,
                        // Adjust the width and height as per your requirements
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => const BottomBar(selectedIndex: 0),
                      ),
                    );
                  },
                  child: const Text("OK"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showInvalidVoteMultipleDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: IntrinsicHeight(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        "Invalid Vote",
                        style: GoogleFonts.dmSans(
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                          height: 1.33,
                          color: const Color(0xff062347),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        message,
                        style: GoogleFonts.dmSans(
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                          height: 1.33,
                          color: const Color(0xff062347),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Image.asset(
                        'assets/wrong.png',
                        width: 100,
                        height: 100,
                        // Adjust the width and height as per your requirements
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => const BottomBar(selectedIndex: 0),
                      ),
                    );
                  },
                  child: const Text("OK"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showInvalidVoteDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: IntrinsicHeight(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        "Invalid Vote",
                        style: GoogleFonts.dmSans(
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                          height: 1.33,
                          color: const Color(0xff062347),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        message,
                        style: GoogleFonts.dmSans(
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                          height: 1.33,
                          color: const Color(0xff062347),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Image.asset(
                        'assets/rights.png',
                        width: 100,
                        height: 100,
                        // Adjust the width and height as per your requirements
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (_) => const BottomBar(selectedIndex: 0),
                          ),
                        );
                      },
                      child: const Text("OK"),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (BuildContext context) =>
                                const BottomBar(selectedIndex: 2),
                          ),
                        );
                      },
                      child: const Text("Reference"),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (BuildContext context) =>
                                const BottomBar(selectedIndex: 1),
                          ),
                        );
                      },
                      child: const Text("Case"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

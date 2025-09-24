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
      name: "Mohamed\nOmodu\nKamara",
      partySymbol: "assets/apc.png",
      candidateImage: "assets/jagaban.png",
    ),
    Candidate(
      name: "Candidate",
      partySymbol: "assets/slpp.png",
      candidateImage: "assets/user.png",
    ),
    Candidate(
      name: "Candidate",
      partySymbol: "assets/pmdc.png",
      candidateImage: "assets/user.png",
    ),
    Candidate(
      name: "Candidate",
      partySymbol: "assets/rufp.png",
      candidateImage: "assets/user.png",
    ),
    Candidate(
      name: "Candidate",
      partySymbol: "assets/renip.png",
      candidateImage: "assets/user.png",
    ),
    Candidate(
      name: "Candidate",
      partySymbol: "assets/nda.png",
      candidateImage: "assets/user.png",
    ),
    Candidate(
      name: "Candidate",
      partySymbol: "assets/adp.png",
      candidateImage: "assets/user.png",
    ),
    Candidate(
      name: "Candidate",
      partySymbol: "assets/nurp.png",
      candidateImage: "assets/user.png",
    ),
  ];

  Set<int> selectedIndex = {};
  bool isButtonVisible = false;
  Object? get index => null;
  bool isImageVisible = false;
  Alignment imageAlignment = Alignment.center;
  bool outOfBound = false;
  Map<int, Alignment> imageAlignments = {};
  Map<int, bool> isOutOfBounds = {}; // Track out of bounds per candidate
  ScrollController scrollController = ScrollController();

  void toggleImageVisibility() {
    setState(() {
      isImageVisible = !isImageVisible;
    });
  }

  void _setImageAlignment(
    Offset localPosition,
    int index,
    bool isVotingBox,
    Offset? globalPosition,
  ) {
    final z = MediaQuery.of(context).size.width * 0.06;
    final w = MediaQuery.of(context).size.width * 0.19;
    final x = localPosition.dx;
    final y = localPosition.dy;
    final double scrollPosition = scrollController.offset;
    Alignment alignment;
    bool currentOutOfBound = false;

    if (isVotingBox) {
      // Original logic for voting box
      if (x < z) {
        alignment = Alignment.centerLeft + const FractionalOffset(-2, 0.5);
        currentOutOfBound = true;
      } else if (x > w) {
        alignment = Alignment.centerRight - const FractionalOffset(-2, 0.5);
        currentOutOfBound = true;
      } else if (y < z) {
        alignment = Alignment.topCenter + const FractionalOffset(0.5, -4);
        currentOutOfBound = true;
      } else if (y > w) {
        alignment = Alignment.bottomCenter - const FractionalOffset(0.5, -4);
        currentOutOfBound = true;
      } else {
        alignment = Alignment.center;
        currentOutOfBound = false;
      }
    } else {
      // For taps outside voting box - calculate position relative to entire container
      currentOutOfBound =
          true; // Always invalid when tapping outside voting box

      // Convert local position to alignment within the entire container
      double containerWidth = MediaQuery.of(context).size.width * 0.90;
      double containerHeight = MediaQuery.of(context).size.width * 0.35;

      // Calculate alignment based on tap position within the container
      double alignmentX =
          (localPosition.dx / containerWidth) * 2 -
          1; // Convert to -1 to 1 range
      double alignmentY =
          (localPosition.dy / containerHeight) * 2 -
          1; // Convert to -1 to 1 range

      // Clamp values to ensure they stay within reasonable bounds
      alignmentX = alignmentX.clamp(-1.0, 1.0);
      alignmentY = alignmentY.clamp(-1.0, 1.0);

      alignment = Alignment(alignmentX, alignmentY);
    }

    setState(() {
      imageAlignments[index] = alignment;
      isOutOfBounds[index] = currentOutOfBound;
      outOfBound = currentOutOfBound;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      scrollController.animateTo(
        scrollPosition,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  void _handleTap(TapUpDetails details, int index, bool isVotingBox) {
    bool isGestureDisabled = selectedIndex.contains(index);
    if (isGestureDisabled) return;

    setState(() {
      _setImageAlignment(
        details.localPosition,
        index,
        isVotingBox,
        details.globalPosition,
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
                      child: GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTapUp: (TapUpDetails details) {
                          _handleTap(details, index, false); // Not voting box
                        },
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
                          child: Stack(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  // Candidate Image - Tappable
                                  GestureDetector(
                                    behavior: HitTestBehavior.translucent,
                                    onTapUp: (TapUpDetails details) {
                                      _handleTap(details, index, false);
                                    },
                                    child: SizedBox(
                                      width: screenWidth * 0.2,
                                      height: screenWidth * 0.2,
                                      child: Image.asset(
                                        candidates[index].candidateImage,
                                        fit: BoxFit.fitWidth,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: GestureDetector(
                                      behavior: HitTestBehavior.translucent,
                                      onTapUp: (TapUpDetails details) {
                                        _handleTap(details, index, false);
                                      },
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              SizedBox(
                                                width: screenWidth * 0.225,
                                                child: Text(
                                                  candidates[index].name,
                                                  style: GoogleFonts.poppins(
                                                    fontWeight: FontWeight.w700,
                                                    fontSize:
                                                        screenWidth * 0.03,
                                                    height: 1.33,
                                                    color: const Color(
                                                      0xff062347,
                                                    ),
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
                                  ),
                                  // Voting Box - Only valid taps here
                                  GestureDetector(
                                    behavior: HitTestBehavior.translucent,
                                    onTapUp: (TapUpDetails details) {
                                      _handleTap(
                                        details,
                                        index,
                                        true,
                                      ); // Is voting box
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
                                              selectedIndex.contains(index) &&
                                              (isOutOfBounds[index] == false))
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
                              // Fingerprint overlay for invalid taps (outside voting box)
                              if (isImageVisible &&
                                  selectedIndex.contains(index) &&
                                  (isOutOfBounds[index] == true))
                                Positioned.fill(
                                  child: Align(
                                    alignment:
                                        imageAlignments[index] ??
                                        Alignment.center,
                                    child: Image.asset(
                                      "assets/finger_print.png",
                                      width: imageSize,
                                      height: imageSize,
                                    ),
                                  ),
                                ),
                            ],
                          ),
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
                  } else {
                    // Check if any selected candidate has invalid vote
                    bool hasInvalidVote = false;
                    for (int idx in selectedIndex) {
                      if (isOutOfBounds[idx] == true) {
                        hasInvalidVote = true;
                        break;
                      }
                    }

                    if (hasInvalidVote) {
                      _showInvalidVoteDialog(
                        "Invalid vote detected.\n\nYou tapped outside the voting box or placed your finger out of bounds.\n\nSee error type on Reference Page.\n\nGet voting guide on Case Page",
                      );
                    } else {
                      _showValidVoteDialog("Thank you for voting!");
                    }
                  }
                },
                label: Text(
                  'Vote',
                  style: GoogleFonts.poppins(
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
                        style: GoogleFonts.poppins(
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
                        style: GoogleFonts.poppins(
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
                        style: GoogleFonts.poppins(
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
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                          height: 1.33,
                          color: const Color(0xff062347),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Image.asset('assets/wrong.png', width: 100, height: 100),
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
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                          height: 1.33,
                          color: const Color(0xff062347),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        message,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                          height: 1.33,
                          color: const Color(0xff062347),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Image.asset('assets/rights.png', width: 100, height: 100),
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
                      child: Text("OK", style: GoogleFonts.poppins()),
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
                      child: Text("Reference", style: GoogleFonts.poppins()),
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
                      child: Text("Case", style: GoogleFonts.poppins()),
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

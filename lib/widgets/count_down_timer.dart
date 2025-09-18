import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CountdownTimerWidget extends StatefulWidget {
  const CountdownTimerWidget({super.key});

  @override
  CountdownTimerWidgetState createState() => CountdownTimerWidgetState();
}

class CountdownTimerWidgetState extends State<CountdownTimerWidget> {
  static const _endTime = '2028-06-24T00:00:00Z';
  late Timer _timer;
  late Duration _duration;

  @override
  void initState() {
    super.initState();
    _duration = DateTime.parse(_endTime).difference(DateTime.now());
    _timer = Timer.periodic(const Duration(seconds: 1), _updateTimer);
  }

  void _updateTimer(Timer timer) {
    setState(() {
      _duration = DateTime.parse(_endTime).difference(DateTime.now());
    });
    if (_duration.inSeconds <= 0) {
      _timer.cancel();
    }
  }

  String _twoDigits(int n) {
    if (n >= 10) return "$n";
    return "0$n";
  }

  @override
  Widget build(BuildContext context) {
    int days = _duration.inDays;
    int hours = _duration.inHours.remainder(24);
    int minutes = _duration.inMinutes.remainder(60);
    int seconds = _duration.inSeconds.remainder(60);
    double width = MediaQuery.of(context).size.width;

    return Container(
      color: const Color(0xffffffff),
      padding: EdgeInsets.symmetric(horizontal: width * 0.045),
      child: Container(
        constraints: BoxConstraints(minHeight: width * 0.38),
        decoration: const BoxDecoration(
          color: Color(0xffffffff),
          border: Border(
            top: BorderSide(color: Color(0xFFFFFFFF)),
            left: BorderSide(color: Color(0xFFFFFFFF)),
            right: BorderSide(color: Color(0xFFFFFFFF)),
            bottom: BorderSide(color: Color(0xffe4e7eb), width: 1),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Countdown to 2028\nELECTION",
              style: GoogleFonts.dmSans(
                fontWeight: FontWeight.w700,
                fontSize: width * 0.03,
                height: 1.33,
                color: const Color(0xff062347),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: width * 0.025),
            Container(
              width: width * 0.6,
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.04,
                vertical: width * 0.015,
              ),
              decoration: BoxDecoration(
                border: Border.all(
                  color: const Color(0xff153e73).withOpacity(0.2),
                  width: 1.5,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildCountdownItem(value: days.toString(), label: "DAYS"),
                  _buildVerticalSeparator(),
                  _buildCountdownItem(value: _twoDigits(hours), label: "HOURS"),
                  _buildVerticalSeparator(),
                  _buildCountdownItem(
                    value: _twoDigits(minutes),
                    label: "MINUTES",
                  ),
                  _buildVerticalSeparator(),
                  _buildCountdownItem(
                    value: _twoDigits(seconds),
                    label: "SECONDS",
                    color: const Color(0xffff0000),
                  ),
                ],
              ),
            ),
            SizedBox(height: width * 0.02),
            Align(
              alignment: Alignment.bottomCenter,
              child: Text(
                "VOTE!\nYour Voice Matters!",
                style: TextStyle(
                  fontFamily: 'DM Sans',
                  fontWeight: FontWeight.w700,
                  fontSize: width * 0.03,
                  height: 1.6,
                  color: const Color(0xff062347),
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCountdownItem({
    required String value,
    required String label,
    Color? color,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          value,
          style: GoogleFonts.dmSerifDisplay(
            fontWeight: FontWeight.w400,
            fontSize: MediaQuery.of(context).size.width * 0.065,
            height: 1.17,
            color: color ?? const Color(0xff062347),
          ),
          textAlign: TextAlign.center,
        ),
        Text(
          label,
          style: GoogleFonts.dmSans(
            fontWeight: FontWeight.w500,
            fontSize: MediaQuery.of(context).size.width * 0.02,
            height: 2,
            color: const Color(0xff062347),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildVerticalSeparator() {
    //double x = MediaQuery.of(context).size.width;
    return Container(height: 23, width: 1, color: const Color(0xffd0d3d6));
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
}

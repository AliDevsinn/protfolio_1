import 'package:auto_animated/auto_animated.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:protfolio/controller/clrs.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:protfolio/controller/portfolio_provider.dart';
import 'package:provider/provider.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PrtfolioScreenState();
}

class _PrtfolioScreenState extends State<PortfolioScreen> {
  // add a boolean to hold the state

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: (context.watch<PortfolioProvider>().isDarkMode)
          ? Clrs.bgClr
          : Clrs.bgClr2,
      body: AnimateIfVisibleWrapper(
        showItemInterval: Duration(milliseconds: 150),
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics()..decelerationRate.index,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30),
              Row(
                spacing: 10,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(
                    Icons.wb_sunny_outlined,
                    color: (context.watch<PortfolioProvider>().isDarkMode)
                        ? Clrs.grey
                        : Clrs.bgClr,
                    size: 25,
                  ),
                  FlutterSwitch(
                    width: 55,
                    height: 28,
                    valueFontSize: 12.0,
                    toggleSize: 25.0,
                    value: !context.watch<PortfolioProvider>().isDarkMode,
                    borderRadius: 30.0,
                    padding: 4.0,
                    activeColor: Clrs.green,
                    inactiveColor: Clrs.grey,
                    activeToggleColor: Clrs.bgClr,
                    inactiveToggleColor: Clrs.bgClr,
                    onToggle: (val) {
                      if (val) {
                        context.read<PortfolioProvider>().toggleTheme1();
                      } else {
                        context.read<PortfolioProvider>().toggleTheme();
                      }
                    },
                  ),
                  Icon(
                    Icons.dark_mode_outlined,
                    color: (context.watch<PortfolioProvider>().isDarkMode)
                        ? Clrs.grey
                        : Clrs.bgClr,
                    size: 25,
                  ),
                  SizedBox(width: 20),
                ],
              ),
              SizedBox(height: size.height * 0.2),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: size.width * 0.07),
                child: Row(
                  children: [
                    AnimateIfVisible(
                      key: Key('hello_text'),
                      builder:
                          (BuildContext context, Animation<double> animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: SlideTransition(
                                position: Tween<Offset>(
                                  begin: Offset(0, 0.1),
                                  end: Offset.zero,
                                ).animate(animation),
                                child: Text(
                                  "Hello!",
                                  style: TextStyle(
                                    fontSize: size.width * 0.031,
                                    color: Clrs.darkTextClr(context),
                                  ),
                                ),
                              ),
                            );
                          },
                    ),
                    SizedBox(width: 10),
                    AnimateIfVisible(
                      key: Key('wave_image'),
                      builder:
                          (BuildContext context, Animation<double> animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: SlideTransition(
                                position: Tween<Offset>(
                                  begin: Offset(0, 0.1),
                                  end: Offset.zero,
                                ).animate(animation),
                                child: Image.asset("assets/images/wave.png"),
                              ),
                            );
                          },
                    ),
                  ],
                ),
              ),
              SizedBox(height: size.height * 0.077),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: size.width * 0.07),
                child: SizedBox(
                  width: size.width * 0.51,

                  child: RichText(
                    softWrap: true,
                    textHeightBehavior: TextHeightBehavior(
                      applyHeightToFirstAscent: false,
                      applyHeightToLastDescent: false,
                    ),
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "I'm ",
                          style: TextStyle(
                            fontSize: size.width * 0.03,
                            color: Clrs.darkTextClr(context),
                            fontFamily: "apr",
                          ),
                        ),

                        TextSpan(
                          text: "Brittany Chiang, ",
                          style: TextStyle(
                            fontSize: size.width * 0.03,
                            // fontWeight: FontWeight.w900,
                            color: Clrs.darkTextClr(context),
                            fontFamily: "apb",
                          ),
                        ),
                        TextSpan(
                          text:
                              "a design-minded front-end software engineer focused on building beautiful interfaces & experiences",
                          style: TextStyle(
                            fontSize: size.width * 0.03,
                            color: Clrs.darkTextClr(context),
                            fontFamily: "apr",
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: size.height * 0.1),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: size.width * 0.07),
                child: Row(
                  children: [
                    Text(
                      "Get in touch",
                      style: TextStyle(
                        fontSize: size.width * 0.016,
                        color: Clrs.darkTextClr(context),
                        fontWeight: FontWeight.w600,
                        fontFamily: "apr",
                      ),
                    ),
                    SizedBox(width: 5),
                    Container(
                      margin: EdgeInsets.only(top: 6),
                      child: Image.asset(
                        "assets/images/this.png",
                        fit: BoxFit.fill,
                        height: size.height * 0.05,
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: Clrs.Blue, width: 3.0),
                        ),
                      ),
                      child: TextButton(
                        style: TextButton.styleFrom(
                          overlayColor: Clrs.Blue,
                          surfaceTintColor: Clrs.Blue,
                        ),
                        clipBehavior: Clip.hardEdge,
                        statesController: WidgetStatesController(),
                        onPressed: () {},
                        child: Text(
                          "brittany.chiang@gmail.com",
                          style: TextStyle(
                            fontSize: size.width * 0.016,
                            color: Clrs.darkTextClr(context),
                            fontFamily: "apr",

                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: size.height * 0.25),
              AnimateIfVisible(
                key: Key('background_section'),
                builder: (BuildContext context, Animation<double> animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: Offset(0, 0.1),
                        end: Offset.zero,
                      ).animate(animation),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 70,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            alignment: Alignment.topRight,
                            child: Text(
                              "BACKGROUND",
                              style: TextStyle(
                                color: Clrs.Blue,
                                fontSize: size.width * 0.013,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.5,
                                fontFamily: "apb",
                              ),
                            ),
                          ),
                          // SizedBox(width: 20),
                          Container(
                            width: size.width * 0.48,
                            child: Column(
                              children: [
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "I'm currently an Engineer at",
                                        style: TextStyle(
                                          color: Clrs.darkTextClr(context),
                                          fontFamily: "apr",
                                          fontSize: size.width * 0.012,
                                        ),
                                      ),
                                      TextSpan(
                                        text: " Upstatement. ",
                                        style: TextStyle(
                                          color: Clrs.darkTextClr(context),
                                          fontWeight: FontWeight.w600,
                                          fontFamily: "apb",
                                          fontSize: size.width * 0.012,
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            // open upstatement website
                                          },
                                      ),
                                      TextSpan(
                                        text:
                                            "building things for the web with some awesome people. I recently graduated from",
                                        style: TextStyle(
                                          color: Clrs.darkTextClr(context),
                                          fontSize: size.width * 0.012,
                                          fontFamily: "apr",
                                        ),
                                      ),
                                      TextSpan(
                                        text: " Northeastern University",
                                        style: TextStyle(
                                          color: Clrs.darkTextClr(context),
                                          fontWeight: FontWeight.w600,
                                          fontFamily: "apb",
                                          fontSize: size.width * 0.012,
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            // open northeastern website
                                          },
                                      ),
                                      TextSpan(
                                        text:
                                            "after completing three awesome six-month co-ops at",
                                        style: TextStyle(
                                          color: Clrs.darkTextClr(context),
                                          fontSize: size.width * 0.012,
                                          fontFamily: "apr",
                                        ),
                                      ),
                                      TextSpan(
                                        text: " MullenLowe U.S., Starry,",
                                        style: TextStyle(
                                          color: Clrs.darkTextClr(context),
                                          fontWeight: FontWeight.w600,
                                          fontSize: size.width * 0.012,
                                          fontFamily: "apb",
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            // open mullenlowe website
                                          },
                                      ),
                                      TextSpan(
                                        text: "and",
                                        style: TextStyle(
                                          color: Clrs.darkTextClr(context),
                                          fontSize: size.width * 0.012,
                                          fontFamily: "apr",
                                        ),
                                      ),
                                      TextSpan(
                                        text: " Apple Music.",
                                        style: TextStyle(
                                          color: Clrs.darkTextClr(context),
                                          fontWeight: FontWeight.w600,
                                          fontSize: size.width * 0.012,
                                          fontFamily: "apb",
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            // open apple music website
                                          },
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: size.height * 0.05),
                                RichText(
                                  text: TextSpan(
                                    text:
                                        "As a software engineer, I enjoy bridging the gap between engineering and design — combining my technical knowledge with my keen eye for design to create a beautiful product. My goal is to always build applications that are scalable and efficient under the hood while providing engaging, pixel-perfect user experiences.",
                                    style: TextStyle(
                                      fontSize: size.width * 0.012,
                                      color: Clrs.darkTextClr(context),
                                      fontFamily: "apr",
                                    ),
                                  ),
                                ),
                                SizedBox(height: size.height * 0.05),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                            "When I'm not in front of a computer screen",
                                        style: TextStyle(
                                          fontSize: size.width * 0.012,
                                          color: Clrs.darkTextClr(context),
                                          fontFamily: "apb",
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),

                                      TextSpan(
                                        text:
                                            ", I'm probably snowboarding, cruising around on my penny board, or crossing off another item on my bucket list.",
                                        style: TextStyle(
                                          fontSize: size.width * 0.012,
                                          color: Clrs.darkTextClr(context),
                                          fontFamily: "apr",
                                        ),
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
                  );
                },
              ),

              SizedBox(height: size.height * 0.3),
              AnimateIfVisible(
                key: Key('skills_section'),
                builder: (BuildContext context, Animation<double> animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: Offset(0, 0.1),
                        end: Offset.zero,
                      ).animate(animation),

                      child: Row(
                        spacing: 76,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            margin: EdgeInsets.only(left: size.width * 0.12),
                            alignment: Alignment.topRight,
                            child: Text(
                              "SKILLS",
                              style: TextStyle(
                                color: Clrs.Blue,
                                fontSize: size.width * 0.013,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.5,
                                fontFamily: "apb",
                              ),
                            ),
                          ),
                          Container(
                            width: size.width * 0.54,
                            child: Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "LANGUAGES",
                                      style: TextStyle(
                                        fontSize: size.width * 0.013,

                                        color: Clrs.darkTextClr(context),
                                        fontWeight: FontWeight.w700,
                                        fontFamily: "apb",
                                      ),
                                    ),
                                    Text(
                                      "JavaScript (ES6)",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "TypeScript",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "HTML",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "CSS/Sass",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "Python",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "SQL",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "R",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(width: size.width * 0.06),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "FRAMEWORKS",
                                      style: TextStyle(
                                        fontSize: size.width * 0.013,

                                        color: Clrs.darkTextClr(context),
                                        fontWeight: FontWeight.w700,
                                        fontFamily: "apb",
                                      ),
                                    ),
                                    Text(
                                      "Ember & Glimmer",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "React",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "Jekyll",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "Node",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "D3",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "Wordpress",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "Timber",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(width: size.width * 0.06),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "TOOLS",
                                      style: TextStyle(
                                        fontSize: size.width * 0.013,

                                        color: Clrs.darkTextClr(context),
                                        fontWeight: FontWeight.w700,
                                        fontFamily: "apb",
                                      ),
                                    ),
                                    Text(
                                      "Bash",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "Git & Github",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "Gulp & Grunt",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "Chrome DevTools",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "Postman",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "MongoDB",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),

                                    Text(
                                      "Firebase",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(width: size.width * 0.06),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "DESIGN",
                                      style: TextStyle(
                                        fontSize: size.width * 0.013,

                                        color: Clrs.darkTextClr(context),
                                        fontWeight: FontWeight.w700,
                                        fontFamily: "apb",
                                      ),
                                    ),
                                    Text(
                                      "Sketch",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "InDesign",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "InVision",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "Prototyping",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "Wireframing",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "User Testing",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                    Text(
                                      "Adobe Photoshop",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),

                                        fontSize: size.width * 0.011,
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
                  );
                },
              ),
              SizedBox(height: size.height * 0.28),
              AnimateIfVisible(
                key: Key('experience_section'),
                builder: (BuildContext context, Animation<double> animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: Offset(0, 0.1),
                        end: Offset.zero,
                      ).animate(animation),

                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 60,
                        children: [
                          Container(
                            margin: EdgeInsets.only(
                              left: size.width * 0.093,
                              top: size.height * 0.02,
                            ),
                            alignment: Alignment.topRight,
                            child: Text(
                              "EXPERIENCES",
                              style: TextStyle(
                                color: Clrs.Blue,
                                fontSize: size.width * 0.013,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.5,
                                fontFamily: "apb",
                              ),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(right: size.width * 0.05),
                            width: size.width * 0.527,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ListTile(
                                  title: RichText(
                                    text: TextSpan(
                                      text: "Upstatement",
                                      style: TextStyle(
                                        fontSize: size.width * 0.0125,
                                        color: Clrs.darkTextClr(context),
                                        fontWeight: FontWeight.w700,
                                        fontFamily: "apb",
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          // open upstatement website
                                        },
                                    ),
                                  ),
                                  subtitle: Text(
                                    "Engineer",
                                    style: TextStyle(
                                      fontSize: size.width * 0.011,
                                      color: Clrs.darkTextClr(context),
                                      fontFamily: "apr",
                                    ),
                                  ),
                                  trailing: Text(
                                    "May 2018 - Present",
                                    style: TextStyle(
                                      fontSize: size.width * 0.011,
                                      color: Clrs.darkTextClr(context),
                                      fontFamily: "inc",
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                SizedBox(height: size.height * 0.025),
                                ListTile(
                                  title: RichText(
                                    text: TextSpan(
                                      text: "Scout",
                                      style: TextStyle(
                                        fontSize: size.width * 0.012,
                                        color: Clrs.darkTextClr(context),
                                        fontWeight: FontWeight.w700,
                                        fontFamily: "apb",
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          // open upstatement website
                                        },
                                    ),
                                  ),
                                  subtitle: Text(
                                    "Studio Developer",
                                    style: TextStyle(
                                      fontSize: size.width * 0.011,
                                      color: Clrs.darkTextClr(context),
                                      fontFamily: "apr",
                                    ),
                                  ),
                                  trailing: Text(
                                    "Jan - June 2018",
                                    style: TextStyle(
                                      fontSize: size.width * 0.011,
                                      color: Clrs.darkTextClr(context),
                                      fontFamily: "inc",
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),

                                SizedBox(height: size.height * 0.025),
                                ListTile(
                                  title: RichText(
                                    text: TextSpan(
                                      text: "Apple Music",
                                      style: TextStyle(
                                        fontSize: size.width * 0.012,
                                        color: Clrs.darkTextClr(context),
                                        fontWeight: FontWeight.w700,
                                        fontFamily: "apb",
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          // open upstatement website
                                        },
                                    ),
                                  ),
                                  subtitle: Text(
                                    "UI Engineer Co-op",
                                    style: TextStyle(
                                      fontSize: size.width * 0.011,
                                      color: Clrs.darkTextClr(context),
                                      fontFamily: "apr",
                                    ),
                                  ),
                                  trailing: Text(
                                    "July - Dec 2017",
                                    style: TextStyle(
                                      fontSize: size.width * 0.011,
                                      color: Clrs.darkTextClr(context),
                                      fontFamily: "inc",
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                SizedBox(height: size.height * 0.025),
                                ListTile(
                                  title: RichText(
                                    text: TextSpan(
                                      text: "Starry",
                                      style: TextStyle(
                                        fontSize: size.width * 0.012,
                                        color: Clrs.darkTextClr(context),
                                        fontWeight: FontWeight.w700,
                                        fontFamily: "apb",
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          // open upstatement website
                                        },
                                    ),
                                  ),
                                  subtitle: Text(
                                    "Software Engineer Co-op",
                                    style: TextStyle(
                                      fontSize: size.width * 0.011,
                                      color: Clrs.darkTextClr(context),
                                      fontFamily: "apr",
                                    ),
                                  ),
                                  trailing: Text(
                                    "July - Dec 2016",
                                    style: TextStyle(
                                      fontSize: size.width * 0.011,
                                      color: Clrs.darkTextClr(context),
                                      fontFamily: "inc",
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),

                                SizedBox(height: size.height * 0.025),
                                ListTile(
                                  title: RichText(
                                    text: TextSpan(
                                      text: "Apple Music",
                                      style: TextStyle(
                                        fontSize: size.width * 0.012,
                                        color: Clrs.darkTextClr(context),
                                        fontWeight: FontWeight.w700,
                                        fontFamily: "apb",
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          // open upstatement website
                                        },
                                    ),
                                  ),
                                  subtitle: Text(
                                    "UI Engineer Co-op",
                                    style: TextStyle(
                                      fontSize: size.width * 0.011,
                                      color: Clrs.darkTextClr(context),
                                      fontFamily: "apr",
                                    ),
                                  ),
                                  trailing: Text(
                                    "July - Dec 2017",
                                    style: TextStyle(
                                      fontSize: size.width * 0.011,
                                      color: Clrs.darkTextClr(context),
                                      fontFamily: "inc",
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                SizedBox(height: size.height * 0.025),
                                ListTile(
                                  title: RichText(
                                    text: TextSpan(
                                      text: "Northeastern University",
                                      style: TextStyle(
                                        fontSize: size.width * 0.012,
                                        color: Clrs.darkTextClr(context),
                                        fontWeight: FontWeight.w700,
                                        fontFamily: "apb",
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          // open upstatement website
                                        },
                                    ),
                                  ),
                                  subtitle: Text(
                                    "HCI Teaching Assistant",
                                    style: TextStyle(
                                      fontSize: size.width * 0.011,
                                      color: Clrs.darkTextClr(context),
                                      fontFamily: "apr",
                                    ),
                                  ),
                                  trailing: Text(
                                    "Jan - May 2016",
                                    style: TextStyle(
                                      fontSize: size.width * 0.011,
                                      color: Clrs.darkTextClr(context),
                                      fontFamily: "inc",
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                SizedBox(height: size.height * 0.025),
                                ListTile(
                                  title: RichText(
                                    text: TextSpan(
                                      text: "NU Women in Tech",
                                      style: TextStyle(
                                        fontSize: size.width * 0.012,
                                        color: Clrs.darkTextClr(context),
                                        fontWeight: FontWeight.w700,
                                        fontFamily: "apb",
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          // open upstatement website
                                        },
                                    ),
                                  ),
                                  subtitle: Text(
                                    "President & Web Chair",
                                    style: TextStyle(
                                      fontSize: size.width * 0.011,
                                      color: Clrs.darkTextClr(context),
                                      fontFamily: "apr",
                                    ),
                                  ),
                                  trailing: Text(
                                    "Jan 2016 - May 2017",
                                    style: TextStyle(
                                      fontSize: size.width * 0.011,
                                      color: Clrs.darkTextClr(context),
                                      fontFamily: "inc",
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                SizedBox(height: size.height * 0.025),
                                ListTile(
                                  title: RichText(
                                    text: TextSpan(
                                      text: "MullenLowe U.S.",
                                      style: TextStyle(
                                        fontSize: size.width * 0.012,
                                        color: Clrs.darkTextClr(context),
                                        fontWeight: FontWeight.w700,
                                        fontFamily: "apb",
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          // open upstatement website
                                        },
                                    ),
                                  ),
                                  subtitle: Text(
                                    "Creative Technologist Co-op",
                                    style: TextStyle(
                                      fontSize: size.width * 0.011,
                                      color: Clrs.darkTextClr(context),
                                      fontFamily: "apr",
                                    ),
                                  ),
                                  trailing: Text(
                                    "July - Dec 2015",
                                    style: TextStyle(
                                      fontSize: size.width * 0.011,
                                      color: Clrs.darkTextClr(context),
                                      fontFamily: "inc",
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                SizedBox(height: size.height * 0.025),
                                ListTile(
                                  title: RichText(
                                    text: TextSpan(
                                      text: "Northeastern University",
                                      style: TextStyle(
                                        fontSize: size.width * 0.012,
                                        color: Clrs.darkTextClr(context),
                                        fontWeight: FontWeight.w700,
                                        fontFamily: "apb",
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          // open upstatement website
                                        },
                                    ),
                                  ),
                                  subtitle: Text(
                                    "HCI Research Assistant",
                                    style: TextStyle(
                                      fontSize: size.width * 0.011,
                                      color: Clrs.darkTextClr(context),
                                      fontFamily: "apr",
                                    ),
                                  ),
                                  trailing: Text(
                                    "Mar - May 2015",
                                    style: TextStyle(
                                      fontSize: size.width * 0.011,
                                      color: Clrs.darkTextClr(context),
                                      fontFamily: "inc",
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                SizedBox(height: size.height * 0.113),
                                Row(
                                  children: [
                                    SizedBox(width: 10),
                                    Text(
                                      "View My Resume",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),
                                        fontSize: size.width * 0.017,
                                        fontWeight: FontWeight.w700,

                                        fontFamily: "apb",
                                      ),
                                    ),
                                    SizedBox(width: 15),
                                    Icon(
                                      Icons.arrow_forward,
                                      color: Clrs.Blue,
                                      size: size.width * 0.021,
                                      weight: 100,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: size.height * 0.3),
              Column(
                children: [
                  AnimateIfVisible(
                    key: Key('featured_projects_section'),
                    builder: (BuildContext context, Animation<double> animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: Offset(0, 0.1),
                            end: Offset.zero,
                          ).animate(animation),

                          child: Row(
                            spacing: 10,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin: EdgeInsets.only(
                                  left: size.width * 0.093,
                                ),
                                alignment: Alignment.topRight,
                                child: Text(
                                  "FEATURED PROJECTS",
                                  style: TextStyle(
                                    color: Clrs.Blue,
                                    fontSize: size.width * 0.013,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1.5,
                                    fontFamily: "apb",
                                  ),
                                ),
                              ),
                              InkWell(
                                customBorder: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    70,
                                  ),
                                ),
                                hoverDuration: Duration(milliseconds: 200),
                                onTap: () {},
                                child: Container(
                                  width: size.width * 0.54,
                                  height: size.height * 0.6,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage("assets/images/bl.png"),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                width: size.width * 0.13,

                                alignment: Alignment.centerLeft,
                                child: Column(
                                  // mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 10),
                                    RichText(
                                      text: TextSpan(
                                        text: "blistabloc",

                                        style: TextStyle(
                                          color: Clrs.darkTextClr(context),
                                          fontSize: size.width * 0.013,
                                          fontFamily: "apb",
                                          fontWeight: FontWeight.w700,
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            // open blistabloc website
                                          },
                                      ),
                                    ),

                                    SizedBox(height: size.height * 0.01),
                                    Text(
                                      "Custom wordpress theme built with Timber and Woocommerce for blistabloc, the only reactive shoe insert that prevents blisters from forming.",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),
                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: size.height * 0.3),
                  AnimateIfVisible(
                    key: Key('project_2_section'),
                    builder: (BuildContext context, Animation<double> animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: Offset(0, 0.1),
                            end: Offset.zero,
                          ).animate(animation),

                          child: Row(
                            spacing: 10,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin: EdgeInsets.only(
                                  left: size.width * 0.23,
                                ),
                                alignment: Alignment.topRight,
                              ),
                              InkWell(
                                customBorder: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    70,
                                  ),
                                ),
                                hoverDuration: Duration(milliseconds: 200),
                                onTap: () {},
                                child: Container(
                                  width: size.width * 0.54,
                                  height: size.height * 0.6,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage("assets/images/mb.png"),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                width: size.width * 0.13,

                                alignment: Alignment.centerLeft,
                                child: Column(
                                  // mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 20),
                                    RichText(
                                      text: TextSpan(
                                        text: "ScreenTime 2.0",

                                        style: TextStyle(
                                          color: Clrs.darkTextClr(context),
                                          fontSize: size.width * 0.013,
                                          fontFamily: "apb",
                                          fontWeight: FontWeight.w700,
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            // open blistabloc website
                                          },
                                      ),
                                    ),

                                    SizedBox(height: size.height * 0.01),
                                    Text(
                                      "Starry Station feature that provided users with the ability to easily filter content, pause the internet, and even create custom rules for blocking apps like Facebook and Twitter right from their phones",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),
                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: size.height * 0.3),
                  AnimateIfVisible(
                    key: Key('project_3_section'),
                    builder: (BuildContext context, Animation<double> animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: Offset(0, 0.1),
                            end: Offset.zero,
                          ).animate(animation),
                          child: Row(
                            spacing: 10,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin: EdgeInsets.only(
                                  left: size.width * 0.23,
                                ),
                                alignment: Alignment.topRight,
                              ),
                              InkWell(
                                customBorder: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    70,
                                  ),
                                ),
                                hoverDuration: Duration(milliseconds: 200),
                                onTap: () {},
                                child: Container(
                                  width: size.width * 0.54,
                                  height: size.height * 0.6,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage("assets/images/in.png"),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                width: size.width * 0.13,

                                alignment: Alignment.centerLeft,
                                child: Column(
                                  // mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 20),
                                    RichText(
                                      text: TextSpan(
                                        text: "Interventions",

                                        style: TextStyle(
                                          color: Clrs.darkTextClr(context),
                                          fontSize: size.width * 0.013,
                                          fontFamily: "apb",
                                          fontWeight: FontWeight.w700,
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            // open blistabloc website
                                          },
                                      ),
                                    ),

                                    SizedBox(height: size.height * 0.01),
                                    Text(
                                      "Interactive marketing website for Northeastern's first annual student-led design conference, Interventions.",
                                      style: TextStyle(
                                        color: Clrs.darkTextClr(context),
                                        fontSize: size.width * 0.011,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
              SizedBox(height: size.height * 0.2),
              AnimateIfVisible(
                key: Key('other_projects_section'),
                builder: (BuildContext context, Animation<double> animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: Offset(0, 0.1),
                        end: Offset.zero,
                      ).animate(animation),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 80,
                        children: [
                          Container(
                            margin: EdgeInsets.only(left: size.width * 0.093),
                            alignment: Alignment.topRight,
                            child: Text(
                              "OTHER PROJECTS",
                              style: TextStyle(
                                color: Clrs.Blue,
                                fontSize: size.width * 0.013,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.5,
                                fontFamily: "apb",
                              ),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.only(right: size.width * 0.05),
                            width: size.width * 0.527,
                            child: Column(
                              spacing: size.height * 0.07,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: size.width * 0.5,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          RichText(
                                            text: TextSpan(
                                              text: "Surf Videos",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.0135,
                                                fontWeight: FontWeight.w800,
                                                fontFamily: "apb",
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {},
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Icon(
                                            Icons.arrow_forward,
                                            color: Clrs.Blue,
                                            size: size.width * 0.0175,
                                            weight: 100,
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "Small React project created during an interview process to browse and search surf videos via the YouTube API.",
                                        style: TextStyle(
                                          color: Clrs.darkTextClr(context),
                                          fontSize: size.width * 0.012,
                                          // fontWeight: FontWeight.w800,
                                          fontFamily: "apr",
                                        ),
                                      ),
                                      SizedBox(height: 25),
                                      Row(
                                        spacing: 10,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "React",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "JavaScript",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "React Router",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Axios",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "YouTube API",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: size.width * 0.5,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          RichText(
                                            text: TextSpan(
                                              text: "Halcyon Theme",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.0135,
                                                fontWeight: FontWeight.w800,
                                                fontFamily: "apb",
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {},
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Icon(
                                            Icons.arrow_forward,
                                            color: Clrs.Blue,
                                            size: size.width * 0.0175,
                                            weight: 100,
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 10),
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text:
                                                  "A minimal, dark theme for Sublime Text, Atom, VS Code, and more published to",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.012,
                                                // fontWeight: FontWeight.w800,
                                                fontFamily: "apr",
                                              ),
                                            ),
                                            TextSpan(
                                              text: "\nPackage Control",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.012,
                                                fontWeight: FontWeight.w800,
                                                fontFamily: "apb",
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {
                                                  // open Package Control website
                                                },
                                            ),
                                            TextSpan(
                                              text: ", Atom Package Manager,",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.012,
                                                fontWeight: FontWeight.w800,
                                                fontFamily: "apb",
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {
                                                  // open Atom Package Manager website
                                                },
                                            ),
                                            TextSpan(
                                              text:
                                                  " Visual Studio Marketplace,",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.012,
                                                fontWeight: FontWeight.w800,
                                                fontFamily: "apb",
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {
                                                  // open Atom Package Manager website
                                                },
                                            ),
                                            TextSpan(
                                              text: " and",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.012,
                                                fontWeight: FontWeight.w800,
                                                fontFamily: "apb",
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {
                                                  // open Atom Package Manager website
                                                },
                                            ),
                                            TextSpan(
                                              text: " NPM.",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.012,
                                                fontWeight: FontWeight.w800,
                                                fontFamily: "apb",
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {
                                                  // open Atom Package Manager website
                                                },
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 25),
                                      Row(
                                        spacing: 10,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Gatsby",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Sublime Text",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Atom",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "VS Code",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "iTerm2",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Hyper",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: size.width * 0.5,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          RichText(
                                            text: TextSpan(
                                              text: "myNEU Redesign",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.0135,
                                                fontWeight: FontWeight.w800,
                                                fontFamily: "apb",
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {},
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Icon(
                                            Icons.arrow_forward,
                                            color: Clrs.Blue,
                                            size: size.width * 0.0175,
                                            weight: 100,
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 10),
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text:
                                                  "myNEU student portal web prototype for my information science senior project. I conducted a study that aimed to answer the question of how myNEU can be improved to provide students at Northeastern with a better user experience. Informed by usability metrics gathered from user tests, I redesigned and developed a web prototype of myNEU.",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.012,
                                                // fontWeight: FontWeight.w800,
                                                fontFamily: "apr",
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 25),
                                      Row(
                                        spacing: 10,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Jekyll",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "HTML",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "SCSS",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "JavaScript",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: size.width * 0.5,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          RichText(
                                            text: TextSpan(
                                              text: "Lonely Planet DBMS",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.0135,
                                                fontWeight: FontWeight.w800,
                                                fontFamily: "apb",
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {},
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Icon(
                                            Icons.arrow_forward,
                                            color: Clrs.Blue,
                                            size: size.width * 0.0175,
                                            weight: 100,
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 10),
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text:
                                                  "Final project for my Database Design course at Northeastern. A simple web application that allows users to filter through a database containing Lonely Planet's",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.012,
                                                // fontWeight: FontWeight.w800,
                                                fontFamily: "apr",
                                              ),
                                            ),
                                            TextSpan(
                                              text:
                                                  "\nTop 500 Travel Destinations.",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.012,
                                                fontWeight: FontWeight.w800,
                                                fontFamily: "apb",
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {
                                                  // open Package Control website
                                                },
                                            ),
                                            TextSpan(
                                              text:
                                                  "Users are able to add themselves as visitors as well as leave reviews of the destinations.",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.012,
                                                // fontWeight: FontWeight.w800,
                                                fontFamily: "apr",
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {
                                                  // open Atom Package Manager website
                                                },
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 25),
                                      Row(
                                        spacing: 10,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Python",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "MySQL",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Flask",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "HTML",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "CSS",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "JavaScript",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: size.width * 0.5,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          RichText(
                                            text: TextSpan(
                                              text: "Weather Widget",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.0135,
                                                fontWeight: FontWeight.w800,
                                                fontFamily: "apb",
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {},
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Icon(
                                            Icons.arrow_forward,
                                            color: Clrs.Blue,
                                            size: size.width * 0.0175,
                                            weight: 100,
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 10),
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text:
                                                  "A simple weather app I made at HubSpot's Fall 2016 Web App Workshop with Node.js, Express, and Heroku. I used the OpenWeatherMap API to get weather and forecast data, and then used the current city's coordinates to create a map background that reflected the current city using the Google Maps API.",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.012,
                                                // fontWeight: FontWeight.w800,
                                                fontFamily: "apr",
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 25),
                                      Row(
                                        spacing: 10,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "JavaScript",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "CSS",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Node.js",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Express",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Heroku",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "OpenWeatherMap API",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Google Maps API",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: size.width * 0.5,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          RichText(
                                            text: TextSpan(
                                              text: "Crowd DJ",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.0135,
                                                fontWeight: FontWeight.w800,
                                                fontFamily: "apb",
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {},
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Icon(
                                            Icons.arrow_forward,
                                            color: Clrs.Blue,
                                            size: size.width * 0.0175,
                                            weight: 100,
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 10),
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text:
                                                  "A web app that allows people who are at a party or social gathering with a DJ to request songs via their smartphones. The web app allows people to see the currently playing song, request songs, upvote songs, and rate songs so the DJ can see how the crowd is feeling and act accordingly. In other words, Crowd DJ is essentially a crowdsourced music queue.",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.012,
                                                // fontWeight: FontWeight.w800,
                                                fontFamily: "apr",
                                              ),
                                            ),

                                            TextSpan(
                                              text:
                                                  "\n\n🏆 Won Best UI/UX Design at Hackbeanpot 2017 🏆",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.012,
                                                fontWeight: FontWeight.w800,
                                                fontFamily: "apb",
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {
                                                  // open Package Control website
                                                },
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 25),
                                      Row(
                                        spacing: 10,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "React",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Sass",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Firebase",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Spotify API",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: size.width * 0.5,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          RichText(
                                            text: TextSpan(
                                              text: "React Resume",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.0135,
                                                fontWeight: FontWeight.w800,
                                                fontFamily: "apb",
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {},
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Icon(
                                            Icons.arrow_forward,
                                            color: Clrs.Blue,
                                            size: size.width * 0.0175,
                                            weight: 100,
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 10),
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text:
                                                  "An online version of my 2016 resume I made for fun. I was interested in learning React.js, so I found this.",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.012,
                                                // fontWeight: FontWeight.w800,
                                                fontFamily: "apr",
                                              ),
                                            ),
                                            TextSpan(
                                              text: " simple tutorial",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.012,
                                                fontWeight: FontWeight.w800,
                                                fontFamily: "apb",
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {
                                                  // open Package Control website
                                                },
                                            ),
                                            TextSpan(
                                              text:
                                                  " and it kind of spun into this weekend project. I probably didn't need to use React at all, but hey, at least I learned a few things!",
                                              style: TextStyle(
                                                color: Clrs.darkTextClr(
                                                  context,
                                                ),
                                                fontSize: size.width * 0.012,
                                                // fontWeight: FontWeight.w800,
                                                fontFamily: "apr",
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 25),
                                      Row(
                                        spacing: 10,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "JavaScript",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "React",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Clrs.Blue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),

                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 4,
                                                vertical: 1,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "CSS",
                                                  style: TextStyle(
                                                    color: Clrs.Blue,
                                                    fontSize: size.width * 0.01,
                                                    fontFamily: "inc",
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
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
                  );
                },
              ),
              SizedBox(height: size.height * 0.3),
              Row(
                spacing: 25,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(width: size.width * 0.03),
                  Container(
                    width: size.width * 0.152,
                    height: size.height * 0.1,
                    child: Text(
                      "Designed & Developed by Brittany Chiang 2018",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Clrs.darkTextClr(context),
                        fontSize: size.width * 0.0118,
                        fontFamily: "apb",
                      ),
                    ),
                  ),
                  Spacer(),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      "EMAIL",
                      style: TextStyle(
                        color: (context.watch<PortfolioProvider>().isDarkMode)
                            ? Color(0xff444452)
                            : Clrs.Blue,
                        fontSize: size.width * 0.011,
                        fontFamily: "apb",
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      "TWITTER",
                      style: TextStyle(
                        color: (context.watch<PortfolioProvider>().isDarkMode)
                            ? Color(0xff444452)
                            : Clrs.Blue,
                        fontSize: size.width * 0.011,
                        fontFamily: "apb",
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      "INSTAGRAM",
                      style: TextStyle(
                        color: (context.watch<PortfolioProvider>().isDarkMode)
                            ? Color(0xff444452)
                            : Clrs.Blue,
                        fontSize: size.width * 0.011,
                        fontFamily: "apb",
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      "CODEPEN",
                      style: TextStyle(
                        color: (context.watch<PortfolioProvider>().isDarkMode)
                            ? Color(0xff444452)
                            : Clrs.Blue,
                        fontSize: size.width * 0.011,
                        fontFamily: "apb",
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      "GITHUB",
                      style: TextStyle(
                        color: (context.watch<PortfolioProvider>().isDarkMode)
                            ? Color(0xff444452)
                            : Clrs.Blue,
                        fontSize: size.width * 0.011,
                        fontFamily: "apb",
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      "LINKEDIN",
                      style: TextStyle(
                        color: (context.watch<PortfolioProvider>().isDarkMode)
                            ? Color(0xff444452)
                            : Clrs.Blue,
                        fontSize: size.width * 0.011,
                        fontFamily: "apb",
                      ),
                    ),
                  ),
                  SizedBox(width: size.width * 0.03),
                ],
              ),
              SizedBox(height: size.height * 0.1),
            ],
          ),
        ),
      ),
    );
  }
}

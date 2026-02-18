import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int count = 0;
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Project 1 – Counter App"),
          centerTitle: true,
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 700),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    // Dark Mode Toggle
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Dark Mode"),
                        Switch(
                          value: isDark,
                          onChanged: (value) {
                            setState(() {
                              isDark = value;
                            });
                          },
                        ),
                      ],
                    ),

                    SizedBox(height: 20),

                    Text(
                      "Current Count:",
                      style: TextStyle(fontSize: 22),
                    ),

                    SizedBox(height: 10),

                    // Animated Counter
                    AnimatedSwitcher(
                      duration: Duration(milliseconds: 300),
                      transitionBuilder: (child, animation) {
                        return FadeTransition(
                          opacity: animation,
                          child: child,
                        );
                      },
                      child: Text(
                        "$count",
                        key: ValueKey(count),
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    SizedBox(height: 30),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MyButton(
                          color: Colors.green,
                          icon: Icons.add,
                          text: "Increase",
                          onTap: () {
                            setState(() {
                              count++;
                            });
                          },
                        ),

                        SizedBox(width: 5),

                        MyButton(
                          color: Colors.red,
                          icon: Icons.remove,
                          text: "Decrease",
                          onTap: () {
                            setState(() {
                              if (count > 0) count--;
                            });
                          },
                        ),

                        SizedBox(width: 5),

                        MyButton(
                          color: Colors.blue,
                          icon: Icons.refresh,
                          text: "Reset",
                          onTap: () {
                            setState(() {
                              count = 0;
                            });
                          },
                        ),
                      ],
                    ),

                    SizedBox(height: 5),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MyButton extends StatefulWidget {
  final Color color;
  final IconData icon;
  final String text;
  final VoidCallback onTap;

  const MyButton({
    required this.color,
    required this.icon,
    required this.text,
    required this.onTap,
    super.key,
  });

  @override
  State<MyButton> createState() => _MyButtonState();
}

class _MyButtonState extends State<MyButton> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() {
          isPressed = true;
        });
      },
      onTapUp: (_) {
        setState(() {
          isPressed = false;
        });
      },
      onTapCancel: () {
        setState(() {
          isPressed = false;
        });
      },
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: isPressed ? 0.9 : 1.0,
        duration: Duration(milliseconds: 150),
        curve: Curves.easeOut,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: widget.color,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: widget.onTap,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.icon),
              SizedBox(width: 5),
              Text(widget.text),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_plante_faetter/screens/ai_chat_screen.dart';
import 'package:flutter_plante_faetter/screens/all_plants_overview.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showBubble = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(const Duration(milliseconds: 800));
      if (mounted) setState(() => _showBubble = true);
      await Future.delayed(const Duration(seconds: 5));
      if (mounted) setState(() => _showBubble = false);
    });
  }

  void _openChat() {
    setState(() => _showBubble = false);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => OllamaChatPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plante fætter'),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Speech bubble
          IgnorePointer(
            ignoring: !_showBubble,
            child: AnimatedSlide(
              offset: _showBubble ? Offset.zero : const Offset(0, 0.2),
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeOut,
              child: AnimatedOpacity(
                opacity: _showBubble ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 400),
                child: GestureDetector(
                  onTap: () => setState(() => _showBubble = false),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12, right: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2D5A27),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                        bottomLeft: Radius.circular(16),
                        bottomRight: Radius.circular(4),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: SizedBox(
                      width: 240,
                      child: Row(
                        mainAxisAlignment: .end,
                        crossAxisAlignment: .center,
                        children: [
                          Image.asset('assets/doktor.png', width: 40, height: 40,),
                          const Text(
                            '👋 Hi! I\'m your plant doctor.\nAsk me anything!',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13.5,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // FAB
          FloatingActionButton.extended(
            onPressed: _openChat,
            backgroundColor: const Color(0xFF3A7D44),
            icon: const Text('🌱', style: TextStyle(fontSize: 20)),
            label: const Text(
              'Plant Doctor',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: const AllPlantsOverview(),
    );
  }
}
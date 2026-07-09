import 'package:flutter/material.dart';

class WidgetPreviewScreen extends StatelessWidget {
  const WidgetPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.black, // Sleek black background for iOS preview feel
        appBar: AppBar(
          title: const Text('Widget Gallery', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.black,
          iconTheme: const IconThemeData(color: Colors.white),
          bottom: const TabBar(
            indicatorColor: Color(0xFF8B5CF6),
            labelColor: Colors.white,
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(text: 'Lock Screen'),
              Tab(text: 'Home Screen'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _LockScreenPreview(),
            _HomeScreenPreview(),
          ],
        ),
      ),
    );
  }
}

class _LockScreenPreview extends StatelessWidget {
  const _LockScreenPreview();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 300,
        height: 550,
        decoration: BoxDecoration(
          color: Colors.grey.shade900,
          borderRadius: BorderRadius.circular(40),
          border: Border.all(color: Colors.grey.shade800, width: 2),
        ),
        child: Column(
          children: [
            const SizedBox(height: 40),
            const Icon(Icons.lock, color: Colors.white, size: 24),
            const SizedBox(height: 8),
            const Text('9:41', style: TextStyle(fontSize: 64, fontWeight: FontWeight.w200, color: Colors.white, height: 1.0)),
            const Text('Wednesday, October 18', style: TextStyle(color: Colors.white70, fontSize: 16)),
            const SizedBox(height: 24),
            
            // Lock Screen Widgets Area
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Circular Widget (Cycle Day)
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        value: 14 / 28,
                        strokeWidth: 4,
                        color: const Color(0xFF8B5CF6),
                        backgroundColor: Colors.white.withOpacity(0.1),
                      ),
                      const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('DAY', style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold)),
                          Text('14', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold, height: 1.0)),
                        ],
                      )
                    ],
                  ),
                ),
                
                const SizedBox(width: 16),
                
                // Rectangular Widget (Countdown)
                Container(
                  height: 60,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.water_drop, color: Color(0xFFF43F5E), size: 14),
                          SizedBox(width: 4),
                          Text('PERIOD IN', style: TextStyle(fontSize: 10, color: Colors.white70, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      SizedBox(height: 2),
                      Text('14 Days', style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
            
            const Spacer(),
            
            // Bottom instructions
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Text(
                'These widgets will be available to add directly to your Lock Screen in a future update.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeScreenPreview extends StatelessWidget {
  const _HomeScreenPreview();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 300,
        height: 550,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(40),
          border: Border.all(color: Colors.grey.shade800, width: 2),
          image: const DecorationImage(
            image: NetworkImage('https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?q=80&w=2564&auto=format&fit=crop'),
            fit: BoxFit.cover,
            opacity: 0.6,
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 60),
            
            // Medium Widget (4x2)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                height: 140,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF8B5CF6), Color(0xFF4C1D95)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4)),
                  ],
                ),
                child: Row(
                  children: [
                    // Left Side: Cycle
                    Expanded(
                      flex: 1,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text('CYCLE DAY 14', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                            ),
                            const Spacer(),
                            const Text('Ovulation', style: TextStyle(color: Colors.white70, fontSize: 14)),
                            const Text('Today', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, height: 1.1)),
                          ],
                        ),
                      ),
                    ),
                    
                    // Divider
                    Container(width: 1, height: 100, color: Colors.white.withOpacity(0.2)),
                    
                    // Right Side: Water
                    Expanded(
                      flex: 1,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Row(
                              children: [
                                Icon(Icons.water_drop, color: Colors.lightBlueAccent, size: 16),
                                SizedBox(width: 4),
                                Text('WATER', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                              ],
                            ),
                            const Spacer(),
                            const Text('3 of 8', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                            const Text('Glasses', style: TextStyle(color: Colors.white70, fontSize: 12)),
                            const SizedBox(height: 8),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: const LinearProgressIndicator(
                                value: 3/8,
                                backgroundColor: Colors.white24,
                                color: Colors.lightBlueAccent,
                                minHeight: 6,
                              ),
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
            
            const Spacer(),
          ],
        ),
      ),
    );
  }
}

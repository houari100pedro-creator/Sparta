import 'package:flutter/material.dart';

void main() {
  runApp(const SpartaProApp());
}

class SpartaProApp extends StatelessWidget {
  const SpartaProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: MaterialApp(
        title: 'SPARTA PRO',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF17130F),
          primaryColor: const Color(0xFFD6A747),
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFFD6A747),
            secondary: Color(0xFF49301D),
            surface: Color(0xFF292119),
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF292119),
            foregroundColor: Color(0xFFD6A747),
          ),
        ),
        home: const MainScreen(),
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends StaticScreenState<MainScreen> {
  int _bottomIndex = 0;
  int _drawerIndex = 0;

  final List<String> _sections = [
    'الرئيسية',
    'المبيعات',
    'الصيانة',
    'المخزون',
    'العملاء',
    'الموردون',
    'الصندوق',
    'التقارير',
    'الإعدادات',
  ];

  final List<IconData> _icons = [
    Icons.dashboard,
    Icons.shopping_cart,
    Icons.build,
    Icons.inventory,
    Icons.people,
    Icons.local_shipping,
    Icons.attach_money,
    Icons.bar_chart,
    Icons.settings,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('SPARTA PRO - ${_sections[_drawerIndex]}',
            style: const TextStyle(color: Color(0xFFD6A747))),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('لا توجد تنبيهات جديدة')),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        backgroundColor: const Color(0xFF292119),
        child: ListView.builder(
          itemCount: _sections.length,
          itemBuilder: (context, index) {
            return ListTile(
              leading: Icon(_icons[index], color: const Color(0xFFD6A747)),
              title: Text(_sections[index],
                  style: const TextStyle(color: Colors.white)),
              selected: _drawerIndex == index,
              selectedTileColor: const Color(0xFF49301D),
              onTap: () {
                setState(() {
                  _drawerIndex = index;
                  _bottomIndex = index < 5 ? index : 0;
                });
                Navigator.pop(context);
              },
            );
          },
        ),
      ),
      body: _drawerIndex == 0 ? _buildDashboard() : _buildPlaceholderPage(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _bottomIndex < 5 ? _bottomIndex : 0,
        backgroundColor: const Color(0xFF292119),
        indicatorColor: const Color(0xFFD6A747).withValues(alpha: 0.2),
        onDestinationSelected: (int index) {
          setState(() {
            _bottomIndex = index;
            _drawerIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard), label: 'الرئيسية'),
          NavigationDestination(
              icon: Icon(Icons.shopping_cart), label: 'المبيعات'),
          NavigationDestination(icon: Icon(Icons.build), label: 'الصيانة'),
          NavigationDestination(
              icon: Icon(Icons.inventory), label: 'المخزون'),
          NavigationDestination(icon: Icon(Icons.people), label: 'العملاء'),
        ],
      ),
    );
  }

  Widget _buildDashboard() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        StatCard(
            title: 'إجمالي المبيعات', value: '1,250,500 دج', icon: Icons.insights),
        const SizedBox(height: 16),
        StatCard(
            title: 'الطلبات المعلقة',
            value: '14 طلب',
            icon: Icons.pending_actions),
      ],
    );
  }

  Widget _buildPlaceholderPage() {
    return Center(
      child: Text(
        'قسم: ${_sections[_drawerIndex]}\n(سيتم الربط مع قاعدة البيانات لاحقاً)',
        style: const TextStyle(color: Colors.white70, fontSize: 18),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const StatCard(
      {super.key,
      required this.title,
      required this.value,
      required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF292119),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFD6A747).withValues(alpha: 0.55),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, size: 40, color: const Color(0xFFD6A747)),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(color: Colors.white54, fontSize: 14)),
              Text(value,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }
}

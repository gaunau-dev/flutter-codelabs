import 'package:flt_codelab/app/components/profile_drawer.dart';
import 'package:flt_codelab/app/pages/profile_page.dart';
import 'package:flt_codelab/app/pages/schedule_page.dart';
import 'package:flt_codelab/app/presentation/components/app_button.dart';
import 'package:flt_codelab/app/presentation/core/constants.dart';
import 'package:flutter/material.dart';

import '../components/wrapped_avatar.dart';

class HomePage extends StatefulWidget {
  final void Function(ThemeMode mode)? onThemeChanged;

  const HomePage({super.key, required this.onThemeChanged});

  @override
  State<StatefulWidget> createState() {
    return _HomePageState();
  }
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    HomeContent(),
    SchedulePage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    void showModalBottomSheetExample() {
      showModalBottomSheet(
        showDragHandle: true,
        isScrollControlled: false,
        context: context,
        builder: (context) {
          return Container(
            padding: const EdgeInsets.all(16),
            child: const Center(child: Text('Hello from Bottom Sheet!')),
          );
        },
      );
    }

    return Scaffold(
      // extend body
      extendBody: true,
      extendBodyBehindAppBar: true,

      backgroundColor: colorScheme.surface,

      // app bar
      appBar: AppBar(
        centerTitle: true,
        leading: Builder(
          builder: (context) => IconButton(
            onPressed: () {
              showModalBottomSheetExample();
            },
            icon: const Icon(Icons.menu_rounded),
          ),
        ),
        actions: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colorScheme.onSurfaceVariant, width: 1),
            ),
            child: Text('PRO', style: TextStyle(fontSize: 10)),
          ),
          const SizedBox(width: 8),
          Builder(
            builder: (context) => GestureDetector(
              onTap: () => Scaffold.of(context).openEndDrawer(),
              child: const WrappedAvatar(
                avatarRadius: 18,
                assetImage: AssetImage('assets/images/avatar01.jpg'),
              ),
            ),
          ),
          const SizedBox(width: 16),
        ],
        primary: true,
        automaticallyImplyLeading: true,
        title: const Text(AppConstants.appTitle),
      ),

      // body
      body: _pages[_selectedIndex],

      // bottom navigation bar
      bottomNavigationBar: NavigationBar(
        destinations: const <Widget>[
          NavigationDestination(
            icon: Icon(Icons.home_max_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment),
            label: 'Schedule',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_circle),
            label: 'Profile',
          ),
        ],
        onDestinationSelected: (index) {
          // Xử lý sự kiện khi người dùng chọn một mục trong thanh điều hướng
          setState(() {
            _selectedIndex = index;
          });
        },
      ),

      endDrawer: const ProfileDrawer(),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: IndexedStack(
        index: 0,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            alignment: Alignment.center,
            child: AppButton(
              label: 'Go to Login',
              onPressed: () {
                Navigator.pushNamed(context, '/login');
              },
            ),
          ),
        ],
      ),
    );
  }
}

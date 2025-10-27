import 'package:flutter/material.dart';

class GeminiAccountScreen extends StatelessWidget {
  const GeminiAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: color.surfaceContainerHighest.withOpacity(0.3),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header giả lập
              _HeaderSection(),

              const SizedBox(height: 24),

              // Khối "Chuyển đổi tài khoản"
              _RoundedSection(
                child: ListTile(
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  title: const Text(
                    'Chuyển đổi tài khoản',
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  subtitle: Row(
                    children: const [
                      CircleAvatar(radius: 14, child: Icon(Icons.person)),
                      SizedBox(width: 4),
                      CircleAvatar(radius: 14, child: Icon(Icons.person)),
                      SizedBox(width: 4),
                      CircleAvatar(radius: 14, child: Icon(Icons.person)),
                      SizedBox(width: 8),
                      Text('+3'),
                      Icon(Icons.arrow_drop_down),
                    ],
                  ),
                  onTap: () {},
                ),
              ),

              const SizedBox(height: 24),

              // ExpansionTile kiểu "Tính năng khác của Gemini"
              _RoundedSection(
                child: Theme(
                  // remove default ExpansionTile splash highlight
                  data: Theme.of(context).copyWith(
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    dividerColor: Colors.transparent,
                    listTileTheme: ListTileThemeData(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                  child: ExpansionTile(
                    tilePadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    childrenPadding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    collapsedShape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    backgroundColor: color.surface, // khi mở
                    collapsedBackgroundColor:
                    color.surface, // khi đóng vẫn giống card
                    title: const Text(
                      'Tính năng khác của Gemini',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    children: [
                      const _SettingItem(
                        icon: Icons.workspace_premium_outlined,
                        title: 'Quản lý gói thuê bao',
                        trailingText: 'PRO',
                      ),
                      const _DividerInset(),
                      const _SettingItem(
                        icon: Icons.auto_awesome,
                        title: 'Nâng cấp lên Google AI Ultra',
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Nhóm danh sách còn lại
              _RoundedSection(
                child: Column(
                  children: const [
                    _SettingItem(
                      icon: Icons.history,
                      title: 'Hoạt động trên Các ứng dụng Gemini',
                    ),
                    _DividerInset(),
                    _SettingItem(
                      icon: Icons.account_circle_outlined,
                      title: 'Bối cảnh cá nhân',
                    ),
                    _DividerInset(),
                    _SettingItem(
                      icon: Icons.apps_outlined,
                      title: 'Ứng dụng',
                    ),
                    _DividerInset(),
                    _SettingItem(
                      icon: Icons.schedule_outlined,
                      title: 'Hành động theo lịch',
                    ),
                    _DividerInset(),
                    _SettingItem(
                      icon: Icons.shield_rounded,
                      title: 'Trung tâm trợ giúp về quyền riêng tư',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Align(
          alignment: Alignment.topRight,
          child: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () {},
          ),
        ),
        const Text(
          'gauanh07@gmail.com',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 12),
        Stack(
          children: [
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [
                    Colors.blue,
                    Colors.yellow,
                    Colors.green,
                  ],
                ),
              ),
              child: const CircleAvatar(
                radius: 36,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 34,
                  child: Icon(Icons.person, size: 36),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: FloatingActionButton.small(
                onPressed: () {},
                elevation: 0,
                child: const Icon(Icons.photo_camera_outlined, size: 18),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text(
          'Xin chào GIANG!',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton(
          style: OutlinedButton.styleFrom(
            shape: StadiumBorder(),
            padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
          onPressed: () {},
          child: const Text('Quản lý Tài khoản Google của bạn'),
        ),
      ],
    );
  }
}

class _RoundedSection extends StatelessWidget {
  final Widget child;
  const _RoundedSection({required this.child});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: color.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            blurRadius: 12,
            offset: const Offset(0, 4),
            color: Colors.black.withOpacity(0.05),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _SettingItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? trailingText;

  const _SettingItem({
    required this.icon,
    required this.title,
    this.trailingText,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return ListTile(
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: Icon(icon, color: color.onSurfaceVariant),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 16,
        ),
      ),
      trailing: trailingText != null
          ? Text(
        trailingText!,
        style: TextStyle(
          color: color.onSurfaceVariant,
          fontWeight: FontWeight.w500,
        ),
      )
          : null,
      onTap: () {},
    );
  }
}

class _DividerInset extends StatelessWidget {
  const _DividerInset();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(left: 56), // thụt sau icon
      child: Divider(height: 1),
    );
  }
}

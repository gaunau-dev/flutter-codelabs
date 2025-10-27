import 'package:flt_codelab/app/components/theme_segment_button.dart';
import 'package:flt_codelab/app/components/wrapped_avatar.dart';
import 'package:flt_codelab/app/config/theme_mode_notifier.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileDrawer extends StatelessWidget {
  const ProfileDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final fullWidth = MediaQuery.of(context).size.width;

    // final themeNotifier = context.watch<ThemeModeNotifier>();
    // final mode = themeNotifier.mode;
    final color = Theme.of(context).colorScheme;

    return Drawer(
      width: fullWidth,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Header
              Text('gaunau.dev@gmail.com'),

              const SizedBox(height: 8),

              const WrappedAvatar(
                avatarRadius: 48,
                assetImage: AssetImage('assets/images/avatar01.jpg'),
              ),

              const SizedBox(height: 8),
              Text(
                'Xin chào GIANG!',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.normal),
              ),

              const SizedBox(height: 16),

              Text('Chế độ hiện tại'),
              ThemeModeSegmentedButton(),

              // const SizedBox(height: 24),

              const Divider(color: Colors.grey, thickness: 0.1),

              // ExpansionTile kiểu "Tính năng khác của Gemini"
              _RoundedSection(
                borderRadius: 32,
                child: Theme(
                  data: Theme.of(context).copyWith(
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    dividerColor: Colors.transparent,
                    listTileTheme: ListTileThemeData(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(32),
                      ),
                    ),
                  ),
                  child: ExpansionTile(
                    tilePadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 0,
                    ),
                    childrenPadding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(32),
                    ),
                    collapsedShape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(32),
                    ),
                    backgroundColor: color.surface,
                    // khi mở
                    collapsedBackgroundColor: color.surface,
                    // khi đóng vẫn giống card
                    title: const Text(
                      'Tính năng khác của Gemini',
                      style: TextStyle(fontWeight: FontWeight.w600),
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

              // Danh sách menu
              const Divider(color: Colors.grey, thickness: 0.1),

              SizedBox(height: 8),

              // Nút logout
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                // crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Chính sách quyền riêng tư',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                  ),
                  Text(
                    '  •  ',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                  ),
                  Text(
                    'Điều khoản dịch vụ',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoundedSection extends StatelessWidget {
  final Widget child;
  final double borderRadius;

  const _RoundedSection({required this.child, required this.borderRadius});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: color.surface,
        borderRadius: BorderRadius.circular(borderRadius),
        // boxShadow: [
        //   BoxShadow(
        //     blurRadius: 0,
        //     offset: const Offset(0, 4),
        //     color: Colors.black.withOpacity(0.05),
        //   ),
        // ],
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
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
      leading: Icon(icon, color: color.onSurfaceVariant),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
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
      child: Divider(thickness: 0.2),
    );
  }
}

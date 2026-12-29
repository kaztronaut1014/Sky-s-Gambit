import 'package:flutter/material.dart';
import '../animations/animated_widgets.dart';
import '../animations/app_motion.dart';
import '../data/mock_ui_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';
import 'main_shell_screen.dart';
import 'onboarding_region_screen.dart';

class AuthScreen extends StatefulWidget {
  final ValueNotifier<ThemeMode>? themeNotifier;

  const AuthScreen({super.key, this.themeNotifier});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isRegister = false;
  bool _isLoading = false;
  final TextEditingController _emailCtrl =
      TextEditingController(text: MockUiData.currentUserEmail);
  final TextEditingController _passCtrl =
      TextEditingController(text: '••••••••');
  final TextEditingController _confirmCtrl =
      TextEditingController(text: '••••••••');

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => _isLoading = false);

    if (_isRegister) {
      Navigator.of(context).pushReplacement(
        AppPageRoute(
          builder: (_) => OnboardingRegionScreen(
            themeNotifier: widget.themeNotifier,
          ),
        ),
      );
    } else {
      Navigator.of(context).pushReplacement(
        AppPageRoute(
          builder: (_) => MainShellScreen(
            themeNotifier: widget.themeNotifier,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tài khoản'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          children: [
            const SizedBox(height: AppSpacing.sm),
            // App Logo with gentle floating motion
            Center(
              child: FloatingBob(
                distance: 5,
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: c.brandPrimary,
                    borderRadius: AppSpacing.brLg,
                    boxShadow: [
                      BoxShadow(
                        color: c.brandPrimary.withValues(alpha: 0.28),
                        blurRadius: 16,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.cloud_queue_rounded,
                    color: Colors.white,
                    size: 34,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              "Sky's Gambit",
              textAlign: TextAlign.center,
              style: AppTypography.h1(c.textPrimary),
            ),
            const SizedBox(height: 4),
            Text(
              'Dự đoán thời tiết & môi trường · TP.HCM',
              textAlign: TextAlign.center,
              style: AppTypography.body(c.textSecondary),
            ),
            const SizedBox(height: AppSpacing.xl),

            // Segmented Tab: Đăng nhập / Đăng ký
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: c.bgSurfaceAlt,
                borderRadius: AppSpacing.brMd,
                border: Border.all(color: c.borderDefault),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _AuthSegmentTab(
                      label: 'Đăng nhập',
                      selected: !_isRegister,
                      onTap: () => setState(() => _isRegister = false),
                    ),
                  ),
                  Expanded(
                    child: _AuthSegmentTab(
                      label: 'Đăng ký',
                      selected: _isRegister,
                      onTap: () => setState(() => _isRegister = true),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            AppTextField(
              label: 'Email',
              hintText: 'tan@email.com',
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: AppSpacing.md),

            AppTextField(
              label: 'Mật khẩu',
              hintText: 'Nhập mật khẩu',
              controller: _passCtrl,
              obscureText: true,
            ),

            AnimatedSize(
              duration: AppMotion.normal,
              curve: AppMotion.snappy,
              child: _isRegister
                  ? Column(
                      children: [
                        const SizedBox(height: AppSpacing.md),
                        AppTextField(
                          label: 'Xác nhận mật khẩu',
                          hintText: 'Nhập lại mật khẩu',
                          controller: _confirmCtrl,
                          obscureText: true,
                        ),
                      ],
                    )
                  : const SizedBox.shrink(),
            ),
            const SizedBox(height: AppSpacing.xl),

            PrimaryButton(
              label: _isRegister ? 'Tạo tài khoản (+1.000 điểm)' : 'Đăng nhập',
              isLoading: _isLoading,
              loadingLabel: 'Đang xác thực...',
              onPressed: _submit,
            ),
            const SizedBox(height: AppSpacing.xxl),

            // Free-to-Play compliance notice
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: c.brandSoft,
                borderRadius: AppSpacing.brMd,
                border: Border.all(
                  color: c.brandPrimary.withValues(alpha: 0.35),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Free-to-Play · Điểm ảo nội bộ',
                    style: AppTypography.labelBadge(c.brandPrimary)
                        .copyWith(fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Không quy đổi tiền thật, không chuyển nhượng điểm. Tặng 1.000 điểm khởi tạo ngay khi đăng ký.',
                    style: AppTypography.caption(c.textSecondary),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AuthSegmentTab extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _AuthSegmentTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return BounceTap(
      pressedScale: 0.95,
      haptic: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppSpacing.brSm,
        child: AnimatedContainer(
          duration: AppMotion.fast,
          curve: AppMotion.snappy,
          height: 38,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? c.bgSurface : Colors.transparent,
            borderRadius: AppSpacing.brSm,
          ),
          child: AnimatedDefaultTextStyle(
            duration: AppMotion.fast,
            style: AppTypography.bodyStrong(
              selected ? c.textPrimary : c.textSecondary,
            ),
            child: Text(label),
          ),
        ),
      ),
    );
  }
}

import 'package:campuslab/app/theme.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class ScanPage extends StatefulWidget {
  const ScanPage({super.key, required this.onSuccess});

  final VoidCallback onSuccess;

  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 10,
              left: 8,
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(
                  Icons.close_rounded,
                  color: Colors.white,
                  size: 30,
                ),
              ),
            ),
            const Positioned(
              top: 86,
              left: 24,
              right: 24,
              child: Column(
                children: [
                  Text(
                    '扫码签到',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '请将实验室门口二维码放入框内',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            Center(
              child: SizedBox(
                width: 250,
                height: 250,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white24),
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                    ),
                    ..._corners(),
                    AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        return Positioned(
                          top: 14 + 218 * _controller.value,
                          left: 18,
                          right: 18,
                          child: Container(
                            height: 2,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primary.withValues(
                                    alpha: 0.85,
                                  ),
                                  blurRadius: 18,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 40,
              right: 40,
              bottom: 58,
              child: PrimaryButton(
                label: '模拟识别成功',
                icon: Icons.check_circle_rounded,
                onPressed: () {
                  Navigator.of(context).pop();
                  widget.onSuccess();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _corners() {
    const color = Colors.white;
    return const [
      Positioned(
        top: 0,
        left: 0,
        child: _Corner(top: true, left: true, color: color),
      ),
      Positioned(
        top: 0,
        right: 0,
        child: _Corner(top: true, left: false, color: color),
      ),
      Positioned(
        bottom: 0,
        left: 0,
        child: _Corner(top: false, left: true, color: color),
      ),
      Positioned(
        bottom: 0,
        right: 0,
        child: _Corner(top: false, left: false, color: color),
      ),
    ];
  }
}

class _Corner extends StatelessWidget {
  const _Corner({required this.top, required this.left, required this.color});

  final bool top;
  final bool left;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 42,
      height: 42,
      child: CustomPaint(
        painter: _CornerPainter(top: top, left: left, color: color),
      ),
    );
  }
}

class _CornerPainter extends CustomPainter {
  const _CornerPainter({
    required this.top,
    required this.left,
    required this.color,
  });

  final bool top;
  final bool left;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    final x0 = left ? 0.0 : size.width;
    final x1 = left ? size.width * 0.65 : size.width * 0.35;
    final y0 = top ? 0.0 : size.height;
    final y1 = top ? size.height * 0.65 : size.height * 0.35;
    canvas.drawLine(Offset(x0, y0), Offset(x1, y0), paint);
    canvas.drawLine(Offset(x0, y0), Offset(x0, y1), paint);
  }

  @override
  bool shouldRepaint(covariant _CornerPainter oldDelegate) => false;
}

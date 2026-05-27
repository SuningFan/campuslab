import 'package:campuslab/app/theme.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class BookingSuccessPage extends StatefulWidget {
  const BookingSuccessPage({
    super.key,
    required this.labName,
    required this.onViewBookings,
    required this.onBackHome,
  });

  final String labName;
  final VoidCallback onViewBookings;
  final VoidCallback onBackHome;

  @override
  State<BookingSuccessPage> createState() => _BookingSuccessPageState();
}

class _BookingSuccessPageState extends State<BookingSuccessPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 520),
    )..forward();
    _scale = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(32, 32, 32, 28),
          child: Column(
            children: [
              const Spacer(),
              ScaleTransition(
                scale: _scale,
                child: Container(
                  width: 92,
                  height: 92,
                  decoration: const BoxDecoration(
                    color: AppColors.successBg,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    color: AppColors.success,
                    size: 58,
                  ),
                ),
              ),
              const SizedBox(height: 28),
              const Text(
                '预约申请已提交',
                style: TextStyle(
                  color: AppColors.ink1,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '您预约的「${widget.labName}」已进入教师审核流程，审核结果将通过消息通知。',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.ink3,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 28),
              SoftCard(
                child: Column(
                  children: const [
                    _MetaRow(label: '预约状态', value: '待审核'),
                    _MetaRow(label: '预计通知', value: '24 小时内'),
                    _MetaRow(label: '签到规则', value: '开始后 15 分钟内'),
                  ],
                ),
              ),
              const Spacer(),
              PrimaryButton(
                label: '查看我的预约',
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                  widget.onViewBookings();
                },
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.of(context).popUntil((route) => route.isFirst);
                    widget.onBackHome();
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.ink3,
                    side: const BorderSide(color: AppColors.line),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    textStyle: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  child: const Text('返回首页'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: AppColors.ink4, fontSize: 12),
          ),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.ink1,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

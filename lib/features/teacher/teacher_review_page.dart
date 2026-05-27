import 'package:campuslab/app/theme.dart';
import 'package:campuslab/data/mock_data.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

enum ReviewTab { pending, reviewed }

class TeacherReviewPage extends StatefulWidget {
  const TeacherReviewPage({
    super.key,
    required this.initialReviews,
    required this.onOpenMessages,
  });

  final List<TeacherReview> initialReviews;
  final VoidCallback onOpenMessages;

  @override
  State<TeacherReviewPage> createState() => TeacherReviewPageState();
}

class TeacherReviewPageState extends State<TeacherReviewPage> {
  late final List<TeacherReview> _pending;
  late final List<TeacherReview> _reviewed;
  ReviewTab _tab = ReviewTab.pending;

  @override
  void initState() {
    super.initState();
    _pending = widget.initialReviews
        .where((item) => item.status == ReviewStatus.pending)
        .toList();
    _reviewed = widget.initialReviews
        .where((item) => item.status != ReviewStatus.pending)
        .toList();
  }

  void showPending() {
    setState(() => _tab = ReviewTab.pending);
  }

  void _approve(TeacherReview review) {
    setState(() {
      _pending.removeWhere((item) => item.id == review.id);
      _reviewed.insert(
        0,
        _copyWith(review, status: ReviewStatus.approved, result: '已通过'),
      );
    });
    showAppToast(context, '已通过 ${review.studentName} 的预约');
  }

  void _reject(TeacherReview review, String reason) {
    setState(() {
      _pending.removeWhere((item) => item.id == review.id);
      _reviewed.insert(
        0,
        _copyWith(review, status: ReviewStatus.rejected, result: '已拒绝：$reason'),
      );
    });
    showAppToast(context, '已拒绝并通知学生');
  }

  TeacherReview _copyWith(
    TeacherReview review, {
    required ReviewStatus status,
    required String result,
  }) {
    return TeacherReview(
      id: review.id,
      studentName: review.studentName,
      studentId: review.studentId,
      college: review.college,
      major: review.major,
      lab: review.lab,
      time: review.time,
      purpose: review.purpose,
      submittedAt: '刚刚',
      avatarColor: review.avatarColor,
      status: status,
      result: result,
    );
  }

  @override
  Widget build(BuildContext context) {
    final current = _tab == ReviewTab.pending ? _pending : _reviewed;
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.fromLTRB(
              14,
              MediaQuery.paddingOf(context).top + 10,
              20,
              22,
            ),
            decoration: const BoxDecoration(color: AppColors.primarySoft),
            child: Column(
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '下午好，张老师',
                            style: TextStyle(
                              color: AppColors.ink3,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            '教师工作台',
                            style: TextStyle(
                              color: AppColors.ink1,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        IconButton(
                          onPressed: widget.onOpenMessages,
                          icon: const Icon(Icons.notifications_none_rounded),
                        ),
                        const Positioned(
                          top: 7,
                          right: 8,
                          child: _UnreadBadge(text: '3'),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _MetricCard(
                        label: '今日待审核',
                        value: '${_pending.length + 9}',
                        highlight: true,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: _MetricCard(label: '本月已处理', value: '156'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: Row(
                    children: [
                      _ReviewTabButton(
                        label: '待审核',
                        count: _pending.length,
                        active: _tab == ReviewTab.pending,
                        onTap: () => setState(() => _tab = ReviewTab.pending),
                      ),
                      const SizedBox(width: 18),
                      _ReviewTabButton(
                        label: '已审核',
                        active: _tab == ReviewTab.reviewed,
                        onTap: () => setState(() => _tab = ReviewTab.reviewed),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: current.isEmpty
                      ? _EmptyReview(tab: _tab)
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
                          itemCount: current.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final review = current[index];
                            return AnimatedSwitcher(
                              duration: const Duration(milliseconds: 220),
                              child: ReviewCard(
                                key: ValueKey('${review.id}-${review.status}'),
                                review: review,
                                pending: _tab == ReviewTab.pending,
                                onApprove: () => _approve(review),
                                onReject: () => _openRejectSheet(review),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _openRejectSheet(TeacherReview review) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return RejectReviewSheet(
          review: review,
          onConfirm: (reason) => _reject(review, reason),
        );
      },
    );
  }
}

class ReviewCard extends StatelessWidget {
  const ReviewCard({
    super.key,
    required this.review,
    required this.pending,
    required this.onApprove,
    required this.onReject,
  });

  final TeacherReview review;
  final bool pending;
  final VoidCallback onApprove;
  final VoidCallback onReject;

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: review.avatarColor,
                child: Text(
                  review.studentName.characters.first,
                  style: TextStyle(
                    color: _avatarTextColor(review.avatarColor),
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(
                        text: review.studentName,
                        children: [
                          TextSpan(
                            text: ' (${review.studentId})',
                            style: const TextStyle(
                              color: AppColors.ink4,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      style: const TextStyle(
                        color: AppColors.ink1,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${review.college} · ${review.major}',
                      style: const TextStyle(
                        color: AppColors.ink3,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                review.submittedAt,
                style: const TextStyle(color: AppColors.ink4, fontSize: 10),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                _ReviewMeta(label: '实验室', value: review.lab),
                _ReviewMeta(label: '预约时段', value: review.time),
                _ReviewMeta(label: '申请用途', value: review.purpose),
              ],
            ),
          ),
          const SizedBox(height: 14),
          if (pending)
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: onReject,
                    style: TextButton.styleFrom(
                      backgroundColor: AppColors.dangerBg,
                      foregroundColor: AppColors.danger,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    child: const Text('拒绝'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextButton(
                    onPressed: onApprove,
                    style: TextButton.styleFrom(
                      backgroundColor: AppColors.successBg,
                      foregroundColor: AppColors.success,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    child: const Text('通过'),
                  ),
                ),
              ],
            )
          else
            Row(
              children: [
                Icon(
                  review.status == ReviewStatus.approved
                      ? Icons.check_circle_rounded
                      : Icons.cancel_rounded,
                  color: review.status == ReviewStatus.approved
                      ? AppColors.success
                      : AppColors.danger,
                  size: 18,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    review.result ?? '已处理',
                    style: TextStyle(
                      color: review.status == ReviewStatus.approved
                          ? AppColors.success
                          : AppColors.danger,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class RejectReviewSheet extends StatefulWidget {
  const RejectReviewSheet({
    super.key,
    required this.review,
    required this.onConfirm,
  });

  final TeacherReview review;
  final ValueChanged<String> onConfirm;

  @override
  State<RejectReviewSheet> createState() => _RejectReviewSheetState();
}

class _RejectReviewSheetState extends State<RejectReviewSheet> {
  final _controller = TextEditingController();
  String _selectedReason = '时段冲突';

  static const _reasons = ['时段冲突', '用途不符', '设备维护', '权限不足'];

  @override
  void initState() {
    super.initState();
    _controller.text = _selectedReason;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        MediaQuery.viewInsetsOf(context).bottom + 16,
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.line,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              '拒绝预约',
              style: TextStyle(
                color: AppColors.ink1,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '请填写拒绝原因，将通知到 ${widget.review.studentName}',
              style: const TextStyle(color: AppColors.ink3, fontSize: 12),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _reasons.map((reason) {
                final active = _selectedReason == reason;
                return ChoiceChip(
                  label: Text(reason),
                  selected: active,
                  showCheckmark: false,
                  selectedColor: AppColors.primary,
                  backgroundColor: const Color(0xFFF1F5F9),
                  side: BorderSide.none,
                  labelStyle: TextStyle(
                    color: active ? Colors.white : AppColors.ink3,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                  onSelected: (_) {
                    setState(() {
                      _selectedReason = reason;
                      _controller.text = reason;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _controller,
              minLines: 3,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: '请输入详细原因...',
                fillColor: Color(0xFFF8FAFC),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(46),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text('取消'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: () {
                      final reason = _controller.text.trim().isEmpty
                          ? _selectedReason
                          : _controller.text.trim();
                      Navigator.of(context).pop();
                      widget.onConfirm(reason);
                    },
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(46),
                      backgroundColor: AppColors.danger,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text('确认拒绝'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final String label;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: AppColors.ink4, fontSize: 10),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              color: highlight ? AppColors.primary : AppColors.ink1,
              fontSize: 26,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewTabButton extends StatelessWidget {
  const _ReviewTabButton({
    required this.label,
    required this.active,
    required this.onTap,
    this.count,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;
  final int? count;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: active ? AppColors.primary : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                color: active ? AppColors.primary : AppColors.ink4,
                fontSize: 14,
                fontWeight: active ? FontWeight.w800 : FontWeight.w600,
              ),
            ),
            if (count != null) ...[
              const SizedBox(width: 5),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: active ? AppColors.primary : AppColors.line,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '$count',
                  style: TextStyle(
                    color: active ? Colors.white : AppColors.ink3,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ReviewMeta extends StatelessWidget {
  const _ReviewMeta({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 64,
            child: Text(
              label,
              style: const TextStyle(color: AppColors.ink4, fontSize: 11),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: AppColors.ink2, fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyReview extends StatelessWidget {
  const _EmptyReview({required this.tab});

  final ReviewTab tab;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.task_alt_rounded, color: AppColors.ink4, size: 54),
          const SizedBox(height: 10),
          Text(
            tab == ReviewTab.pending ? '暂无待审核预约' : '暂无审核记录',
            style: const TextStyle(color: AppColors.ink3),
          ),
        ],
      ),
    );
  }
}

class _UnreadBadge extends StatelessWidget {
  const _UnreadBadge({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 17),
      height: 17,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: AppColors.danger,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white, width: 2),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 9,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

Color _avatarTextColor(Color background) {
  if (background == const Color(0xFFFFFBEB)) return AppColors.warning;
  if (background == const Color(0xFFF0FDF4)) return AppColors.success;
  return AppColors.primary;
}

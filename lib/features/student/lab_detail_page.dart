import 'package:campuslab/app/theme.dart';
import 'package:campuslab/data/mock_data.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class LabDetailPage extends StatefulWidget {
  const LabDetailPage({super.key, required this.lab, required this.onBook});

  final Lab lab;
  final VoidCallback onBook;

  @override
  State<LabDetailPage> createState() => _LabDetailPageState();
}

class _LabDetailPageState extends State<LabDetailPage> {
  int _selectedDate = 0;
  int _selectedSlot = 1;

  static const _dates = ['今天', '明天', '周五', '周六'];
  static const _slots = [
    ('08:00-10:00', true),
    ('10:00-12:00', true),
    ('14:00-16:00', false),
    ('16:00-18:00', true),
    ('19:00-21:00', true),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                Stack(
                  children: [
                    LabVisual(lab: widget.lab, height: 250),
                    Positioned(
                      top: MediaQuery.paddingOf(context).top + 10,
                      left: 16,
                      child: _CircleIconButton(
                        icon: Icons.chevron_left_rounded,
                        onTap: () => Navigator.of(context).pop(),
                      ),
                    ),
                    Positioned(
                      top: MediaQuery.paddingOf(context).top + 10,
                      right: 16,
                      child: _CircleIconButton(
                        icon: Icons.ios_share_rounded,
                        onTap: () => showTodoSnack(context, '分享功能后续实现'),
                      ),
                    ),
                  ],
                ),
                Transform.translate(
                  offset: const Offset(0, -24),
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 4),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(32),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.lab.name,
                                    style: const TextStyle(
                                      color: AppColors.ink1,
                                      fontSize: 24,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    '${widget.lab.subtitle} · ${widget.lab.floor}',
                                    style: const TextStyle(
                                      color: AppColors.ink3,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            StatusChip.lab(widget.lab.status),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            _InfoBlock(
                              label: '容量',
                              value: '${widget.lab.capacity} 人',
                            ),
                            const SizedBox(width: 10),
                            const _InfoBlock(
                              label: '开放时间',
                              value: '08:00-21:00',
                            ),
                            const SizedBox(width: 10),
                            const _InfoBlock(label: '评分', value: '4.9'),
                          ],
                        ),
                        const SizedBox(height: 22),
                        const SectionHeader(title: '设备清单'),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: widget.lab.devices.split('、').map((device) {
                            return Chip(
                              label: Text(device),
                              backgroundColor: AppColors.primarySoft,
                              side: BorderSide.none,
                              labelStyle: const TextStyle(
                                color: AppColors.primary,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 22),
                        const SectionHeader(title: '使用规则'),
                        const SizedBox(height: 10),
                        const _RuleLine('请在预约开始后 15 分钟内完成扫码签到'),
                        const _RuleLine('实验结束前请完成签退并提交使用反馈'),
                        const _RuleLine('禁止超时占用、私自转借预约时段'),
                        const SizedBox(height: 22),
                        const SectionHeader(title: '选择日期'),
                        const SizedBox(height: 10),
                        _DateSelector(
                          selected: _selectedDate,
                          onChanged: (value) =>
                              setState(() => _selectedDate = value),
                        ),
                        const SizedBox(height: 20),
                        const SectionHeader(title: '可预约时段'),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 10,
                          children: List.generate(_slots.length, (index) {
                            final slot = _slots[index];
                            return _SlotChip(
                              label: slot.$1,
                              enabled: slot.$2,
                              selected: _selectedSlot == index,
                              onTap: () =>
                                  setState(() => _selectedSlot = index),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              child: PrimaryButton(
                label: '立即预约',
                onPressed: widget.lab.status == LabStatus.closed
                    ? null
                    : widget.onBook,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.88),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.ink1, size: 25),
      ),
    );
  }
}

class _InfoBlock extends StatelessWidget {
  const _InfoBlock({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: const TextStyle(color: AppColors.ink4, fontSize: 10),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                color: AppColors.ink2,
                fontSize: 13,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RuleLine extends StatelessWidget {
  const _RuleLine(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle_rounded,
            color: AppColors.success,
            size: 16,
          ),
          const SizedBox(width: 7),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: AppColors.ink2, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

class _DateSelector extends StatelessWidget {
  const _DateSelector({required this.selected, required this.onChanged});

  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(_LabDetailPageState._dates.length, (index) {
        final active = selected == index;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: index == 3 ? 0 : 8),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => onChanged(index),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: active ? AppColors.primary : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.center,
                child: Text(
                  _LabDetailPageState._dates[index],
                  style: TextStyle(
                    color: active ? Colors.white : AppColors.ink3,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}

class _SlotChip extends StatelessWidget {
  const _SlotChip({
    required this.label,
    required this.enabled,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool enabled;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: enabled ? onTap : null,
      child: Container(
        width: 104,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primary
              : enabled
              ? AppColors.primarySoft
              : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? AppColors.primary : Colors.transparent,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          enabled ? label : '$label 已占用',
          style: TextStyle(
            color: selected
                ? Colors.white
                : enabled
                ? AppColors.primary
                : AppColors.ink4,
            fontSize: 11,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

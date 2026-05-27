import 'package:campuslab/app/theme.dart';
import 'package:campuslab/data/mock_data.dart';
import 'package:campuslab/features/student/booking_success_page.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class BookingFormPage extends StatefulWidget {
  const BookingFormPage({
    super.key,
    required this.lab,
    required this.onViewBookings,
    required this.onBackHome,
  });

  final Lab lab;
  final VoidCallback onViewBookings;
  final VoidCallback onBackHome;

  @override
  State<BookingFormPage> createState() => _BookingFormPageState();
}

class _BookingFormPageState extends State<BookingFormPage> {
  int _dateIndex = 0;
  int _slotIndex = 1;
  final _purposeController = TextEditingController(text: '课程实验与小组项目调试');
  final _memberController = TextEditingController(text: '4');

  static const _dates = ['今天 05/20', '明天 05/21', '周五 05/22'];
  static const _slots = ['08:00 - 10:00', '10:00 - 12:00', '14:00 - 16:00'];

  @override
  void dispose() {
    _purposeController.dispose();
    _memberController.dispose();
    super.dispose();
  }

  void _submit() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => BookingSuccessPage(
          labName: widget.lab.name,
          onViewBookings: widget.onViewBookings,
          onBackHome: widget.onBackHome,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const BackHeader(title: '创建预约'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              children: [
                const _StepIndicator(),
                const SizedBox(height: 18),
                SoftCard(
                  child: Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: widget.lab.gradient),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(widget.lab.icon, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.lab.name,
                              style: const TextStyle(
                                color: AppColors.ink1,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${widget.lab.subtitle} · ${widget.lab.floor}',
                              style: const TextStyle(
                                color: AppColors.ink3,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const SectionHeader(title: '选择日期'),
                const SizedBox(height: 10),
                Row(
                  children: List.generate(_dates.length, (index) {
                    return Expanded(
                      child: _SelectableBox(
                        label: _dates[index],
                        selected: _dateIndex == index,
                        onTap: () => setState(() => _dateIndex = index),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 18),
                const SectionHeader(title: '选择时段'),
                const SizedBox(height: 10),
                Column(
                  children: List.generate(_slots.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _SelectableBox(
                        label: _slots[index],
                        selected: _slotIndex == index,
                        onTap: () => setState(() => _slotIndex = index),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 10),
                const SectionHeader(title: '预约信息'),
                const SizedBox(height: 10),
                TextField(
                  controller: _purposeController,
                  minLines: 3,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    hintText: '请输入实验用途',
                    prefixIcon: Icon(Icons.edit_note_rounded),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _memberController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    hintText: '预计人数',
                    prefixIcon: Icon(Icons.group_outlined),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFBEB),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        color: AppColors.warning,
                        size: 18,
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '开始后 15 分钟内未签到将自动取消预约，并计入违约记录。',
                          style: TextStyle(
                            color: AppColors.warning,
                            fontSize: 12,
                            height: 1.4,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              child: PrimaryButton(label: '提交预约申请', onPressed: _submit),
            ),
          ),
        ],
      ),
    );
  }
}

class _StepIndicator extends StatelessWidget {
  const _StepIndicator();

  @override
  Widget build(BuildContext context) {
    const steps = ['日期', '时段', '信息', '确认'];
    return Row(
      children: List.generate(steps.length, (index) {
        return Expanded(
          child: Row(
            children: [
              CircleAvatar(
                radius: 13,
                backgroundColor: AppColors.primary,
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 5),
              Text(
                steps[index],
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
              if (index != steps.length - 1)
                const Expanded(child: Divider(color: AppColors.primarySoft)),
            ],
          ),
        );
      }),
    );
  }
}

class _SelectableBox extends StatelessWidget {
  const _SelectableBox({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.line,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              color: selected ? Colors.white : AppColors.ink2,
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}

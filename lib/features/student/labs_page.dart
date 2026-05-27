import 'package:campuslab/app/theme.dart';
import 'package:campuslab/data/mock_data.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class LabsPage extends StatefulWidget {
  const LabsPage({
    super.key,
    required this.onOpenLabDetail,
    required this.onOpenBooking,
  });

  final ValueChanged<Lab> onOpenLabDetail;
  final ValueChanged<Lab> onOpenBooking;

  @override
  State<LabsPage> createState() => _LabsPageState();
}

class _LabsPageState extends State<LabsPage> {
  String _category = '全部';
  String _query = '';

  List<Lab> get _visibleLabs {
    return labs.where((lab) {
      final matchCategory = _category == '全部' || lab.name.startsWith(_category);
      final matchQuery =
          _query.isEmpty ||
          lab.name.contains(_query) ||
          lab.subtitle.contains(_query);
      return matchCategory && matchQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '实验室预约',
                  style: TextStyle(
                    color: AppColors.ink1,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 16),
                _CategoryChips(
                  selected: _category,
                  onSelected: (category) =>
                      setState(() => _category = category),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        onChanged: (value) =>
                            setState(() => _query = value.trim()),
                        decoration: const InputDecoration(
                          fillColor: Color(0xFFF1F5F9),
                          hintText: '搜索实验室...',
                          prefixIcon: Icon(Icons.search_rounded),
                          contentPadding: EdgeInsets.symmetric(vertical: 10),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.view_list_rounded,
                        color: AppColors.ink2,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: _visibleLabs.isEmpty
                ? const _EmptyLabs()
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
                    itemCount: _visibleLabs.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      return LabListCard(
                        lab: _visibleLabs[index],
                        onTap: () =>
                            widget.onOpenLabDetail(_visibleLabs[index]),
                        onBook: () => widget.onOpenBooking(_visibleLabs[index]),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class LabListCard extends StatelessWidget {
  const LabListCard({
    super.key,
    required this.lab,
    required this.onTap,
    required this.onBook,
  });

  final Lab lab;
  final VoidCallback onTap;
  final VoidCallback onBook;

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: lab.gradient,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(lab.icon, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            lab.name,
                            style: const TextStyle(
                              color: AppColors.ink1,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        StatusChip.lab(lab.status),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${lab.subtitle} · ${lab.floor}',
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
          const SizedBox(height: 14),
          Text(
            '设备：${lab.devices}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: AppColors.ink2, fontSize: 12),
          ),
          const SizedBox(height: 14),
          const Divider(height: 1, color: Color(0xFFF1F5F9)),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.group_rounded, size: 14, color: AppColors.ink4),
              const SizedBox(width: 4),
              Text(
                '${lab.capacity}人',
                style: const TextStyle(color: AppColors.ink4, fontSize: 10),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  '今日可预约: ${lab.availableSlots} 个时段',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              TextButton(
                onPressed: lab.status == LabStatus.closed ? null : onBook,
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  foregroundColor: AppColors.primary,
                  textStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                child: const Text('预约'),
              ),
              const Icon(Icons.chevron_right_rounded, color: AppColors.ink4),
            ],
          ),
        ],
      ),
    );
  }
}

class _CategoryChips extends StatelessWidget {
  const _CategoryChips({required this.selected, required this.onSelected});

  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    const categories = ['全部', '信息学院', '化工学院', '物理学院', '生科学院'];
    return SizedBox(
      height: 32,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = categories[index];
          final active = selected == category;
          return ChoiceChip(
            label: Text(category),
            selected: active,
            showCheckmark: false,
            onSelected: (_) => onSelected(category),
            visualDensity: VisualDensity.compact,
            labelStyle: TextStyle(
              color: active ? Colors.white : AppColors.ink3,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
            selectedColor: AppColors.primary,
            backgroundColor: const Color(0xFFF1F5F9),
            side: BorderSide.none,
          );
        },
      ),
    );
  }
}

class _EmptyLabs extends StatelessWidget {
  const _EmptyLabs();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off_rounded, size: 46, color: AppColors.ink4),
          SizedBox(height: 10),
          Text('没有找到匹配的实验室', style: TextStyle(color: AppColors.ink3)),
        ],
      ),
    );
  }
}

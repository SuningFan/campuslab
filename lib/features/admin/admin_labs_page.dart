import 'package:campuslab/app/theme.dart';
import 'package:campuslab/data/mock_data.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class AdminLabsPage extends StatelessWidget {
  const AdminLabsPage({super.key, required this.onOpenDevices});

  final VoidCallback onOpenDevices;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                decoration: const InputDecoration(
                  hintText: '搜索实验室',
                  prefixIcon: Icon(Icons.search_rounded),
                  fillColor: Colors.white,
                ),
                onSubmitted: (_) => showAppToast(context, '筛选已更新'),
              ),
            ),
            const SizedBox(width: 10),
            FilledButton(
              onPressed: () => showAppToast(context, '新增实验室入口已打开'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                minimumSize: const Size(48, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Icon(Icons.add_rounded),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...labs.map(
          (lab) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SoftCard(
              onTap: onOpenDevices,
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.primarySoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(lab.icon, color: AppColors.primary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                lab.name.replaceAll(' ', ' '),
                                style: const TextStyle(
                                  color: AppColors.ink1,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            StatusChip.lab(lab.status),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${lab.capacity} 人 · ${lab.availableSlots} 待审核 · ${_usage(lab)}% 利用率',
                          style: const TextStyle(
                            color: AppColors.ink3,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: lab.status != LabStatus.closed,
                    activeThumbColor: AppColors.primary,
                    onChanged: (_) => showAppToast(context, '实验室状态已更新'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  int _usage(Lab lab) {
    return switch (lab.status) {
      LabStatus.free => 76,
      LabStatus.busy => 92,
      LabStatus.closed => 0,
    };
  }
}

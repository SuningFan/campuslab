import 'package:campuslab/app/theme.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class AdminDevicesPage extends StatelessWidget {
  const AdminDevicesPage({super.key});

  static const _devices = [
    ('激光器 LX-07', '物理学院 C301', '启动异常', true),
    ('激光器 LX-08', '物理学院 C301', '启动异常', true),
    ('投影仪 PJ-21', '信息学院 A101', '运行正常', false),
    ('离心机 CF-03', '化工学院 B201', '待保养', false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const BackHeader(title: '设备管理'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              children: [
                SoftCard(
                  child: Row(
                    children: const [
                      _DeviceMetric(label: '设备总数', value: '286'),
                      _DeviceMetric(label: '故障', value: '3', danger: true),
                      _DeviceMetric(label: '待保养', value: '12'),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                ..._devices.map(
                  (device) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: SoftCard(
                      child: Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: device.$4
                                  ? AppColors.dangerBg
                                  : AppColors.primarySoft,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.precision_manufacturing_rounded,
                              color: device.$4
                                  ? AppColors.danger
                                  : AppColors.primary,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  device.$1,
                                  style: const TextStyle(
                                    color: AppColors.ink1,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${device.$2} · ${device.$3}',
                                  style: const TextStyle(
                                    color: AppColors.ink3,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () => showAppToast(context, '工单已派发'),
                            child: Text(device.$4 ? '派单' : '查看'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DeviceMetric extends StatelessWidget {
  const _DeviceMetric({
    required this.label,
    required this.value,
    this.danger = false,
  });

  final String label;
  final String value;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: danger ? AppColors.danger : AppColors.ink1,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: const TextStyle(color: AppColors.ink3, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

import 'package:campuslab/app/theme.dart';
import 'package:campuslab/widgets/common.dart';
import 'package:flutter/material.dart';

class AdminDevicesPage extends StatefulWidget {
  const AdminDevicesPage({super.key});

  @override
  State<AdminDevicesPage> createState() => _AdminDevicesPageState();
}

class _AdminDevicesPageState extends State<AdminDevicesPage> {
  final List<_DeviceItem> _devices = [
    const _DeviceItem('激光器 LX-07', '物理学院 C301', '启动异常', true),
    const _DeviceItem('激光器 LX-08', '物理学院 C301', '启动异常', true),
    const _DeviceItem('投影仪 PJ-21', '信息学院 A101', '运行正常', false),
    const _DeviceItem('离心机 CF-03', '化工学院 B201', '待保养', false),
  ];

  final Set<String> _repairNotified = {};

  void _markHandled(_DeviceItem device) {
    setState(() {
      _devices.removeWhere((item) => item.name == device.name);
      _repairNotified.remove(device.name);
    });
    showAppToast(context, '已处理，设备项已移除');
  }

  void _notifyRepair(_DeviceItem device) {
    setState(() => _repairNotified.add(device.name));
    showAppToast(context, '已通知维修人员');
  }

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
                if (_devices.isEmpty)
                  const SoftCard(
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 18),
                        child: Text(
                          '暂无待处理设备',
                          style: TextStyle(color: AppColors.ink3),
                        ),
                      ),
                    ),
                  )
                else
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
                                color: device.abnormal
                                    ? AppColors.dangerBg
                                    : AppColors.primarySoft,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                Icons.precision_manufacturing_rounded,
                                color: device.abnormal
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
                                    device.name,
                                    style: const TextStyle(
                                      color: AppColors.ink1,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${device.lab} · ${device.status}',
                                    style: const TextStyle(
                                      color: AppColors.ink3,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                if (_repairNotified.contains(device.name)) ...[
                                  const StatusChip(
                                    label: '已通知保修',
                                    foreground: AppColors.primary,
                                    background: AppColors.primarySoft,
                                  ),
                                  const SizedBox(height: 4),
                                ],
                                SizedBox(
                                  height: 32,
                                  child: TextButton(
                                    onPressed: () => _markHandled(device),
                                    style: TextButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                      ),
                                      foregroundColor: AppColors.success,
                                    ),
                                    child: const Text('已处理'),
                                  ),
                                ),
                                SizedBox(
                                  height: 32,
                                  child: TextButton(
                                    onPressed: () => _notifyRepair(device),
                                    style: TextButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                      ),
                                      foregroundColor: AppColors.primary,
                                    ),
                                    child: Text(
                                      _repairNotified.contains(device.name)
                                          ? '再次通知'
                                          : '通知保修',
                                    ),
                                  ),
                                ),
                              ],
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

class _DeviceItem {
  const _DeviceItem(this.name, this.lab, this.status, this.abnormal);

  final String name;
  final String lab;
  final String status;
  final bool abnormal;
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

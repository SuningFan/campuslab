import 'package:flutter/material.dart';

enum LabStatus { free, busy, closed }

enum BookingStatus { pending, inUse, reviewing, done, rejected, cancelled }

enum MessageType { review, signin, system }

enum TeacherMessageType { booking, violation, system }

enum AdminMessageType { alert, feedback, audit }

enum ReviewStatus { pending, approved, rejected }

class Lab {
  const Lab({
    required this.name,
    required this.subtitle,
    required this.floor,
    required this.capacity,
    required this.devices,
    required this.availableSlots,
    required this.status,
    required this.icon,
    required this.gradient,
  });

  final String name;
  final String subtitle;
  final String floor;
  final int capacity;
  final String devices;
  final int availableSlots;
  final LabStatus status;
  final IconData icon;
  final List<Color> gradient;
}

class Booking {
  const Booking({
    required this.labName,
    required this.date,
    required this.time,
    required this.status,
    required this.note,
    required this.action,
  });

  final String labName;
  final String date;
  final String time;
  final BookingStatus status;
  final String note;
  final String action;
}

class StudentMessage {
  const StudentMessage({
    required this.id,
    required this.type,
    required this.title,
    required this.time,
    required this.body,
    required this.meta,
    required this.icon,
    required this.actionLabel,
    required this.actionKey,
    this.unread = false,
  });

  final String id;
  final MessageType type;
  final String title;
  final String time;
  final String body;
  final List<(String, String)> meta;
  final IconData icon;
  final String? actionLabel;
  final String? actionKey;
  final bool unread;
}

class TeacherReview {
  const TeacherReview({
    required this.id,
    required this.studentName,
    required this.studentId,
    required this.college,
    required this.major,
    required this.lab,
    required this.time,
    required this.purpose,
    required this.submittedAt,
    required this.avatarColor,
    required this.status,
    this.result,
  });

  final String id;
  final String studentName;
  final String studentId;
  final String college;
  final String major;
  final String lab;
  final String time;
  final String purpose;
  final String submittedAt;
  final Color avatarColor;
  final ReviewStatus status;
  final String? result;
}

class TeacherMessage {
  const TeacherMessage({
    required this.id,
    required this.type,
    required this.title,
    required this.time,
    required this.body,
    required this.meta,
    required this.icon,
    this.actionLabel,
    this.actionKey,
    this.unread = false,
  });

  final String id;
  final TeacherMessageType type;
  final String title;
  final String time;
  final String body;
  final List<(String, String)> meta;
  final IconData icon;
  final String? actionLabel;
  final String? actionKey;
  final bool unread;
}

class AdminMessage {
  const AdminMessage({
    required this.id,
    required this.type,
    required this.title,
    required this.time,
    required this.body,
    required this.meta,
    required this.icon,
    this.actionLabel,
    this.actionKey,
    this.unread = false,
  });

  final String id;
  final AdminMessageType type;
  final String title;
  final String time;
  final String body;
  final List<(String, String)> meta;
  final IconData icon;
  final String? actionLabel;
  final String? actionKey;
  final bool unread;
}

const labs = [
  Lab(
    name: '信息学院 A101 机房',
    subtitle: '计算机组成原理实验室',
    floor: '实验楼 3 层',
    capacity: 60,
    devices: '台式机 60 台、投影仪、服务器',
    availableSlots: 3,
    status: LabStatus.free,
    icon: Icons.computer_rounded,
    gradient: [Color(0xFF1D4ED8), Color(0xFF60A5FA)],
  ),
  Lab(
    name: '化工学院 B201 分析室',
    subtitle: '化学分析实验室',
    floor: '实验楼 2 层',
    capacity: 30,
    devices: '分析仪 10 台、通风橱、离心机',
    availableSlots: 1,
    status: LabStatus.busy,
    icon: Icons.science_rounded,
    gradient: [Color(0xFF0F766E), Color(0xFF5EEAD4)],
  ),
  Lab(
    name: '物理学院 C301 光学室',
    subtitle: '精密光学实验室',
    floor: '实验楼 3 层',
    capacity: 20,
    devices: '光学平台 8 台、激光器、示波器',
    availableSlots: 5,
    status: LabStatus.free,
    icon: Icons.auto_awesome_rounded,
    gradient: [Color(0xFF7C3AED), Color(0xFFA78BFA)],
  ),
  Lab(
    name: '生科学院 D101 生物实验室',
    subtitle: '基础生物实验室',
    floor: '实验楼 1 层',
    capacity: 24,
    devices: '显微镜 24 台、培养箱、灭菌锅',
    availableSlots: 2,
    status: LabStatus.free,
    icon: Icons.biotech_rounded,
    gradient: [Color(0xFF15803D), Color(0xFF86EFAC)],
  ),
  Lab(
    name: '外语学院 E205 语音室',
    subtitle: '数字语音训练室',
    floor: '教学楼 2 层',
    capacity: 45,
    devices: '语音终端 45 台、录播系统',
    availableSlots: 0,
    status: LabStatus.closed,
    icon: Icons.headphones_rounded,
    gradient: [Color(0xFF334155), Color(0xFF94A3B8)],
  ),
];

const bookings = [
  Booking(
    labName: '信息学院 A101 机房',
    date: '2026-05-20',
    time: '08:00 - 10:00',
    status: BookingStatus.pending,
    note: '签到倒计时: 00:15:20',
    action: '去签到',
  ),
  Booking(
    labName: '化工学院 B201 分析室',
    date: '2026-05-19',
    time: '14:00 - 16:00',
    status: BookingStatus.inUse,
    note: '使用中倒计时: 01:20:00',
    action: '查看详情',
  ),
  Booking(
    labName: '生科学院 D101 生物实验室',
    date: '2026-05-22',
    time: '10:00 - 12:00',
    status: BookingStatus.reviewing,
    note: '提交于 2 小时前',
    action: '取消预约',
  ),
  Booking(
    labName: '物理学院 C301 光学室',
    date: '2026-05-18',
    time: '08:00 - 10:00',
    status: BookingStatus.done,
    note: '已提交使用反馈',
    action: '再次预约',
  ),
  Booking(
    labName: '信息学院 A201 网络实验室',
    date: '2026-05-12',
    time: '14:00 - 16:00',
    status: BookingStatus.done,
    note: '实验已完成',
    action: '再次预约',
  ),
  Booking(
    labName: '物理学院 C301 光学室',
    date: '2026-05-21',
    time: '10:00 - 12:00',
    status: BookingStatus.rejected,
    note: '拒绝原因：时段冲突',
    action: '重新预约',
  ),
];

const studentMessages = [
  StudentMessage(
    id: 'review-pass',
    type: MessageType.review,
    title: '预约审核已通过',
    time: '今天 14:25',
    body: '您预约的「信息学院 A101 机房」已通过审核，请按时签到。开始前 15 分钟将再次提醒。',
    meta: [
      ('实验室', '信息学院 A101 机房'),
      ('预约时段', '2026-05-21 14:00 - 16:00'),
      ('审核人', '张老师'),
      ('审核结果', '通过'),
    ],
    icon: Icons.check_circle_rounded,
    actionLabel: '查看预约详情',
    actionKey: 'bookings',
    unread: true,
  ),
  StudentMessage(
    id: 'signin-soon',
    type: MessageType.signin,
    title: '15 分钟后需签到',
    time: '今天 13:45',
    body: '您预约的实验时段即将开始，请提前到达实验室并扫码签到。开始后 15 分钟内未签到将自动取消预约。',
    meta: [
      ('实验室', '化工学院 B201 分析室'),
      ('预约时段', '2026-05-20 14:00 - 16:00'),
      ('签到截止', '14:15'),
    ],
    icon: Icons.schedule_rounded,
    actionLabel: '立即扫码签到',
    actionKey: 'scan',
    unread: true,
  ),
  StudentMessage(
    id: 'system-holiday',
    type: MessageType.system,
    title: '新学期实验室开放时间调整',
    time: '今天 12:00',
    body:
        '为更好地服务师生使用需求，自 2026 年 6 月 1 日起，实验室开放时间调整如下：\n\n工作日：08:00 - 22:00\n周末及法定节假日：09:00 - 18:00\n\n如有疑问，请联系实验中心办公室。',
    meta: [('发布单位', '实验中心办公室'), ('生效日期', '2026-06-01')],
    icon: Icons.campaign_rounded,
    actionLabel: '查看公告全文',
    actionKey: 'announcement',
    unread: true,
  ),
  StudentMessage(
    id: 'review-reject',
    type: MessageType.review,
    title: '预约审核未通过',
    time: '昨天 18:32',
    body: '很抱歉，您的预约因与已批准的课程实验时段冲突，未通过审核。建议您改选其他空闲时段重新预约。',
    meta: [
      ('实验室', '物理学院 C301 光学室'),
      ('预约时段', '2026-05-21 10:00 - 12:00'),
      ('审核人', '李老师'),
      ('拒绝原因', '时段冲突'),
    ],
    icon: Icons.cancel_rounded,
    actionLabel: '重新选择时段',
    actionKey: 'labs',
  ),
  StudentMessage(
    id: 'signin-done',
    type: MessageType.signin,
    title: '签到成功',
    time: '昨天 14:02',
    body: '您已于 14:02 完成签到，祝您实验顺利。结束使用前请记得签退。',
    meta: [
      ('实验室', '化工学院 B201 分析室'),
      ('签到时间', '2026-05-19 14:02'),
      ('预约时段', '14:00 - 16:00'),
    ],
    icon: Icons.event_available_rounded,
    actionLabel: null,
    actionKey: null,
  ),
  StudentMessage(
    id: 'system-violation',
    type: MessageType.system,
    title: '违约规则更新提示',
    time: '3 天前',
    body: '为减少误判，自即日起，超时未签到的判定时间由开始后 10 分钟调整为 15 分钟。请合理安排预约时间，按时签到。',
    meta: [('发布单位', '系统运营'), ('生效日期', '2026-05-17')],
    icon: Icons.shield_rounded,
    actionLabel: '查看违约记录',
    actionKey: 'violation',
  ),
];

const violationRecords = [
  ('2026-05-15 08:15', '生科学院 D101 生物实验室', '超时未签到', '已计入'),
  ('2026-05-08 14:20', '信息学院 A201 网络实验室', '开始后取消', '已计入'),
  ('2026-04-22 10:15', '物理学院 C301 光学室', '超时未签到', '已申诉'),
];

const teacherReviews = [
  TeacherReview(
    id: 'rv-001',
    studentName: '李华',
    studentId: '20240105',
    college: '信息学院',
    major: '计算机科学',
    lab: 'A101 机房',
    time: '05-21 14:00-16:00',
    purpose: '计算机组成原理课程设计',
    submittedAt: '10分钟前',
    avatarColor: Color(0xFFEFF6FF),
    status: ReviewStatus.pending,
  ),
  TeacherReview(
    id: 'rv-002',
    studentName: '王强',
    studentId: '20240112',
    college: '化工学院',
    major: '应用化学',
    lab: 'B201 分析室',
    time: '05-21 08:00-10:00',
    purpose: '毕业论文实验数据采集',
    submittedAt: '1小时前',
    avatarColor: Color(0xFFFFFBEB),
    status: ReviewStatus.pending,
  ),
  TeacherReview(
    id: 'rv-003',
    studentName: '陈静',
    studentId: '20240156',
    college: '物理学院',
    major: '应用物理',
    lab: 'C301 光学室',
    time: '05-22 19:00-21:00',
    purpose: '激光干涉实验拓展项目',
    submittedAt: '2小时前',
    avatarColor: Color(0xFFF0FDF4),
    status: ReviewStatus.pending,
  ),
  TeacherReview(
    id: 'rv-004',
    studentName: '赵敏',
    studentId: '20240021',
    college: '信息学院',
    major: '软件工程',
    lab: 'A201 网络实验室',
    time: '05-20 14:00-16:00',
    purpose: '网络协议实验',
    submittedAt: '昨天 16:20',
    avatarColor: Color(0xFFEFF6FF),
    status: ReviewStatus.approved,
    result: '已通过',
  ),
  TeacherReview(
    id: 'rv-005',
    studentName: '孙浩',
    studentId: '20240208',
    college: '生科学院',
    major: '生物技术',
    lab: 'D101 生物实验室',
    time: '05-19 10:00-12:00',
    purpose: '细胞观察实验',
    submittedAt: '昨天 10:04',
    avatarColor: Color(0xFFF0FDF4),
    status: ReviewStatus.rejected,
    result: '已拒绝：时段冲突',
  ),
  TeacherReview(
    id: 'rv-006',
    studentName: '周倩',
    studentId: '20240188',
    college: '外语学院',
    major: '英语',
    lab: 'E205 语音室',
    time: '05-18 19:00-21:00',
    purpose: '语音采集训练',
    submittedAt: '3天前',
    avatarColor: Color(0xFFF1F5F9),
    status: ReviewStatus.approved,
    result: '已通过',
  ),
];

const teacherMessages = [
  TeacherMessage(
    id: 'new-booking',
    type: TeacherMessageType.booking,
    title: '新预约申请待审核',
    time: '今天 14:30',
    body: '学生李华提交了新的实验室预约申请，请尽快审核以便不影响学生使用。',
    meta: [
      ('学生', '李华 (20240105)'),
      ('学院', '信息学院 · 计算机科学'),
      ('实验室', 'A101 机房'),
      ('预约时段', '2026-05-21 14:00 - 16:00'),
      ('申请用途', '计算机组成原理课程设计'),
    ],
    icon: Icons.event_note_rounded,
    actionLabel: '前往审核',
    actionKey: 'review',
    unread: true,
  ),
  TeacherMessage(
    id: 'pending-batch',
    type: TeacherMessageType.booking,
    title: '您还有 12 条预约待审核',
    time: '今天 14:05',
    body: '本周累计有 12 条预约待审核，最早一条已等待超过 18 小时。建议尽快处理，避免影响学生实验安排。',
    meta: [('待审核数', '12'), ('平均等待', '9 小时')],
    icon: Icons.pending_actions_rounded,
    actionLabel: '查看审核列表',
    actionKey: 'review',
    unread: true,
  ),
  TeacherMessage(
    id: 'student-violation',
    type: TeacherMessageType.violation,
    title: '学生申诉待处理',
    time: '今天 13:20',
    body: '学生张明对 05-15 超时未签到判定提交申诉，称当日设备故障导致延迟签到，附图片证据。请核实后处理。',
    meta: [
      ('学生', '张明 (20240217)'),
      ('违约日期', '2026-05-15 08:15'),
      ('实验室', 'D101 生物实验室'),
      ('申诉时间', '今天 13:18'),
    ],
    icon: Icons.shield_rounded,
    actionLabel: '处理申诉',
    actionKey: 'review',
    unread: true,
  ),
  TeacherMessage(
    id: 'rule-update',
    type: TeacherMessageType.system,
    title: '审核流程规则更新',
    time: '今天 12:00',
    body: '自即日起，单次预约审核时限调整为 24 小时。超时未处理的审核请求将自动转交学院实验中心负责人处理。',
    meta: [('生效', '即日起'), ('审核时限', '24 小时')],
    icon: Icons.campaign_rounded,
    unread: true,
  ),
  TeacherMessage(
    id: 'cancel-notify',
    type: TeacherMessageType.booking,
    title: '学生取消预约',
    time: '昨天 16:48',
    body: '学生王强主动取消了 05-20 14:00-16:00 的 B201 分析室预约，时段已释放。',
    meta: [
      ('学生', '王强 (20240112)'),
      ('实验室', 'B201 分析室'),
      ('原时段', '2026-05-20 14:00 - 16:00'),
    ],
    icon: Icons.event_busy_rounded,
  ),
];

const adminMessages = [
  AdminMessage(
    id: 'lab-anomaly',
    type: AdminMessageType.alert,
    title: 'C301 设备故障预警',
    time: '今天 14:32',
    body: '物理学院 C301 光学室 3 台激光器今日内连续报告启动异常。建议立即派单检修，并将 C301 暂停预约直到完成检修。',
    meta: [
      ('实验室', '物理学院 C301 光学室'),
      ('异常设备', '激光器 ×3'),
      ('首次报告', '今天 09:14'),
      ('影响预约', '7 条'),
    ],
    icon: Icons.warning_rounded,
    actionLabel: '查看设备详情',
    actionKey: 'devices',
    unread: true,
  ),
  AdminMessage(
    id: 'high-violation',
    type: AdminMessageType.alert,
    title: '本月违约率上涨 18%',
    time: '今天 11:00',
    body: '本月违约总数较上月上涨 18%，主要发生在 19:00-22:00 晚间时段。建议检视当前判定规则与提醒触达策略。',
    meta: [('本月违约', '12 起'), ('较上月', '+18%'), ('集中时段', '19:00 - 22:00')],
    icon: Icons.trending_up_rounded,
    actionLabel: '调整违约规则',
    actionKey: 'rules',
    unread: true,
  ),
  AdminMessage(
    id: 'user-feedback',
    type: AdminMessageType.feedback,
    title: '新反馈工单 #FB-3201',
    time: '今天 09:48',
    body: '用户反馈：「希望在扫码签退后自动跳转评价页面，目前需要手动点击不太顺手。」附建议截图 1 张。',
    meta: [
      ('工单编号', '#FB-3201'),
      ('提交人', '张三 (20240089)'),
      ('工单类型', '体验建议'),
      ('优先级', '低'),
    ],
    icon: Icons.feedback_rounded,
    unread: true,
  ),
  AdminMessage(
    id: 'audit-login',
    type: AdminMessageType.audit,
    title: '检测到异地登录',
    time: '昨天 23:42',
    body:
        '管理员账户 admin@campus 在新设备完成登录，IP 归属：上海。当前账户已正常使用，如非本人操作请立即修改密码并启用二次验证。',
    meta: [
      ('账户', 'admin@campus'),
      ('登录时间', '昨天 23:42'),
      ('IP 归属', '上海 · 中国电信'),
      ('设备', 'MacBook Pro · Chrome'),
    ],
    icon: Icons.admin_panel_settings_rounded,
    actionLabel: '前往安全设置',
    actionKey: 'settings',
  ),
];

# Claude Code 实现提示词：CampusLab Flutter App

> 复制以下内容（从 `--- 提示词开始 ---` 到 `--- 提示词结束 ---`）发送给 Claude Code，并把 `CampusLab v4.html` 和 `prdv2.0-1.md` 两个文件一起附上。

---

## 提示词开始

我需要你用 **Flutter** 实现一个名为 **CampusLab**（校园实验室预约 App）的高保真原型。我会附上两份资料作为唯一真相源：

1. **`prdv2.0-1.md`** — 完整产品需求文档（PRD V2.0），定义业务流程、规则、信息架构
2. **`CampusLab v4.html`** — 已经设计完成的可交互高保真原型，定义所有视觉与交互细节

**核心原则：以 HTML 原型为 UI 真相，PRD 为业务真相。视觉、交互、配色、间距、动效一切以 HTML 为准，不要凭想象重新设计。**

---

### 一、技术栈与约束

- **Flutter 3.22+ / Dart 3.4+**
- **不接后端** — 全部数据走本地 mock（用 `const` 或内存中的 `List`/`Map`）
- **状态管理**：用 `flutter_riverpod` 或者就用 `StatefulWidget` + `ChangeNotifier`，**保持简单**，不要引入 BLoC 等重型方案
- **路由**：用 `go_router`，路径风格与原型对应（如 `/home`, `/labs`, `/labs/:id`, `/messages` 等）
- **图标**：原型使用 [Iconify MDI](https://icon-sets.iconify.design/mdi/) 图标。Flutter 端用 `material_symbols_icons` 包或 `flutter_iconify_svg`，**找最接近的 Material Symbols 等价物**；若没有完全等价，注释里写明原 mdi 名
- **字体**：原型使用 Inter。Flutter 端用 `google_fonts` 包加载 Inter
- **设备尺寸**：原型按 iPhone X 尺寸（375 × 812 逻辑像素）设计。Flutter 实现需做响应式布局（用 MediaQuery / LayoutBuilder），保证在小屏（5.5"）到大屏（6.7"）都正常
- **目标平台**：iOS + Android + Web，一般仅在 web 平台调试，后期希望用户直接扫码下载包体验或者扫码体验 web。

---

### 二、项目结构

请生成如下目录结构：

```
lib/
├── main.dart                       # 入口，MaterialApp + go_router
├── app/
│   ├── theme.dart                  # 主题（颜色、字体、阴影） — 见下方"设计令牌"
│   ├── router.dart                 # go_router 配置
│   └── role.dart                   # 当前角色枚举（student/teacher/admin），用于路由保护
├── features/
│   ├── auth/
│   │   └── login_page.dart
│   ├── home/
│   │   ├── home_page.dart
│   │   └── announcement_page.dart
│   ├── labs/
│   │   ├── lab_list_page.dart
│   │   └── lab_detail_page.dart
│   ├── booking/
│   │   ├── booking_form_page.dart
│   │   ├── booking_success_page.dart
│   │   └── my_bookings_page.dart
│   ├── checkin/
│   │   ├── scan_page.dart
│   │   ├── in_use_page.dart
│   │   └── feedback_page.dart
│   ├── violation/
│   │   └── violation_page.dart
│   ├── messages/
│   │   ├── messages_student_page.dart
│   │   ├── messages_teacher_page.dart
│   │   ├── messages_admin_page.dart
│   │   └── message_detail_page.dart
│   ├── teacher/
│   │   └── teacher_review_page.dart
│   └── admin/
│       ├── admin_dashboard_page.dart      # 包含 4 个子视图切换
│       ├── admin_bookings_page.dart
│       ├── admin_devices_page.dart
│       └── admin_announce_page.dart
├── data/
│   ├── mock_labs.dart                # 实验室 mock 数据
│   ├── mock_bookings.dart            # 预约 mock 数据
│   ├── mock_messages.dart            # 消息 mock（学生/教师/管理员三套）
│   ├── mock_reviews.dart             # 待审核 mock
│   └── models.dart                   # 数据模型类
└── widgets/
    ├── chip_status.dart              # 状态色 chip（green/amber/red/blue/gray）
    ├── soft_card.dart                # 统一柔阴影卡片
    ├── primary_button.dart           # 主按钮（渐变）
    ├── back_app_bar.dart             # 通用顶部返回栏
    ├── bottom_sheet_modal.dart       # 通用底部弹窗
    ├── toast.dart                    # Toast 提示
    └── unread_badge.dart             # 未读小红点 / 未读数徽章
```

---

### 三、设计令牌（必须严格遵守）

从 HTML 原型的 `:root` 与 Tailwind 类中提取，请定义为 Dart 常量：

#### 颜色
```dart
// lib/app/theme.dart
class AppColors {
  static const primary       = Color(0xFF1D4ED8); // blue-700
  static const primaryDark   = Color(0xFF1E3A8A); // blue-900
  static const primarySoft   = Color(0xFFEFF6FF); // blue-50
  static const ink1          = Color(0xFF0F172A); // slate-900
  static const ink2          = Color(0xFF334155);
  static const ink3          = Color(0xFF64748B);
  static const ink4          = Color(0xFF94A3B8);
  static const line          = Color(0xFFE5E7EB);
  static const bg            = Color(0xFFF5F7FA);
  // 状态色
  static const success       = Color(0xFF15803D);
  static const successBg     = Color(0xFFDCFCE7);
  static const warning       = Color(0xFFB45309);
  static const warningBg     = Color(0xFFFEF3C7);
  static const danger        = Color(0xFFDC2626);
  static const dangerBg      = Color(0xFFFEE2E2);
}
```

主按钮渐变：`LinearGradient(colors: [Color(0xFF2563EB), Color(0xFF1D4ED8)])`，带阴影 `BoxShadow(color: primary.withOpacity(0.32), blurRadius: 20, offset: Offset(0, 8))`

#### 字号 / 字重
- 大标题 `text-2xl` → 24
- 中标题 `text-xl` → 20
- 卡片标题 `text-base/sm` → 14–15
- 正文 `text-sm` → 13–14
- 小注 `text-xs` → 12
- 极小注 `text-[10px]` → 10
- 字重映射：`font-bold` → `w700`，`font-medium` → `w500`

#### 间距 / 圆角
- 内边距通用：12 / 16 / 20 / 24
- 卡片圆角 16；按钮圆角 12–16；底部 sheet 顶部圆角 24
- 头像圆形 36×36；状态 chip 圆角 6，py 3 / px 8

#### 卡片阴影（统一一套，命名 `cardShadow`）
```dart
const cardShadow = [
  BoxShadow(color: Color(0x0A0F172A), offset: Offset(0,1), blurRadius: 2),
  BoxShadow(color: Color(0x0A0F172A), offset: Offset(0,6), blurRadius: 16),
];
```

---

### 四、角色与路由保护

进入应用后默认 `/login`。登录页有一个**角色切换器**（HTML 没有但你需要加，方便测试）：

```
[学生] [教师] [管理员]
```

- 学生 → 登录后跳 `/home`
- 教师 → 登录后跳 `/teacher/review`
- 管理员 → 登录后跳 `/admin`

**底部 Tab Bar 只在学生端的 `/home`、`/labs`、`/my-bookings` 显示**。管理员端有自己独立的底部 4-tab 导航（看板/实验室/违约配置/系统设置），由 `admin_dashboard_page.dart` 内部用 `IndexedStack` 切换子视图。

学生底部 Tab 第 4 项"我的"是个**弹出菜单**（不是页面跳转），含三项：
- 进入教师端 → `/teacher/review`
- 进入管理端 → `/admin`
- 退出登录 → `/login`

---

### 五、屏幕清单（按 HTML 中的 ID 一一对应）

下方每一项必须实现。HTML 中能看到每个页面的完整 DOM 与交互逻辑，**请逐个对照实现，不要省略任何 UI 元素**。

| HTML ID | Flutter 文件 | 路由 |
|---|---|---|
| `loginPage` | `login_page.dart` | `/login` |
| `homePage` | `home_page.dart` | `/home` |
| `labListPage` | `lab_list_page.dart` | `/labs` |
| `labDetailPage` | `lab_detail_page.dart` | `/labs/:id` |
| `bookingFormPage` | `booking_form_page.dart` | `/booking/new?labId=` |
| `bookingSuccessPage` | `booking_success_page.dart` | `/booking/success` |
| `myBookingsPage` | `my_bookings_page.dart` | `/my-bookings` |
| `violationPage` | `violation_page.dart` | `/violation` |
| `scanPage` | `scan_page.dart` | `/scan` |
| `inUsePage` | `in_use_page.dart` | `/in-use` |
| `feedbackPage` | `feedback_page.dart` | `/feedback` |
| `messagesPage` | `messages_student_page.dart` | `/messages` |
| `messagesTeacherPage` | `messages_teacher_page.dart` | `/teacher/messages` |
| `messagesAdminPage` | `messages_admin_page.dart` | `/admin/messages` |
| `messageDetailPage` | `message_detail_page.dart` | `/messages/:id` |
| `announcementPage` | `announcement_page.dart` | `/announcement/:id` |
| `teacherReviewPage` | `teacher_review_page.dart` | `/teacher/review` |
| `adminDashboardPage` | `admin_dashboard_page.dart` | `/admin` |
| `adminBookingsPage` | `admin_bookings_page.dart` | `/admin/bookings` |
| `adminDevicesPage` | `admin_devices_page.dart` | `/admin/devices` |
| `adminAnnouncePage` | `admin_announce_page.dart` | `/admin/announce` |

---

### 六、关键交互（务必都实现）

1. **首页 banner 公告** 点击 → 公告详情页
2. **首页铃铛 / 教师端铃铛 / 管理员铃铛** 三个入口分别跳学生 / 教师 / 管理员三套独立消息页，**不能复用同一份消息列表**
3. **首页"进行中的预约"卡片** 点击 → 使用中页面（含圆形倒计时进度）
4. **实验室详情页** 顶部图片上的返回按钮、分享按钮（分享是装饰，不实现功能）
5. **预约表单** 4 步指示器（日期/时段/信息/确认），步骤色用 primary 蓝
6. **预约成功页** 大对勾动画（用 `flutter_animate` 或 `AnimationController`），300ms 缩放入场 + 200ms 描边
7. **我的预约 4 tab**：全部/待签到/已完成/已取消，切换时无动画，纯过滤；空状态显示插画 + 文字
8. **违约页**：本月违约数 + 圆环进度（用 `CustomPaint` 画环或 `flutter_circular_chart`）+ 历史记录列表 + 申诉入口
9. **扫码页**：黑色背景 + 中央扫描框（四角白色装饰）+ 上下滚动扫描线（2s 循环 `AnimationController`） + 底部"模拟识别成功"按钮跳 `/in-use`
10. **使用中页**：蓝色全屏 + 大号 mono 字体倒计时 + 圆环进度，**倒计时用 `Timer.periodic` 每秒更新**；签退按钮跳 `/feedback`
11. **反馈页**：5 星评分（点击可改）+ 文本框 + 设备报修标签多选 + 上传照片占位
12. **教师审核** 2 tab（待审核 / 已审核）切换。拒绝按钮 → 底部 sheet 弹出（4 个快捷原因 chip + 文本框 + 取消/确认），点确认后将该卡片用淡出动画移除，并 Toast「已拒绝并通知学生」；通过按钮直接淡出 + Toast「已通过 XX 的预约」
13. **管理员看板**：4 张统计卡片 + 7 日预约趋势柱状图（用 `fl_chart` 或自己 CustomPaint 画）+ 实验室使用率排行（横向 progress） + 4 个快捷操作
14. **管理员底部 4 tab**：看板/实验室/违约配置/系统设置，用 `IndexedStack` 切换，**不重新构建**保持滚动位置
15. **违约配置**：三个滑块（超时分钟数、月度上限、封禁天数）+ 三个开关（自动取消、短信通知、允许申诉）
16. **公告详情**：实验中心办公室署名、阅读数、富文本式 body（含一个表格样式的开放时间块）
17. **消息列表**：每条消息左侧 icon 容器 + 未读小红点；点击进入详情；类型 tab 切换过滤；"全部已读"按钮把所有未读变成已读样式
18. **消息详情**：类型 chip + 时间 + 标题 + body + meta 表格 + 上下文操作按钮（如审核通过→跳"我的预约"，签到提醒→跳扫码）
19. **Toast**：顶部胶囊形 toast，含 icon + 文字，1.6 秒后淡出。用 `Overlay` 实现，封装为全局 `showAppToast(context, text, {icon})`
20. **底部 sheet 弹窗**：圆角 24px，从底部滑入，背景遮罩带模糊（`BackdropFilter`）

---

### 七、Mock 数据指引

把以下数据放到 `lib/data/` 下，并用工厂方法返回。**字段、文案完全复用 HTML 原型中已有的内容**，不要自己编造新内容。

- **labs**：从 HTML 的 labListPage 和 labDetailPage 提取（至少 5 间，覆盖信息/化工/物理/生科/外语 5 个学院）
- **bookings**：包含 4 类状态（pending/done/cancelled/rejected）至少各 2 条，可使用 HTML myBookingsPage 现有数据
- **reviews**：待审核 3 条 + 已审核 3 条
- **messages**：分 3 套（student/teacher/admin），每套 5–6 条；正文与 HTML 中 `MSG_DETAILS` 对象一一对应
- **violations**：当月违约 2 条 + 历史 1 条
- **announcements**：1 条（"新学期实验室开放时间调整公告"）

---

### 八、动画与触觉细节

- 按钮点击：`InkWell` 涟漪 + `AnimatedScale` 缩到 0.97
- 卡片点击：同上
- 页面切换：默认 iOS 风格的 cupertino 过渡（go_router `CupertinoPage`），全局压栈右滑入场
- 消息标记已读：原小红点 fade-out（200ms）+ 标题字重从 700 变 500，颜色从 `ink1` 变 `ink2`
- Toast：透明度 0→1 入场 200ms，淡出 250ms
- 底部 sheet：translateY 100%→0 250ms ease-out
- 倒计时数字使用 `kerning: -0.5` + 等宽字体（Inter Tabular 或 SF Mono）

---

### 九、交付要求

1. **可运行**：`flutter run` 直接能跑起来，无需任何手动配置
2. **`pubspec.yaml`** 列出所有依赖；不要使用任何已废弃或失维护的 package
3. **`README.md`**：写明如何运行、如何切换角色、已实现 / 未实现的功能清单
4. **代码风格**：遵守 `flutter_lints`；UI 组件文件不超过 400 行（超了就拆 widget）
5. **不要写测试**（除非有空再补）；**不要做无障碍优化**（这是原型不是生产）
6. **不要接真后端**；不要加用户系统、Firebase、推送等

---

### 十、实现顺序建议

请按以下顺序提交（每完成一组就跑一次 `flutter analyze`）：

1. 项目骨架 + 主题 + 路由 + 登录角色切换
2. 学生端：首页 + 实验室列表 + 详情 + 预约表单 + 成功页
3. 学生端：我的预约 + 违约 + 扫码 + 使用中 + 反馈
4. 学生端：消息（含详情）+ 公告详情
5. 教师端：审核工作台（含拒绝 sheet）+ 教师消息
6. 管理员：四子视图 + 三个二级页面（adminBookings/adminDevices/adminAnnounce）+ 管理员消息
7. 通用：Toast、底部 sheet、空状态、过渡动画打磨

**完成后请在 README 末尾列出与 HTML 原型对照的"已完成 / 部分实现 / 未实现"清单，让我能快速 review。**

## 提示词结束

---

## 给你（用户）的几点提醒

1. 把 `CampusLab v4.html` 和 `prdv2.0-1.md` 两个文件一起拖给 Claude Code，让它能直接读源码与 PRD
2. 如果 Claude Code 觉得任务太大，让它**分多次完成**，每次按"实现顺序建议"里的一组提交
3. 跑起来后，对照 HTML 原型逐屏比对视觉差异，再让它修
4. 默认所有数据是 mock 写死的；如果之后要接后端，建议在 `data/` 层加一个 `repository.dart` 抽象层方便替换

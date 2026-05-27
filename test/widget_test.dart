import 'package:campuslab/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('login shows main tabs', (tester) async {
    await tester.pumpWidget(const CampusLabApp());

    expect(find.text('CampusLab'), findsOneWidget);
    expect(find.text('统一身份认证登录'), findsOneWidget);

    await tester.tap(find.text('统一身份认证登录'));
    await tester.pumpAndSettle();

    expect(find.text('首页'), findsWidgets);
    expect(find.text('实验室'), findsOneWidget);
    expect(find.text('预约'), findsOneWidget);
    expect(find.text('我的'), findsOneWidget);
  });

  testWidgets('teacher login shows review workspace', (tester) async {
    await tester.pumpWidget(const CampusLabApp());

    await tester.tap(find.text('教师'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('统一身份认证登录'));
    await tester.pumpAndSettle();

    expect(find.text('教师工作台'), findsOneWidget);
    expect(find.text('待审核'), findsOneWidget);
    expect(find.text('已审核'), findsOneWidget);
  });

  testWidgets('admin login shows admin dashboard', (tester) async {
    await tester.pumpWidget(const CampusLabApp());

    await tester.tap(find.text('管理员'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('统一身份认证登录'));
    await tester.pumpAndSettle();

    expect(find.text('管理中心'), findsOneWidget);
    expect(find.text('看板'), findsOneWidget);
    expect(find.text('实验室'), findsOneWidget);
    expect(find.text('违约配置'), findsOneWidget);
    expect(find.text('系统设置'), findsOneWidget);
  });
}

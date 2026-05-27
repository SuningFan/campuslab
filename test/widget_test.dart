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
}

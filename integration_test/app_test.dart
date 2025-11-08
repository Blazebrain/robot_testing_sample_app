import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:sample_app/main.dart';

import 'fake_repository.dart';
import 'robots/login_robot.dart';
import 'robots/home_robot.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('happy path: login -> add task -> toggle', (tester) async {
    final app = MyApp(repository: FakeTaskRepository());
    await tester.pumpWidget(app);

    final login = LoginRobot(tester);
    final home = HomeRobot(tester);

    await login.enterEmail('david@example.com');
    await login.enterPassword('secret123');
    await login.tapSignIn();

    await home.expectWelcome('david@example.com');
    await home.expectNoTasks();
    await home.addTask('Buy milk');
    await home.expectTaskCount(1);
    await home.toggleTaskAt(0);
  });
}

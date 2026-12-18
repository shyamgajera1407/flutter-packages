import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_package/app.dart';
import 'package:flutter_package/flutter_package.dart';
import 'package:flutter_package/home_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_auth/local_auth.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class _FailingTaskRepository implements TaskRepository {
  @override
  Future<List<TaskItem>> fetchTasks() async => throw Exception('Network error');

  @override
  Future<TaskItem> addTask(String title) async => throw Exception('Add error');

  @override
  Future<TaskItem> toggleTask(String id) async =>
      throw Exception('Toggle error');

  @override
  Future<void> deleteTask(String id) async => throw Exception('Delete error');
}

class _FakeUserAdapter implements HttpClientAdapter {
  _FakeUserAdapter(this.payload);

  final Map<String, dynamic> payload;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    return ResponseBody.fromString(
      jsonEncode(payload),
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }
}

void main() {
  tearDown(() async {
    await resetServiceLocator();
  });

  group('CounterCubit', () {
    test('increments, decrements, updates step, and resets', () {
      final cubit = CounterCubit();
      expect(cubit.state, const CounterState(count: 0, step: 1, history: [0]));

      cubit.increment();
      expect(cubit.state.count, 1);

      cubit.setStep(5);
      cubit.increment();
      expect(cubit.state.count, 6);

      cubit.decrement();
      expect(cubit.state.count, 1);
      expect(cubit.state.history, [0, 1, 6, 1]);

      cubit.reset();
      expect(cubit.state, const CounterState(count: 0, step: 5, history: [0]));

      cubit.close();
    });
  });

  group('TaskBloc', () {
    test('loads, adds, toggles, filters, and deletes tasks', () async {
      await setupServiceLocator(
        taskRepository: InMemoryTaskRepository(
          initialTasks: const [
            TaskItem(id: '1', title: 'Initial task'),
          ],
        ),
      );
      final bloc = sl<TaskBloc>();

      bloc.add(const TasksStarted());
      await expectLater(
        bloc.stream,
        emitsThrough(
          isA<TaskState>()
              .having((s) => s.status, 'status', TaskStatus.loaded)
              .having((s) => s.tasks.length, 'tasks.length', 1),
        ),
      );

      bloc.add(const TaskAdded('Write BLoC tests'));
      await expectLater(
        bloc.stream,
        emitsThrough(
          isA<TaskState>().having((s) => s.tasks.length, 'tasks.length', 2),
        ),
      );

      final addedId = bloc.state.tasks.first.id;
      bloc.add(TaskToggled(addedId));
      await expectLater(
        bloc.stream,
        emitsThrough(
          isA<TaskState>().having((s) => s.completedCount, 'completedCount', 1),
        ),
      );

      bloc.add(const TaskFilterChanged(TaskFilter.completed));
      await expectLater(
        bloc.stream,
        emitsThrough(
          isA<TaskState>()
              .having((s) => s.filter, 'filter', TaskFilter.completed)
              .having((s) => s.filteredTasks.length, 'filteredTasks.length', 1),
        ),
      );

      bloc.add(TaskDeleted(addedId));
      await expectLater(
        bloc.stream,
        emitsThrough(
          isA<TaskState>().having((s) => s.tasks.length, 'tasks.length', 1),
        ),
      );

      await bloc.close();
    });

    test('emits failure state when repository throws', () async {
      final bloc = TaskBloc(repository: _FailingTaskRepository());
      bloc.add(const TasksStarted());

      await expectLater(
        bloc.stream,
        emitsThrough(
          isA<TaskState>()
              .having((s) => s.status, 'status', TaskStatus.failure)
              .having((s) => s.errorMessage, 'errorMessage', isNotNull),
        ),
      );

      await bloc.close();
    });
  });

  group('get_it service locator', () {
    test('resolves singletons and factories cleanly', () async {
      await setupServiceLocator();

      expect(sl<AppInfoService>().architecture, contains('get_it'));
      expect(identical(sl<TaskRepository>(), sl<TaskRepository>()), isTrue);
      expect(identical(sl<ThemeCubit>(), sl<ThemeCubit>()), isTrue);

      final firstBloc = sl<TaskBloc>();
      final secondBloc = sl<TaskBloc>();
      expect(identical(firstBloc, secondBloc), isFalse);
      expect(sl<WebViewCubit>().state.url, 'https://flutter.dev');

      await firstBloc.close();
      await secondBloc.close();
    });
  });

  group('WebViewCubit', () {
    test('normalizes URLs and search queries', () {
      expect(
        WebViewCubit.normalizeInput('https://dart.dev'),
        'https://dart.dev',
      );
      expect(WebViewCubit.normalizeInput('pub.dev'), 'https://pub.dev');
      expect(
        WebViewCubit.normalizeInput('flutter bloc'),
        'https://www.google.com/search?q=flutter+bloc',
      );
    });

    test('updates state on submit, progress, and page finished', () {
      final cubit = WebViewCubit();
      final url = cubit.submitUrl('pub.dev');
      expect(url, 'https://pub.dev');
      expect(cubit.state.url, 'https://pub.dev');
      expect(cubit.state.isLoading, isTrue);

      cubit.updateProgress(60);
      expect(cubit.state.progress, 60);

      cubit.onPageFinished(
        url: 'https://pub.dev/',
        canGoBack: true,
        canGoForward: false,
      );
      expect(cubit.state.isLoading, isFalse);
      expect(cubit.state.progress, 100);
      expect(cubit.state.canGoBack, isTrue);

      cubit.close();
    });
  });

  group('FlutterPackageApp widget tests', () {
    testWidgets(
      'HomeScreen navigates to package screens and returns back',
      (tester) async {
        await setupServiceLocator();

        await tester.pumpWidget(const FlutterPackageApp());
        await tester.pump(const Duration(milliseconds: 300));

        expect(find.byType(HomeScreen), findsOneWidget);
        expect(find.text('flutter_bloc (BLoC)'), findsOneWidget);
        expect(find.text('flutter_bloc (Cubit)'), findsOneWidget);
        expect(find.text('webview_flutter'), findsOneWidget);
        expect(find.text('dio + pretty_dio_logger'), findsOneWidget);
        expect(find.text('hive_ce'), findsOneWidget);

        // Navigate to webview_flutter screen.
        await tester.tap(find.text('webview_flutter'));
        await tester.pumpAndSettle();

        expect(find.byType(WebViewPage), findsOneWidget);
        await tester.enterText(find.byType(TextField), 'pub.dev');
        await tester.tap(find.text('Go'));
        await tester.pump();

        final context = tester.element(find.byType(WebViewPage));
        expect(context.read<WebViewCubit>().state.url, 'https://pub.dev');
        expect(context.read<TaskBloc>().state.status, TaskStatus.loaded);

        await tester.tap(find.text('Flutter Docs'));
        await tester.pump();
        expect(
          context.read<WebViewCubit>().state.url,
          'https://docs.flutter.dev',
        );

        await tester.tap(find.text('Dart Docs'));
        await tester.pump();
        expect(
          context.read<WebViewCubit>().state.url,
          'https://dart.dev/guides',
        );

        // Navigate back to HomeScreen.
        await tester.tap(find.byType(BackButton));
        await tester.pumpAndSettle();
        expect(find.byType(HomeScreen), findsOneWidget);

        await tester.scrollUntilVisible(
          find.text('device_info_plus'),
          200,
          scrollable: find.byType(Scrollable).last,
        );
        expect(find.text('permission_handler'), findsOneWidget);
        expect(find.text('device_info_plus'), findsOneWidget);

        // Filter by category chip.
        await tester.tap(find.widgetWithText(ChoiceChip, 'UI & i18n'));
        await tester.pumpAndSettle();
        expect(find.text('lottie'), findsOneWidget);
        expect(find.text('device_info_plus'), findsNothing);
      },
    );

    testWidgets('TopSnackBarPage displays Success top snackbar', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(home: TopSnackBarPage()),
      );

      await tester.tap(find.text('Show Success Top SnackBar'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(
        find.text('Success! Operation completed.'),
        findsOneWidget,
      );

      await tester.pump(const Duration(seconds: 6));
      await tester.pumpAndSettle();
    });
  });

  group('dio + pretty_dio_logger', () {
    const sampleUserJson = <String, dynamic>{
      'address': {
        'geolocation': {'lat': '40.3467', 'long': '-40.1310'},
        'city': 'san Antonio',
        'street': 'adams St',
        'number': 245,
        'zipcode': '80796-1234',
      },
      'id': 5,
      'email': 'derek@gmail.com',
      'username': 'derek',
      'password': 'jklg*_56',
      'name': {'firstname': 'derek', 'lastname': 'powell'},
      'phone': '1-956-001-1945',
      '__v': 0,
    };

    test('DioClient attaches PrettyDioLogger interceptor', () {
      final client = DioClient();
      expect(client.dio.interceptors.any((i) => i is PrettyDioLogger), isTrue);
    });

    test('UserApiService and UserCubit fetch and parse user 5', () async {
      final client = DioClient(
        enableLogging: false,
        httpClientAdapter: _FakeUserAdapter(sampleUserJson),
      );
      final cubit = UserCubit(UserApiService(client));

      await cubit.fetchUser(userId: 5);

      expect(cubit.state.status, UserStatus.loaded);
      final user = cubit.state.user!;
      expect(user.id, 5);
      expect(user.email, 'derek@gmail.com');
      expect(user.username, 'derek');
      expect(user.name.fullName, 'derek powell');
      expect(user.address.city, 'san Antonio');
      expect(user.address.number, 245);
      expect(user.address.geolocation.lat, '40.3467');
      expect(user.address.geolocation.long, '-40.1310');

      await cubit.close();
    });
  });

  group('hive_ce task CRUD', () {
    late Directory tempDir;
    late HiveTaskRepository repository;
    late HiveTaskCubit cubit;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('hive_ce_test_');
      repository = HiveTaskRepository();
      cubit = HiveTaskCubit(repository);
      await cubit.loadTasks(storagePath: tempDir.path);
    });

    tearDown(() async {
      await cubit.close();
      await repository.close();
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    test('creates, reads, updates, and deletes tasks with id and title', () async {
      expect(cubit.state.status, HiveTaskStatus.loaded);
      expect(cubit.state.tasks, isEmpty);

      await cubit.addTask('Buy milk');
      expect(cubit.state.tasks.length, 1);
      final created = cubit.state.tasks.first;
      expect(created.id, 0);
      expect(created.title, 'Buy milk');

      await cubit.updateTask(created.id, 'Buy oat milk');
      expect(cubit.state.tasks.first.id, created.id);
      expect(cubit.state.tasks.first.title, 'Buy oat milk');

      await cubit.deleteTask(created.id);
      expect(cubit.state.tasks, isEmpty);
    });

    testWidgets('HiveTaskPage adds and displays id and title', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<HiveTaskCubit>.value(
            value: cubit,
            child: const HiveTaskPage(),
          ),
        ),
      );

      await tester.enterText(find.byType(TextField), 'Write Hive CE test');
      await tester.runAsync(() async {
        await tester.tap(find.text('Add'));
        await Future<void>.delayed(const Duration(milliseconds: 50));
      });
      await tester.pumpAndSettle();

      expect(find.text('#0'), findsOneWidget);
      expect(find.text('Write Hive CE test'), findsOneWidget);

      await tester.runAsync(() async {
        await tester.tap(find.byTooltip('Delete task'));
        await Future<void>.delayed(const Duration(milliseconds: 50));
      });
      await tester.pumpAndSettle();
      expect(find.text('Write Hive CE test'), findsNothing);
    });
  });

  group('slang localization', () {
    testWidgets('switches text between English, Gujarati, and Hindi', (
      tester,
    ) async {
      await LocaleSettings.setLocale(AppLocale.en);
      await setupServiceLocator();

      await tester.pumpWidget(const FlutterPackageApp());
      await tester.pump(const Duration(milliseconds: 300));

      await tester.scrollUntilVisible(
        find.text('slang'),
        150,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.tap(find.text('slang'));
      await tester.pumpAndSettle();

      expect(find.byType(SlangPage), findsOneWidget);
      expect(find.text('Welcome to Flutter!'), findsOneWidget);

      await tester.tap(find.text('ગુજરાતી'));
      await tester.pumpAndSettle();
      expect(find.text('ફ્લટરમાં આપનું સ્વાગત છે!'), findsOneWidget);

      await tester.tap(find.text('हिन्दी'));
      await tester.pumpAndSettle();
      expect(find.text('फ़्लटर में आपका स्वागत है!'), findsOneWidget);

      await tester.tap(find.text('English'));
      await tester.pumpAndSettle();
      expect(find.text('Welcome to Flutter!'), findsOneWidget);
    });
  });

  group('connectivity_plus checker', () {
    testWidgets('checks Wi-Fi, shows Wi-Fi details, and checks Bluetooth', (
      tester,
    ) async {
      final cubit = ConnectivityCubit(
        checker: () async => [ConnectivityResult.wifi],
        wifiLoader: () async => const WifiDetails(
          name: 'Office_5G',
          bssid: '00:11:22:33:44:55',
          ip: '192.168.1.42',
          gateway: '192.168.1.1',
          submask: '255.255.255.0',
          broadcast: '192.168.1.255',
        ),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<ConnectivityCubit>.value(
            value: cubit,
            child: const ConnectivityPage(),
          ),
        ),
      );

      await tester.tap(find.text('Wi-Fi'));
      await tester.pumpAndSettle();
      expect(find.text('Wi-Fi is Connected'), findsOneWidget);
      expect(find.text('Connected Wi-Fi Details'), findsOneWidget);
      expect(find.text('Office_5G'), findsOneWidget);
      expect(find.text('192.168.1.42'), findsOneWidget);
      expect(find.text('192.168.1.1'), findsOneWidget);

      await tester.tap(find.text('Bluetooth'));
      await tester.pumpAndSettle();
      expect(find.text('Bluetooth is Not Connected'), findsOneWidget);

      await cubit.close();
    });
  });

  group('flutter_spinkit loaders', () {
    testWidgets('renders all 5 SpinKit loaders', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: SpinKitPage()),
      );

      expect(find.text('SpinKitWave'), findsOneWidget);
      expect(find.text('SpinKitFadingCircle'), findsOneWidget);
      expect(find.text('SpinKitPulse'), findsOneWidget);
      expect(find.text('SpinKitThreeBounce'), findsOneWidget);
      expect(find.text('SpinKitDoubleBounce'), findsOneWidget);
    });
  });

  group('firebase demo', () {
    testWidgets('creates account, logs in, and adds demo Firestore data', (
      tester,
    ) async {
      final cubit = FirebaseDemoCubit();

      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<FirebaseDemoCubit>.value(
            value: cubit,
            child: const FirebaseDemoPage(),
          ),
        ),
      );

      final fields = find.byType(TextField);
      await tester.enterText(fields.at(0), 'dev@example.com');
      await tester.enterText(fields.at(1), 'secret123');
      await tester.tap(find.text('Create Account'));
      await tester.pumpAndSettle();

      expect(find.text('Signed in as: dev@example.com'), findsOneWidget);

      await tester.tap(find.text('Logout'));
      await tester.pumpAndSettle();
      expect(find.text('Create Account'), findsOneWidget);

      await tester.enterText(fields.at(0), 'dev@example.com');
      await tester.enterText(fields.at(1), 'secret123');
      await tester.tap(find.text('Login'));
      await tester.pumpAndSettle();
      expect(find.text('Signed in as: dev@example.com'), findsOneWidget);

      final firestoreFields = find.byType(TextField);
      await tester.enterText(firestoreFields.at(0), 'First Note');
      await tester.enterText(firestoreFields.at(1), 'Stored in demo mode');
      await tester.tap(find.text('Add Data'));
      await tester.pumpAndSettle();

      expect(find.text('First Note'), findsOneWidget);
      expect(find.text('Stored in demo mode'), findsOneWidget);

      await cubit.close();
    });
  });

  group('permission_handler Camera & Gallery', () {
    testWidgets('requests camera/gallery permissions and displays picked photo', (
      tester,
    ) async {
      final cubit = PermissionCubit(
        requestPermission: (permission) async {
          if (permission == Permission.camera) {
            return PermissionStatus.granted;
          }
          return PermissionStatus.permanentlyDenied;
        },
        pickImage: (_) async => '/tmp/demo_photo.jpg',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<PermissionCubit>.value(
            value: cubit,
            child: const PermissionPage(),
          ),
        ),
      );

      await tester.tap(find.text('Request Camera'));
      await tester.pumpAndSettle();
      expect(find.text('Camera permission: Granted'), findsOneWidget);

      await tester.tap(find.text('Take Photo'));
      await tester.pumpAndSettle();
      expect(find.text('Photo captured from Camera'), findsOneWidget);
      expect(find.text('Selected Photo'), findsOneWidget);
      expect(find.text('/tmp/demo_photo.jpg'), findsOneWidget);

      await tester.tap(find.text('Request Gallery'));
      await tester.pumpAndSettle();
      expect(
        find.text('Gallery permission: Permanently Denied'),
        findsOneWidget,
      );
      expect(find.text('Open App Settings'), findsOneWidget);

      await cubit.close();
    });
  });

  group('device_info_plus details', () {
    testWidgets('loads and displays device properties', (tester) async {
      final cubit = DeviceInfoCubit(
        loader: () async => {
          'model': 'Pixel 9',
          'brand': 'Google',
          'version.release': '15',
        },
      );

      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<DeviceInfoCubit>.value(
            value: cubit,
            child: const DeviceInfoPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('model'), findsOneWidget);
      expect(find.text('Pixel 9'), findsOneWidget);
      expect(find.text('brand'), findsOneWidget);
      expect(find.text('Google'), findsOneWidget);

      await cubit.close();
    });
  });

  group('image_cropper pick, crop & save', () {
    testWidgets('picks, crops, and saves gallery image', (tester) async {
      final cubit = ImageCropCubit(
        pickGalleryImage: () async => '/tmp/picked.jpg',
        cropImage: (_) async => '/tmp/cropped.jpg',
        saveImage: (_) async => '/tmp/saved_cropped.jpg',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<ImageCropCubit>.value(
            value: cubit,
            child: const ImageCropPage(),
          ),
        ),
      );

      await tester.tap(find.text('Pick & Crop'));
      await tester.pumpAndSettle();
      expect(find.text('Cropped Image'), findsOneWidget);
      expect(find.text('/tmp/cropped.jpg'), findsOneWidget);

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Saved to: /tmp/saved_cropped.jpg'), findsOneWidget);
      expect(find.text('/tmp/saved_cropped.jpg'), findsOneWidget);

      await cubit.close();
    });
  });

  group('lottie animation', () {
    testWidgets('renders LottiePage and toggles Play/Pause', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: LottiePage()),
      );
      await tester.pump();

      expect(find.text('Lottie Animation'), findsOneWidget);
      expect(find.text('Pause'), findsOneWidget);
      expect(find.text('Restart'), findsOneWidget);
      expect(find.text('1.0x'), findsOneWidget);

      await tester.tap(find.text('Pause'));
      await tester.pump();
      expect(find.text('Play'), findsOneWidget);
    });
  });

  group('url_launcher external apps', () {
    testWidgets('launches email demo@gmail.com and custom links', (
      tester,
    ) async {
      final launchedUris = <Uri>[];
      final cubit = UrlLauncherCubit(
        launcher: (uri, mode) async {
          launchedUris.add(uri);
          return true;
        },
      );

      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<UrlLauncherCubit>.value(
            value: cubit,
            child: const UrlLauncherPage(),
          ),
        ),
      );

      await tester.tap(find.text('Send Email'));
      await tester.pumpAndSettle();
      expect(launchedUris.last.scheme, 'mailto');
      expect(launchedUris.last.path, 'demo@gmail.com');
      expect(find.text('Opened Send Email'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'pub.dev');
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(launchedUris.last.toString(), 'https://pub.dev');
      expect(find.text('Opened https://pub.dev'), findsOneWidget);

      await cubit.close();
    });
  });

  group('flutter_local_notifications', () {
    testWidgets('sends local notification and updates count', (tester) async {
      String? sentTitle;
      String? sentBody;
      final cubit = NotificationCubit(
        showNotification: ({
          required int id,
          required String title,
          required String body,
        }) async {
          sentTitle = title;
          sentBody = body;
        },
        cancelAll: () async {},
      );

      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<NotificationCubit>.value(
            value: cubit,
            child: const NotificationPage(),
          ),
        ),
      );

      await tester.tap(find.text('Send Local Notification'));
      await tester.pumpAndSettle();

      expect(sentTitle, 'Hello Flutter');
      expect(sentBody, 'This is a local notification demo.');
      expect(find.text('Sent count: 1'), findsOneWidget);
      expect(
        find.text('Notification #1 shown: "Hello Flutter"'),
        findsOneWidget,
      );

      await tester.tap(find.text('Clear All Notifications'));
      await tester.pumpAndSettle();
      expect(find.text('Cleared all notifications.'), findsOneWidget);

      await cubit.close();
    });
  });

  group('flutter_secure_storage', () {
    testWidgets('saves, displays, and deletes encrypted key-value pairs', (
      tester,
    ) async {
      final store = <String, String>{};
      final cubit = SecureStorageCubit(
        readAllFn: () async => Map<String, String>.from(store),
        writeFn: ({required String key, required String value}) async {
          store[key] = value;
        },
        deleteFn: ({required String key}) async {
          store.remove(key);
        },
        deleteAllFn: () async {
          store.clear();
        },
      );

      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<SecureStorageCubit>.value(
            value: cubit,
            child: const SecureStoragePage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(
        find.widgetWithText(TextField, 'Key'),
        'api_token',
      );
      await tester.enterText(
        find.widgetWithText(TextField, 'Secret Value'),
        'secret_123',
      );
      await tester.tap(find.text('Save Securely'));
      await tester.pumpAndSettle();

      expect(find.text('api_token'), findsOneWidget);
      expect(find.text('secret_123'), findsOneWidget);
      expect(find.text('Stored Keys (1)'), findsOneWidget);

      await tester.tap(find.byTooltip('Delete api_token'));
      await tester.pumpAndSettle();

      expect(find.text('Stored Keys (0)'), findsOneWidget);
      expect(find.text('No encrypted entries stored yet.'), findsOneWidget);

      await cubit.close();
    });
  });

  group('local_auth', () {
    testWidgets('checks biometric capabilities and authenticates', (
      tester,
    ) async {
      final cubit = LocalAuthCubit(
        isDeviceSupportedFn: () async => true,
        canCheckBiometricsFn: () async => true,
        getAvailableBiometricsFn: () async => [BiometricType.fingerprint],
        authenticateFn: ({
          required String localizedReason,
          bool biometricOnly = false,
        }) async => true,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<LocalAuthCubit>.value(
            value: cubit,
            child: const LocalAuthPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Locked'), findsOneWidget);
      expect(find.text('Yes'), findsNWidgets(2));
      expect(find.text('Fingerprint'), findsOneWidget);

      await tester.tap(find.text('Authenticate'));
      await tester.pumpAndSettle();

      expect(find.text('Unlocked'), findsOneWidget);
      expect(find.text('Authentication succeeded.'), findsOneWidget);

      await tester.tap(find.text('Lock'));
      await tester.pumpAndSettle();

      expect(find.text('Locked'), findsOneWidget);

      await cubit.close();
    });
  });

  group('pinput', () {
    testWidgets('renders 3 OTP box designs and verifies demo OTP', (
      tester,
    ) async {
      final cubit = PinputCubit();

      await tester.pumpWidget(
        MaterialApp(
          home: BlocProvider<PinputCubit>.value(
            value: cubit,
            child: const PinputPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('1. Rounded Outline'), findsOneWidget);
      expect(find.text('2. Soft Elevated Card'), findsOneWidget);
      expect(find.text('3. Minimalist Underline'), findsOneWidget);
      expect(find.byKey(const Key('pinput_rounded')), findsOneWidget);
      expect(find.byKey(const Key('pinput_filled')), findsOneWidget);
      expect(find.byKey(const Key('pinput_underline')), findsOneWidget);

      await tester.tap(find.text('Fill 1234'));
      await tester.pumpAndSettle();

      expect(find.text('Verified'), findsWidgets);
      expect(find.text('Entered: 1234'), findsWidgets);

      await tester.drag(find.byType(ListView), const Offset(0, -300));
      await tester.pumpAndSettle();

      expect(find.text('3. Minimalist Underline'), findsOneWidget);

      await tester.tap(find.byTooltip('Clear all OTP fields'));
      await tester.pumpAndSettle();

      expect(find.text('Verified'), findsNothing);
      expect(find.text('Entered: —'), findsWidgets);

      await cubit.close();
    });
  });
}

// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'router.dart';

/// generated route for
/// [AddDrugView]
class AddDrugRoute extends PageRouteInfo<void> {
  const AddDrugRoute({List<PageRouteInfo>? children})
    : super(AddDrugRoute.name, initialChildren: children);

  static const String name = 'AddDrugRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddDrugView();
    },
  );
}

/// generated route for
/// [AuthView]
class AuthRoute extends PageRouteInfo<void> {
  const AuthRoute({List<PageRouteInfo>? children})
    : super(AuthRoute.name, initialChildren: children);

  static const String name = 'AuthRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AuthView();
    },
  );
}

/// generated route for
/// [BluetoothView]
class BluetoothRoute extends PageRouteInfo<void> {
  const BluetoothRoute({List<PageRouteInfo>? children})
    : super(BluetoothRoute.name, initialChildren: children);

  static const String name = 'BluetoothRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BluetoothView();
    },
  );
}

/// generated route for
/// [BottomBarView]
class BottomBarRoute extends PageRouteInfo<void> {
  const BottomBarRoute({List<PageRouteInfo>? children})
    : super(BottomBarRoute.name, initialChildren: children);

  static const String name = 'BottomBarRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BottomBarView();
    },
  );
}

/// generated route for
/// [ChatListPageView]
class ChatListPageRoute extends PageRouteInfo<void> {
  const ChatListPageRoute({List<PageRouteInfo>? children})
    : super(ChatListPageRoute.name, initialChildren: children);

  static const String name = 'ChatListPageRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ChatListPageView();
    },
  );
}

/// generated route for
/// [ChatPageView]
class ChatPageRoute extends PageRouteInfo<ChatPageRouteArgs> {
  ChatPageRoute({
    Key? key,
    required MessageInit messageInit,
    List<PageRouteInfo>? children,
  }) : super(
         ChatPageRoute.name,
         args: ChatPageRouteArgs(key: key, messageInit: messageInit),
         initialChildren: children,
       );

  static const String name = 'ChatPageRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ChatPageRouteArgs>();
      return ChatPageView(key: args.key, messageInit: args.messageInit);
    },
  );
}

class ChatPageRouteArgs {
  const ChatPageRouteArgs({this.key, required this.messageInit});

  final Key? key;

  final MessageInit messageInit;

  @override
  String toString() {
    return 'ChatPageRouteArgs{key: $key, messageInit: $messageInit}';
  }
}

/// generated route for
/// [DashboardView]
class DashboardRoute extends PageRouteInfo<void> {
  const DashboardRoute({List<PageRouteInfo>? children})
    : super(DashboardRoute.name, initialChildren: children);

  static const String name = 'DashboardRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const DashboardView();
    },
  );
}

/// generated route for
/// [DiabetInformationsDetailView]
class DiabetInformationsDetailRoute
    extends PageRouteInfo<DiabetInformationsDetailRouteArgs> {
  DiabetInformationsDetailRoute({
    Key? key,
    required String title,
    required List<dynamic> details,
    List<PageRouteInfo>? children,
  }) : super(
         DiabetInformationsDetailRoute.name,
         args: DiabetInformationsDetailRouteArgs(
           key: key,
           title: title,
           details: details,
         ),
         initialChildren: children,
       );

  static const String name = 'DiabetInformationsDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DiabetInformationsDetailRouteArgs>();
      return DiabetInformationsDetailView(
        key: args.key,
        title: args.title,
        details: args.details,
      );
    },
  );
}

class DiabetInformationsDetailRouteArgs {
  const DiabetInformationsDetailRouteArgs({
    this.key,
    required this.title,
    required this.details,
  });

  final Key? key;

  final String title;

  final List<dynamic> details;

  @override
  String toString() {
    return 'DiabetInformationsDetailRouteArgs{key: $key, title: $title, details: $details}';
  }
}

/// generated route for
/// [DiabetInformationsListView]
class DiabetInformationsListRoute extends PageRouteInfo<void> {
  const DiabetInformationsListRoute({List<PageRouteInfo>? children})
    : super(DiabetInformationsListRoute.name, initialChildren: children);

  static const String name = 'DiabetInformationsListRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const DiabetInformationsListView();
    },
  );
}

/// generated route for
/// [ManualMeasurementView]
class ManualMeasurementRoute extends PageRouteInfo<void> {
  const ManualMeasurementRoute({List<PageRouteInfo>? children})
    : super(ManualMeasurementRoute.name, initialChildren: children);

  static const String name = 'ManualMeasurementRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ManualMeasurementView();
    },
  );
}

/// generated route for
/// [MeasurementView]
class MeasurementRoute extends PageRouteInfo<void> {
  const MeasurementRoute({List<PageRouteInfo>? children})
    : super(MeasurementRoute.name, initialChildren: children);

  static const String name = 'MeasurementRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MeasurementView();
    },
  );
}

/// generated route for
/// [ProfileView]
class ProfileRoute extends PageRouteInfo<void> {
  const ProfileRoute({List<PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfileView();
    },
  );
}

/// generated route for
/// [SplashView]
class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SplashView();
    },
  );
}

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kartal/kartal.dart';
import '../chat/view/chat_list_view.dart';
import '../dashboard/view/dashboard_view.dart';
import '../diabetInformations/view/diabet_infos_list.dart';
import '../measurement/view/measurement_view.dart';
import '../../../product/utils/size/widget_size.dart';
import '../profile/view/profile_view.dart';

enum _TabItems { home, measurement, diabetInfo, chat, person }

@RoutePage()
class BottomBarView extends StatefulWidget {
  const BottomBarView({super.key});

  @override
  State<BottomBarView> createState() => _BottomBarViewState();
}

class _BottomBarViewState extends State<BottomBarView> with TickerProviderStateMixin {
  late TabController _tabController;

  void _changePage(_TabItems value) {
    setState(() {
      _tabController.animateTo(value.index);
    });
  }

  Color? _activatedColor(_TabItems value) {
    return _tabController.index == value.index
        ? context.general.colorScheme.onSecondary
        : context.general.colorScheme.onSurface;
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _TabItems.values.length, vsync: this, initialIndex: 0);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _TabItems.values.length,
      child: Scaffold(
        extendBody: true,
        body: TabBarView(physics: const NeverScrollableScrollPhysics(), controller: _tabController, children: const [
          DashboardView(),
          MeasurementView(),
          DiabetInformationsListView(),
          ChatListPageView(),
          ProfileView()
        ]),
        bottomNavigationBar: ClipRRect(
          borderRadius: BorderRadius.vertical(top: context.border.normalRadius),
          child: BottomAppBar(
            notchMargin: WidgetSizes.spacingXsMid,
            child: SizedBox(
              child: Row(
                children: [
                  Expanded(
                      child: TextButton(
                          onPressed: () => _changePage(_TabItems.home),
                          child: Icon(FontAwesomeIcons.home, color: _activatedColor(_TabItems.home)))),
                  Expanded(
                      child: TextButton(
                          onPressed: () => _changePage(_TabItems.measurement),
                          child: Icon(FontAwesomeIcons.stethoscope, color: _activatedColor(_TabItems.measurement)))),
                  Expanded(
                      child: TextButton(
                          onPressed: () => _changePage(_TabItems.diabetInfo),
                          child: Icon(FontAwesomeIcons.info, color: _activatedColor(_TabItems.diabetInfo)))),
                  Expanded(
                      child: TextButton(
                          onPressed: () => _changePage(_TabItems.chat),
                          child: Icon(FontAwesomeIcons.solidComments, color: _activatedColor(_TabItems.chat)))),
                  Expanded(
                      child: TextButton(
                          onPressed: () => _changePage(_TabItems.person),
                          child: Icon(FontAwesomeIcons.solidUser, color: _activatedColor(_TabItems.person)))),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

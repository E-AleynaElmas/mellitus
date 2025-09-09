part of '../dashboard_view.dart';

extension BarChartView on DashboardView {
  Widget barChartSleep(BuildContext context, cubit) {
    return Padding(
      padding: const PagePadding.all(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Uyku', style: context.general.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(borderRadius: const GeneralRadius.allLow(), color: Colors.teal.shade100),
                  child: const Icon(Icons.bed_outlined, color: Colors.teal, size: 20)),
            ],
          ),
          context.sized.emptySizedHeightBoxLow,
          context.sized.emptySizedHeightBoxLow,
          Expanded(
            child: BarChart(mainBarData(context, cubit)),
          ),
        ],
      ),
    );
  }

  BarChartGroupData makeGroupData(
    int x,
    double y, {
    Color barColor = Colors.teal, //Color(0xff81e5cd), //dolu olan kısım
    double width = 5,
    List<int> showTooltips = const [],
  }) {
    return BarChartGroupData(
        x: x,
        barRods: [
          BarChartRodData(
            toY: y,
            color: barColor,
            width: width,
            borderSide: const BorderSide(color: Colors.white, width: 0),
            backDrawRodData: BackgroundBarChartRodData(show: true, toY: 12, color: Colors.grey.withValues(alpha: 0.15)),
          ),
        ],
        showingTooltipIndicators: showTooltips);
  }

  List<BarChartGroupData> showingGroups(context, cubit) =>
      List.generate(cubit.sleepData.values.length < 7 ? cubit.sleepData.values.length : 7, (i) {
        switch (i) {
          case 0:
            return makeGroupData(0, cubit.sleepData.values.elementAt(0) / 60);
          case 1:
            return makeGroupData(1, cubit.sleepData.values.elementAt(1) / 60);
          case 2:
            return makeGroupData(2, cubit.sleepData.values.elementAt(2) / 60);
          case 3:
            return makeGroupData(3, cubit.sleepData.values.elementAt(3) / 60);
          case 4:
            return makeGroupData(4, cubit.sleepData.values.elementAt(4) / 60);
          case 5:
            return makeGroupData(5, cubit.sleepData.values.elementAt(5) / 60);
          case 6:
            return makeGroupData(6, cubit.sleepData.values.elementAt(6) / 60);
          default:
            return throw Error();
        }
      });

  BarChartData mainBarData(context, cubit) {
    return BarChartData(
      barTouchData: BarTouchData(
        touchTooltipData: BarTouchTooltipData(getTooltipItem: (group, groupIndex, rod, rodIndex) {
          return BarTooltipItem(
            cubit.sleepData.keys.elementAt(groupIndex) + '\n',
            const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
            children: <TextSpan>[
              TextSpan(
                text: (rod.toY - 1).toString(),
                style: const TextStyle(color: Colors.yellow, fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ],
          );
        }),
      ),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
      ),
      borderData: FlBorderData(show: false),
      barGroups: showingGroups(context, cubit),
      gridData: FlGridData(show: false),
    );
  }
}

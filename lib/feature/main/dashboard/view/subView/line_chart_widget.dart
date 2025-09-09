part of '../dashboard_view.dart';

extension LineChartView on DashboardView {
  Widget lineChartStep(BuildContext context, cubit) {
    return Padding(
      padding: const PagePadding.all(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Adım', style: context.general.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(borderRadius: const GeneralRadius.allLow(), color: Colors.red.shade100),
                  child: const Icon(FontAwesomeIcons.shoePrints, color: Colors.red, size: 17)),
            ],
          ),
          context.sized.emptySizedHeightBoxLow,
          context.sized.emptySizedHeightBoxLow,
          Expanded(child: cubit.stepData != {} ? LineChart(mainData(context, cubit)) : const Text('yok')),
          context.sized.emptySizedHeightBoxLow,
          context.sized.emptySizedHeightBoxLow,
          Text(
              cubit.stepData.values.isNotEmpty
                  ? ((cubit.stepData.values.reduce((a, b) => a + b) / cubit.stepData.values.length)
                          .toStringAsExponential(3)
                          .toString()
                          .split('e')[0]) +
                      ' adım'
                  : '0 adım',
              style: context.general.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold))
        ],
      ),
    );
  }

  LineChartData mainData(context, cubit) {
    List<Color> gradientColors = [Colors.red, Colors.red.shade400];

    return LineChartData(
      gridData: FlGridData(show: false),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
      ),
      borderData: FlBorderData(show: true, border: Border.all(color: Colors.transparent, width: 1)),
      minX: 0,
      maxX: 12,
      minY: cubit.stepData.values.isNotEmpty ? cubit.stepData.values.reduce((a, b) => a < b ? a : b) : 0,
      maxY: cubit.stepData.values.isNotEmpty ? cubit.stepData.values.reduce((a, b) => a > b ? a : b) : 0,
      lineBarsData: [
        cubit.stepData.values.isNotEmpty
            ? LineChartBarData(
                spots: List<FlSpot>.generate(cubit.stepData.values.length < 7 ? cubit.stepData.values.length : 7, (i) {
                  return FlSpot(i * 2.toDouble(), cubit.stepData.values.elementAt(i));
                }),
                isCurved: true,
                gradient: LinearGradient(
                  colors: gradientColors,
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                barWidth: 5,
                isStrokeCapRound: true,
                dotData: FlDotData(
                  show: false,
                ),
                belowBarData: BarAreaData(
                  show: true,
                  gradient: LinearGradient(
                      colors: gradientColors.map((color) => color.withValues(alpha: 0.3)).toList(),
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight),
                ),
              )
            : LineChartBarData()
      ],
    );
  }
}

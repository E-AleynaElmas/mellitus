import '../service/user_state.dart';
import 'package:provider/provider.dart';

mixin CalculateDailyGoals {
  int dailyTotalCalorie(context) {
    var steps = Provider.of<UserProvider>(context, listen: false).currentUser?.numberOfSteps ?? 0;
    return (steps * 0.05).toInt();
  }

  double calculateWaterPercentage(context, amount) {
    var dailyWater = Provider.of<UserProvider>(context, listen: false).currentUser?.amountOfWater ?? 0;
    var amountMl = amount;
    return (amountMl / dailyWater);
  }


}

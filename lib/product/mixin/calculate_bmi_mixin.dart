import 'package:provider/provider.dart';

import '../service/user_state.dart';

mixin CalculateBMI {
  double findBMIValue(weight, height) {
    var height2 = height / 100;
    var bmi = (weight / (height2 * height2));

    return double.parse(bmi.toStringAsFixed(2));
  }

  String bmiMessage(weight, height) {
    var bmi = findBMIValue(weight, height);
    var message = '';
    if (bmi < 18.5) {
      message = "Olması gereken kilonuzun altındasınız";
    } else if (bmi < 25) {
      message = 'İdeal kilo aralığındasınız, tebrikler!';
    } else if (bmi < 30) {
      message = 'Maalesef olması gereken kilonun üzerindesiniz.';
    } else {
      message = 'Olması gereken kilonun çok üstündesiniz. Sağlığınız için diyetisyene gitmelisiniz.';
    }

    return message;
  }

  double findIdealWeight(weight, height) {
    var height2 = height / 100;
    var weight1 = 18.5 * (height2 * height2);
    var weight2 = 24.9 * (height2 * height2);

    return double.parse(((weight1 + weight2) / 2).toStringAsFixed(1));
  }

  int calculateDailyCalories(context) {
    var calPoint = 0;
    var userStep = Provider.of<UserProvider>(context, listen: false).currentUser?.numberOfSteps ?? 0;
    if (userStep <= 7000) {
      calPoint = 3;
    } else if (userStep <= 10000) {
      calPoint = 5;
    } else {
      calPoint = 7;
    }

    var dailyCalorie =
        ((Provider.of<UserProvider>(context, listen: false).currentUser?.weight ?? 0) * 0.9 * 24).toInt() +
            (calPoint * 100);
    return dailyCalorie;
  }
}

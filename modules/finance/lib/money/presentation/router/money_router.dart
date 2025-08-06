import 'package:flutter/material.dart';

abstract class MoneyRouter {
  void navigateToUpcoming(BuildContext context);
  void navigateToTransaction(BuildContext context);
  void navigateToBack(BuildContext context);
  void navigateToProfile(BuildContext context);
}

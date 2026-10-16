import 'package:account/account.dart';

abstract interface class HelpSupportRepository {
  Future<List<FaqItemModel>> getFaq();

  Future<void> sendSupportRequest(SendSupportRequestParams params);
}

import 'package:cvscore/core/api/api_keys.dart';

class SendTextRequest {
  final String text;

  const SendTextRequest({required this.text});

  Map<String, dynamic> toJson() => {
        ApiKeys.cvText: text,
      };
}

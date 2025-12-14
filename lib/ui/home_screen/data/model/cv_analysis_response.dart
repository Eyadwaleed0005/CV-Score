import 'package:cvscore/core/api/api_keys.dart';

class CvAnalysisResponse {
  final String result;

  const CvAnalysisResponse({required this.result});

  factory CvAnalysisResponse.fromJson(Map<String, dynamic> json) {
    return CvAnalysisResponse(
      result: (json[ApiKeys.cvResult] ?? '').toString(),
    );
  }
}

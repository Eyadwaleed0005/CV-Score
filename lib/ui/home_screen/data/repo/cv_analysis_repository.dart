import 'package:cvscore/core/dio_helper/dio_error_handler.dart';
import 'package:dio/dio.dart';
import 'package:cvscore/core/api/end_points.dart';
import 'package:cvscore/core/dio_helper/dio_helper.dart';
import 'package:cvscore/ui/home_screen/data/model/cv_analysis_response.dart';
import 'package:cvscore/ui/home_screen/data/model/send_text_request.dart';

class CvAnalysisRepository {
  const CvAnalysisRepository();

  Future<CvAnalysisResponse> analyzeCv(SendTextRequest request) async {
    try {
      final Response response = await DioHelper.postData(
        url: EndPoints.sendCvText,
        data: request.toJson(),
      );

      return CvAnalysisResponse.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw DioExceptionHandler.handleDioError(e);
    } catch (e) {
      throw e.toString();
    }
  }
}


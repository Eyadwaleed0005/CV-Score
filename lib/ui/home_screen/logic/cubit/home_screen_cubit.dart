import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:cvscore/ui/home_screen/data/model/cv_analysis_response.dart';
import 'package:cvscore/ui/home_screen/data/model/send_text_request.dart';
import 'package:cvscore/ui/home_screen/data/repo/cv_analysis_repository.dart';

part 'home_screen_state.dart';

class HomeScreenCubit extends Cubit<HomeScreenState> {
  HomeScreenCubit({CvAnalysisRepository? repository})
    : _repository = repository ?? const CvAnalysisRepository(),
      super(const HomeInitial());

  final CvAnalysisRepository _repository;

  Future<void> sendText(String text) async {
    if (text.trim().isEmpty) return;
    emit(const HomeLoading());
    try {
      final response = await _repository.analyzeCv(SendTextRequest(text: text));
      emit(HomeSuccess(response));
    } catch (e) {
      emit(HomeFailure(e.toString()));
    }
  }
}

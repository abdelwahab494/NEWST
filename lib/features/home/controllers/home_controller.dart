import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:newst/imports.dart';

class HomeController extends ChangeNotifier {
  final ApiService apiService = ApiService();
  List<ArticleModel> _everything = [];
  List<ArticleModel> _topHeadlines = [];
  String? _errorMessage;
  RequestStatusEnum _everythingStatus = RequestStatusEnum.loaded;
  RequestStatusEnum _topHeadlinesStatus = RequestStatusEnum.loaded;
  final List<String> _categories = [
    "general",
    "business",
    "entertainment",
    "health",
    "science",
    "sports",
    "technology",
  ];
  String? _selectedCategory = "general";

  List<ArticleModel> get everything => _everything;
  List<ArticleModel> get topHeadlines => _topHeadlines;
  String? get errorMessage => _errorMessage;
  RequestStatusEnum get everythingStatus => _everythingStatus;
  RequestStatusEnum get topHeadlinesStatus => _topHeadlinesStatus;
  List<String> get categories => _categories;
  String? get selectedCategory => _selectedCategory;

  set selectedCategory(String? value) {
    _selectedCategory = value;
    getTopHeadlines();
    notifyListeners();
  }

  HomeController() {
    getEverything();
    getTopHeadlines();
  }

  Future<void> getEverything() async {
    try {
      _everythingStatus = RequestStatusEnum.loading;
      notifyListeners();

      final NewsModel everythingModel = await apiService.get(
        endPoint: ApiConfigs.everything,
        params: {"language": "en"},
      );
      _everything = everythingModel.articles;
      _everythingStatus = RequestStatusEnum.loaded;
    } catch (e) {
      _everythingStatus = RequestStatusEnum.error;
    }
    notifyListeners();
  }

  Future<void> getTopHeadlines() async {
    try {
      _topHeadlinesStatus = RequestStatusEnum.loading;
      notifyListeners();

      final NewsModel topHeadlinesModel = await apiService.get(
        endPoint: ApiConfigs.topHeadlines,
        params: {"category": _selectedCategory},
      );
      _topHeadlines = topHeadlinesModel.articles;
      _topHeadlinesStatus = RequestStatusEnum.loaded;
    } catch (e) {
      _topHeadlinesStatus = RequestStatusEnum.error;
    }
    notifyListeners();
  }
}



class HomeState extends Equatable {
  final List<ArticleModel> everything;
  final List<ArticleModel> topHeadlines;
  final RequestStatusEnum everythingStatus;
  final RequestStatusEnum topHeadlinesStatus;
  final String? errorMessage;
  final String selectedCategory;

  const HomeState({
    required this.everything,
    required this.topHeadlines,
    required this.everythingStatus,
    required this.topHeadlinesStatus,
    required this.selectedCategory,
    this.errorMessage,
  });

  factory HomeState.initial() {
    return const HomeState(
      everything: [],
      topHeadlines: [],
      everythingStatus: RequestStatusEnum.loading,
      topHeadlinesStatus: RequestStatusEnum.loading,
      selectedCategory: "general",
      errorMessage: null,
    );
  }

  HomeState copyWith({
    List<ArticleModel>? everything,
    List<ArticleModel>? topHeadlines,
    RequestStatusEnum? everythingStatus,
    RequestStatusEnum? topHeadlinesStatus,
    String? selectedCategory,
    String? errorMessage,
  }) {
    return HomeState(
      everything: everything ?? this.everything,
      topHeadlines: topHeadlines ?? this.topHeadlines,
      everythingStatus: everythingStatus ?? this.everythingStatus,
      topHeadlinesStatus: topHeadlinesStatus ?? this.topHeadlinesStatus,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        everything,
        topHeadlines,
        everythingStatus,
        topHeadlinesStatus,
        selectedCategory,
        errorMessage,
      ];
}

class HomeCubit extends Cubit<HomeState> {
  final ApiService apiService;

  HomeCubit(this.apiService) : super(HomeState.initial()) {
    getEverything();
    getTopHeadlines();
  }

  final List<String> categories = const [
    "general",
    "business",
    "entertainment",
    "health",
    "science",
    "sports",
    "technology",
  ];

  Future<void> getEverything() async {
    try {
      emit(state.copyWith(
        everythingStatus: RequestStatusEnum.loading,
      ));

      final NewsModel everythingModel = await apiService.get(
        endPoint: ApiConfigs.everything,
        params: {"language": "en"},
      );

      emit(state.copyWith(
        everything: everythingModel.articles,
        everythingStatus: RequestStatusEnum.loaded,
      ));
    } catch (e) {
      emit(state.copyWith(
        everythingStatus: RequestStatusEnum.error,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> getTopHeadlines() async {
    try {
      emit(state.copyWith(
        topHeadlinesStatus: RequestStatusEnum.loading,
      ));

      final NewsModel topHeadlinesModel = await apiService.get(
        endPoint: ApiConfigs.topHeadlines,
        params: {"category": state.selectedCategory},
      );

      emit(state.copyWith(
        topHeadlines: topHeadlinesModel.articles,
        topHeadlinesStatus: RequestStatusEnum.loaded,
      ));
    } catch (e) {
      emit(state.copyWith(
        topHeadlinesStatus: RequestStatusEnum.error,
        errorMessage: e.toString(),
      ));
    }
  }

  void changeCategory(String category) {
    emit(state.copyWith(selectedCategory: category));
    getTopHeadlines();
  }
}

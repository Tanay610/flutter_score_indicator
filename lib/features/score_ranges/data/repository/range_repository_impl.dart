
import '../../../../core/errors/app_exception.dart';
import '../../domain/entities/range_entity.dart';
import '../../domain/repository/range_repository.dart';
import '../datasources/range_api_service.dart';

class RangeRepositoryImpl implements RangeRepository {
  final RangeApiService apiService;

  RangeRepositoryImpl({required this.apiService});

  @override
  Future<List<RangeEntity>> fetchRanges() async {
    try {
      final response = await apiService.fetchRanges();
      return response.map((model) => model.toEntity()).toList();
    } on NetworkException {
      rethrow;
    } on ServerException {
      rethrow;
    } catch (e) { 
     throw UnknownException(
        'Failed to load ranges: ${e.toString()}',
      );
    }
  }
}
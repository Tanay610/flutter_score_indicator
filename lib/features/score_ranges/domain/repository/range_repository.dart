
import '../../../../core/errors/app_exception.dart';
import '../entities/range_entity.dart';

abstract class RangeRepository {
  Future<List<RangeEntity>> fetchRanges();
}

class RangeRepositoryFailure extends AppException {
  const RangeRepositoryFailure(super.message, [super.code]);
}
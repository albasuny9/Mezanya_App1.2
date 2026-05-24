import 'package:mezanya/features/lent/data/data_sources/abstract/lent_local_data_source.dart';
import 'package:mezanya/features/lent/domain/entities/lent_record_entity.dart';
import 'package:mezanya/features/lent/domain/repositories/lent_repository.dart';

class LentRepositoryImpl implements LentRepository {
  LentRepositoryImpl(this._dataSource);

  final LentLocalDataSource _dataSource;

  @override
  Future<List<LentRecordEntity>> getLentRecords() {
    return _dataSource.getLentRecords();
  }

  @override
  Future<void> saveLentRecords(List<LentRecordEntity> records) {
    return _dataSource.saveLentRecords(records);
  }
}

import 'package:mezanya/features/lent/domain/entities/lent_record_entity.dart';

abstract class LentLocalDataSource {
  Future<List<LentRecordEntity>> getLentRecords();

  Future<void> saveLentRecords(List<LentRecordEntity> records);
}

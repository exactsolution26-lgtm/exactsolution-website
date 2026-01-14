import 'package:khata_book/features/khata/model/khata_entry.dart';

abstract class KhataRepository {
  Future<List<KhataEntry>> listEntries();
  Future<void> addEntry(KhataEntry entry);
  Future<void> deleteEntry(String id);
}


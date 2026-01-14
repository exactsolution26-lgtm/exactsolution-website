import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khata_book/core/db/app_database.dart';
import 'package:khata_book/features/khata/data/khata_repository.dart';
import 'package:khata_book/features/khata/data/khata_repository_sqlite.dart';
import 'package:khata_book/features/khata/model/khata_entry.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase.instance;
});

final khataRepositoryProvider = Provider<KhataRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return KhataRepositorySqlite(db);
});

final khataEntriesProvider =
    AsyncNotifierProvider<KhataEntriesNotifier, List<KhataEntry>>(
  KhataEntriesNotifier.new,
);

class KhataEntriesNotifier extends AsyncNotifier<List<KhataEntry>> {
  @override
  Future<List<KhataEntry>> build() async {
    final repo = ref.watch(khataRepositoryProvider);
    return repo.listEntries();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(build);
  }

  Future<void> add(KhataEntry entry) async {
    final repo = ref.read(khataRepositoryProvider);
    await repo.addEntry(entry);
    await refresh();
  }

  Future<void> remove(String id) async {
    final repo = ref.read(khataRepositoryProvider);
    await repo.deleteEntry(id);
    await refresh();
  }
}


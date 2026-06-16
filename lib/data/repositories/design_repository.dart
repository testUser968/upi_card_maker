import 'package:get/get.dart';
import 'package:upi_card_maker/core/services/storage_service.dart';
import 'package:upi_card_maker/data/models/design_model.dart';
import 'package:uuid/uuid.dart';

class DesignRepository extends GetxService {
  final StorageService _storage = Get.find<StorageService>();
  final RxList<DesignModel> designs = <DesignModel>[].obs;
  final _uuid = const Uuid();

  @override
  void onInit() {
    super.onInit();
    loadDesigns();
  }

  void loadDesigns() {
    designs.value = _storage.getAllDesigns();
  }

  List<DesignModel> getByType(String type) {
    if (type == 'all') return List<DesignModel>.from(designs);
    return designs.where((d) => d.designType == type).toList();
  }

  List<DesignModel> getRecent({int limit = 5}) {
    final sorted = List<DesignModel>.from(designs)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted.take(limit).toList();
  }

  Future<void> saveDesign(DesignModel design) async {
    await _storage.saveDesign(design);
    loadDesigns();
  }

  Future<void> updateDesign(DesignModel design) async {
    await _storage.saveDesign(design);
    loadDesigns();
  }

  Future<void> deleteDesign(String id) async {
    await _storage.deleteDesign(id);
    loadDesigns();
  }

  Future<DesignModel> duplicateDesign(DesignModel design) async {
    final copy = design.copyWith(
      id: _uuid.v4(),
      title: '${design.title} (Copy)',
      createdAt: DateTime.now(),
    );
    await saveDesign(copy);
    return copy;
  }

  Future<void> renameDesign(String id, String newTitle) async {
    final design = _storage.getDesign(id);
    if (design == null) return;
    await updateDesign(design.copyWith(title: newTitle.trim()));
  }
}

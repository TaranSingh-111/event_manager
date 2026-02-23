import 'package:get/get.dart';

class AttenderController extends GetxController{
  final isLoading = false.obs;
  final events = <String>[].obs;

  @override
  void onInit(){
    super.onInit();
    loadData();
  }

  void loadData()async{
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));
    events.assignAll(['Event1', 'Event2', 'Event3']);
    isLoading.value = false;
  }
}
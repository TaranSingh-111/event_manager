import 'package:get/get.dart';

class OrganiserController extends GetxController{
  final isLoading = false.obs;
  final events =<String>[].obs;
  final attenders = <String>[].obs;

  @override
  void onInit(){
    super.onInit();
    loadData();
  }

  void loadData() async{
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));
    events.assignAll(['Event1', 'Event2']);
    attenders.assignAll(['Attender1', 'Attender2']);
    isLoading.value = false;
  }

  void addEvent(String name){
    events.add(name);
  }

  void addAttender(String name){
    attenders.add(name);
  }
}
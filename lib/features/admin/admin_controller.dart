import 'package:get/get.dart';

class AdminController extends GetxController{
  final isLoading = false.obs;
  final organisers = <String>[].obs;
  final attenders = <String>[].obs;

  @override
  void onInit(){
    super.onInit();
    loadData();
  }

  void loadData() async{
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));
    organisers.assignAll(['Organiser 1', 'Organiser 2']);
    attenders.assignAll(['Attender 1', 'Attender 2']);
    isLoading.value = false;
  }

  void addOrganiser(String name){
    organisers.add(name);
  }
  void addAttender(String name){
    attenders.add(name);
  }
}
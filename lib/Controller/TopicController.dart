import 'package:get/get.dart';
import '../Modal/TopicModal.dart';
import '../Utility/App_Snackbar.dart';
import '../Utility/api.dart';

class TopicController extends GetxController {
  RxList<TopicModel> topicList = <TopicModel>[].obs;
  RxBool isLoading = true.obs;


  void fetchTopics(String batchId) async {
    try {
      isLoading.value = true;
      final topics = await Api.fetchTopicsByBatch(batchId);
      topicList.assignAll(topics);
    } catch (e) {
      AppSnackbar.show(
        title: "Failed Load",
        message: e.toString(),
        type: SnackbarType.error,
      );
    } finally {
      isLoading.value = false;
    }
  }
}

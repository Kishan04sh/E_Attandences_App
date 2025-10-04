import 'package:get/get.dart';
import '../Modal/StudentModal.dart';
import '../Modal/TeacherBatchesModal.dart';
import '../Utility/App_Snackbar.dart';
import '../Utility/api.dart';

class BatchController extends GetxController {
  var isLoading = true.obs;
  var batchList = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    fetchBatches();
    super.onInit();
  }

  void fetchBatches() async {
    try {
      isLoading.value = true;
      final batches = await Api.loadBatches();
      batchList.assignAll(batches);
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

/// *****************************************************************

class TeacherBatchController extends GetxController {
  var batchList = <TeacherBatch>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    fetchBatches();
    super.onInit();
  }

  void fetchBatches() async {
    isLoading.value = true;
    try {
      final batches = await Api.fetchBatchesByTeacher();
      batchList.value = batches;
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


/// *************************************************************888
///
///


class EventController extends GetxController {
  var events = <Event>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    fetchEvents();
    super.onInit();
  }

  void fetchEvents() async {
    try {
      isLoading(true);
      final result = await Api().fetchEvents();
      events.value = result;
    } catch (e) {
      AppSnackbar.show(
        title: "Failed Load",
        message: e.toString(),
        type: SnackbarType.error,
      );
    } finally {
      isLoading(false);
    }
  }
}

//////////////////////////////////////////////


//
// class TopicController extends GetxController {
//   var isLoading = false.obs;
//   var topicList = <TopicModel>[].obs;
//
//   void fetchTopics(String batchId) async {
//     try {
//       isLoading.value = true;
//       final topics = await Api.fetchTopicsByBatch(batchId);
//       topicList.assignAll(topics);
//     } catch (e) {
//       AppSnackbar.show(
//         title: "Failed Load",
//         message: e.toString(),
//         type: SnackbarType.error,
//       );
//     } finally {
//       isLoading.value = false;
//     }
//   }
// }

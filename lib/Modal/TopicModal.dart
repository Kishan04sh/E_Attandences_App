class TopicModel {
  final String topicId;
  final String uploadedResources;
  final String topicName;
  final String subtopicName;
  final String batchId;
  final String createdOn;
  final String subjectId;
  final String subjectName;

  TopicModel({
    required this.topicId,
    required this.uploadedResources,
    required this.topicName,
    required this.subtopicName,
    required this.batchId,
    required this.createdOn,
    required this.subjectId,
    required this.subjectName,
  });

  factory TopicModel.fromJson(Map<String, dynamic> json) {
    return TopicModel(
      topicId: json['topicId'],
      uploadedResources: json['uploadedResources'] ?? '',
      topicName: json['topicName'],
      subtopicName: json['subtopicName'],
      batchId: json['batchId'],
      createdOn: json['createdOn'],
      subjectId: json['subjectId'],
      subjectName: json['subjectName'],
    );
  }
}

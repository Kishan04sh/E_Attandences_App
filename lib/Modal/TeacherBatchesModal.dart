class TeacherBatch {
  final String teacherId;
  final String teacherName;
  final String teacherEmail;
  final String teacherNumber;
  final String batchName;
  final String batchId;
  final String totalFees;
  final String createdOn;
  final String status;

  TeacherBatch({
    required this.teacherId,
    required this.teacherName,
    required this.teacherEmail,
    required this.teacherNumber,
    required this.batchName,
    required this.batchId,
    required this.totalFees,
    required this.createdOn,
    required this.status,
  });

  factory TeacherBatch.fromJson(Map<String, dynamic> json) {
    return TeacherBatch(
      teacherId: json['teacherId'],
      teacherName: json['teacherName'],
      teacherEmail: json['teacherEmail'],
      teacherNumber: json['teacherNumber'],
      batchName: json['batchName'],
      batchId: json['batchId'],
      totalFees: json['totalFees'],
      createdOn: json['createdOn'],
      status: json['status'],
    );
  }
}


/// **************************************************88

class Event {
  final String eventId;
  final String venue;
  final String participationRequirement;
  final String detail;
  final String title;
  final String eventDate;

  Event({
    required this.eventId,
    required this.venue,
    required this.participationRequirement,
    required this.detail,
    required this.title,
    required this.eventDate,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      eventId: json['eventId'],
      venue: json['venue'],
      participationRequirement: json['participationRequirement'],
      detail: json['detail'],
      title: json['title'],
      eventDate: json['eventDate'],
    );
  }
}



/// ************************************************


class Notice {
  final String title;
  final String publisedOn;
  final String validTill;
  final String noticeDetail;
  final String status;

  Notice({
    required this.title,
    required this.publisedOn,
    required this.validTill,
    required this.noticeDetail,
    required this.status,
  });

  factory Notice.fromJson(Map<String, dynamic> json) {
    return Notice(
      title: json['title'],
      publisedOn: json['publised_on'],
      validTill: json['valid_till'],
      noticeDetail: json['notice_detail'],
      status: json['status'],
    );
  }
}

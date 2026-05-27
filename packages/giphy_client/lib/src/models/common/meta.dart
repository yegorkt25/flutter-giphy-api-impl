class Meta {
  final String? msg;
  final int? status;
  final String? responseId;

  const Meta({this.msg, this.status, this.responseId});

  factory Meta.fromJson(Map<String, dynamic> json) {
    return Meta(
      msg: json['msg'],
      status: json['status'],
      responseId: json['response_id'],
    );
  }
}

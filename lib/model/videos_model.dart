class VideoResponse {
  final List<VideoData> data;
  final String message;
  final int code;

  VideoResponse({
    required this.data,
    required this.message,
    required this.code,
  });

  factory VideoResponse.fromJson(Map<String, dynamic> json) {
    var dataList = json['data'] as List<dynamic>? ?? [];
    return VideoResponse(
      data: (json['data'] as List<dynamic>)
          .map((item) => VideoData.fromJson(item))
          .toList(),
      message: json['message'] ?? '',
      code: json['code'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.map((video) => video.toJson()).toList(),
      'message': message,
      'code': code,
    };
  }
}

class VideoData {
  final int id;
  final String title;
  final String duration;
  final String url;
  final String poster;

  VideoData({
    required this.id,
    required this.title,
    required this.duration,
    required this.url,
    required this.poster,
  });

  factory VideoData.fromJson(Map<String, dynamic> json) {
    return VideoData(
      id: json['id'],
      title: json['title'] ?? '',
      duration: json['duration'] ?? '',
      url: json['url'] ?? '',
      poster: json['poster'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'duration': duration,
      'url': url,
      'poster': poster,
    };
  }
}

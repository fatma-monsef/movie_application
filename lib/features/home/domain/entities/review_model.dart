class Review {
  final String id;
  final String userName;
  final String comment;
  final double rating; 
  final DateTime date;
  final String? userImage;

  Review({
    required this.id,
    required this.userName,
    required this.comment,
    required this.rating,
    required this.date,
    this.userImage,
  });

 factory Review.fromJson(Map<String, dynamic> json) {
  return Review(
    id: json['id'] ?? '',
    userName: json['author'] ?? '',
    comment: json['content'] ?? '',
    rating: (json['author_details']?['rating'] ?? 0).toDouble(),
    date: DateTime.parse(json['created_at'] ?? DateTime.now().toIso8601String()),
    userImage: json['author_details']?['avatar_path'],
  );
}

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userName': userName,
      'comment': comment,
      'rating': rating,
      'date': date.toIso8601String(),
      'userImage': userImage,
    };
  }
}


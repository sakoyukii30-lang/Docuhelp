
class ScannedDoc {
  final String title;
  final String text;
  final String date;

  ScannedDoc({required this.title, required this.text, required this.date});

  Map<String, dynamic> toJson() => {
    'title': title,
    'text': text,
    'date': date,
  };

  factory ScannedDoc.fromJson(Map<String, dynamic> json) {
    return ScannedDoc(
      title: json['title'],
      text: json['text'],
      date: json['date'],
    );
  }
}

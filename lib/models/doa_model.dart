class DoaModel {
  final int? id;
  final String title;
  final String arab;
  final String latin;
  final String meaning;

  DoaModel({
    this.id,
    required this.title,
    required this.arab,
    required this.latin,
    required this.meaning,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'arab': arab,
      'latin': latin,
      'meaning': meaning,
    };
  }

  factory DoaModel.fromMap(Map<String, dynamic> map) {
    return DoaModel(
      id: map['id'],
      title: map['title'],
      arab: map['arab'],
      latin: map['latin'],
      meaning: map['meaning'],
    );
  }
}
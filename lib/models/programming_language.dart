class ProgrammingLanguage {
  final String id;
  final String name;
  final String creator;
  final int year;
  final String type;
  final String description;
  final String codeSample;
  bool isFavorite;

  ProgrammingLanguage({
    required this.id,
    required this.name,
    required this.creator,
    required this.year,
    required this.type,
    required this.description,
    required this.codeSample,
    this.isFavorite = false,
  });

  // Convert a ProgrammingLanguage object into a Map.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'creator': creator,
      'year': year,
      'type': type,
      'description': description,
      'codeSample': codeSample,
      'isFavorite': isFavorite ? 1 : 0,
    };
  }

  factory ProgrammingLanguage.fromMap(Map<String, dynamic> map) {
    return ProgrammingLanguage(
      id: map['id'],
      name: map['name'],
      creator: map['creator'],
      year: map['year'],
      type: map['type'],
      description: map['description'],
      codeSample: map['codeSample'],
      isFavorite: map['isFavorite'] == 1,
    );
  }
}
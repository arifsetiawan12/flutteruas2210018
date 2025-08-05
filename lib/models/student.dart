class Student {
  final int? id;
  final String nama;
  final String nobp;

  Student({
    this.id,
    required this.nama,
    required this.nobp,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'],
      nama: json['nama'],
      nobp: json['nobp'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nama': nama,
      'nobp': nobp,
    };
  }

  @override
  String toString() {
    return 'Student(id: $id, nama: $nama, nobp: $nobp)';
  }
} 
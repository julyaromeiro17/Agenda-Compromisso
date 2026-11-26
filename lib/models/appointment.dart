// Classe que representa o compromisso agendado
class Appointment {
  final String? id; // ID do compromisso no banco
  final String userId; // ID do usuário dono desse compromisso (vínculo)
  final String title; // Título do compromisso
  final String description; // Descrição detalhada
  final DateTime date; // Data e hora agendadas
  final double? durationMinutes; // Duração do compromisso em minutos (opcional)

  Appointment({
    this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.date,
    this.durationMinutes,
  });

  // Converte o objeto em Map para gravar no banco
  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'userId': userId,
      'title': title,
      'description': description,
      'date': date.toIso8601String(), // Salva a data como String no formato ISO
    };

    if (durationMinutes != null) {
      map['durationMinutes'] = durationMinutes;
    }

    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  // Converte o Map retornado do banco de volta para a classe Appointment
  factory Appointment.fromMap(Map<String, dynamic> map) {
    final rawDuration = map['durationMinutes'];
    final double? parsedDuration =
        rawDuration is num ? rawDuration.toDouble() : null;

    return Appointment(
      id: map['id']?.toString(),
      userId: map['userId']?.toString() ?? '',
      title: map['title']?.toString() ?? '',
      description: map['description']?.toString() ?? '',
      date: DateTime.parse(map['date'].toString()),
      durationMinutes: parsedDuration,
    );
  }
}
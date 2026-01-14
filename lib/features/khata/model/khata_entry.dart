class KhataEntry {
  const KhataEntry({
    required this.id,
    required this.partyName,
    required this.amountCents,
    required this.type,
    required this.note,
    required this.createdAtMs,
  });

  final String id;
  final String partyName;
  final int amountCents;
  final KhataEntryType type;
  final String note;
  final int createdAtMs;

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'party_name': partyName,
      'amount_cents': amountCents,
      'entry_type': type.dbValue,
      'note': note,
      'created_at_ms': createdAtMs,
    };
  }

  static KhataEntry fromMap(Map<String, Object?> map) {
    return KhataEntry(
      id: map['id'] as String,
      partyName: map['party_name'] as String,
      amountCents: map['amount_cents'] as int,
      type: KhataEntryType.fromDbValue(map['entry_type'] as String),
      note: map['note'] as String,
      createdAtMs: map['created_at_ms'] as int,
    );
  }
}

enum KhataEntryType {
  youGave,
  youGot;

  String get dbValue => switch (this) {
        KhataEntryType.youGave => 'given',
        KhataEntryType.youGot => 'got',
      };

  static KhataEntryType fromDbValue(String value) {
    return switch (value) {
      'given' => KhataEntryType.youGave,
      'got' => KhataEntryType.youGot,
      _ => KhataEntryType.youGave,
    };
  }
}

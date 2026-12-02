enum KingPenaltyType {
  elAlmaz,    // El almaz (her el -50)
  kupaAlmaz,   // Kupa almaz (her kupa -30)
  erkekAlmaz,  // Erkek (J, K) almaz (her biri -60)
  kizAlmaz,    // Kız (Q) almaz (her biri -100)
  sonIki,      // Son iki el (her biri -180)
  rifki,       // Rıfkı / Kupa Papaz (-360)
}

class KingRuleConfig {
  final KingPenaltyType type;
  final String title;
  final String description;
  final int defaultPoints;

  const KingRuleConfig({
    required this.type,
    required this.title,
    required this.description,
    required this.defaultPoints,
  });

  static const List<KingRuleConfig> defaultPenalties = [
    KingRuleConfig(
      type: KingPenaltyType.elAlmaz,
      title: 'El Almaz',
      description: 'Aldığınız her el için ceza puanı yazılır.',
      defaultPoints: -50,
    ),
    KingRuleConfig(
      type: KingPenaltyType.kupaAlmaz,
      title: 'Kupa Almaz',
      description: 'Aldığınız her kupa kartı için ceza puanı yazılır.',
      defaultPoints: -30,
    ),
    KingRuleConfig(
      type: KingPenaltyType.erkekAlmaz,
      title: 'Erkek Almaz',
      description: 'Aldığınız her Vale (J) ve Papaz (K) için ceza puanı yazılır.',
      defaultPoints: -60,
    ),
    KingRuleConfig(
      type: KingPenaltyType.kizAlmaz,
      title: 'Kız Almaz',
      description: 'Aldığınız her Kız (Q) için ceza puanı yazılır.',
      defaultPoints: -100,
    ),
    KingRuleConfig(
      type: KingPenaltyType.sonIki,
      title: 'Son İki',
      description: 'Oyunun son iki elini almak ceza puanı getirir.',
      defaultPoints: -180,
    ),
    KingRuleConfig(
      type: KingPenaltyType.rifki,
      title: 'Rıfkı',
      description: 'Kupa Papazı (♥K) almak büyük cezadır.',
      defaultPoints: -360,
    ),
  ];
}

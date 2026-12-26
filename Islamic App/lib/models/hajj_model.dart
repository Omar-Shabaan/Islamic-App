class HajjModel {
  final String worship;
  final String definition;
  final String ruling;
  final List<String> months;
  final List<String> abilityConditions;
  final List<HajjType> types;
  final List<HajjRitual> rituals;
  final List<String> pillars;
  final List<String> obligations;
  final List<String> sunnahs;
  final List<HajjExpiation> expiations;
  final List<String> generalTips;

  HajjModel({
    required this.worship,
    required this.definition,
    required this.ruling,
    required this.months,
    required this.abilityConditions,
    required this.types,
    required this.rituals,
    required this.pillars,
    required this.obligations,
    required this.sunnahs,
    required this.expiations,
    required this.generalTips,
  });

  factory HajjModel.fromJson(Map<String, dynamic> json) {
    return HajjModel(
      worship: json['worship'] ?? '',
      definition: json['definition'] ?? '',
      ruling: json['ruling'] ?? '',
      months: List<String>.from(json['months'] ?? []),
      abilityConditions:
          List<String>.from(json['ability_conditions'] ?? []),
      types: (json['types'] as List<dynamic>?)
              ?.map((e) => HajjType.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      rituals: (json['rituals'] as List<dynamic>?)
              ?.map((e) => HajjRitual.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      pillars: List<String>.from(json['pillars'] ?? []),
      obligations: List<String>.from(json['obligations'] ?? []),
      sunnahs: List<String>.from(json['sunnahs'] ?? []),
      expiations: (json['expiations'] as List<dynamic>?)
              ?.map((e) => HajjExpiation.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      generalTips: List<String>.from(json['general_tips'] ?? []),
    );
  }

  Map<String, dynamic> toJson() => {
        'worship': worship,
        'definition': definition,
        'ruling': ruling,
        'months': months,
        'ability_conditions': abilityConditions,
        'types': types.map((e) => e.toJson()).toList(),
        'rituals': rituals.map((e) => e.toJson()).toList(),
        'pillars': pillars,
        'obligations': obligations,
        'sunnahs': sunnahs,
        'expiations': expiations.map((e) => e.toJson()).toList(),
        'general_tips': generalTips,
      };
}

class HajjType {
  final String type;
  final String description;
  final String hady;
  final String? note;

  HajjType({
    required this.type,
    required this.description,
    required this.hady,
    this.note,
  });

  factory HajjType.fromJson(Map<String, dynamic> json) {
    return HajjType(
      type: json['type'] ?? '',
      description: json['description'] ?? '',
      hady: json['hady'] ?? '',
      note: json['note'],
    );
  }

  Map<String, dynamic> toJson() => {
        'type': type,
        'description': description,
        'hady': hady,
        if (note != null) 'note': note,
      };
}

class HajjRitual {
  final int order;
  final String day;
  final String name;
  final String ruling;

  final List<String>? actions;
  final String? note;
  final String? time;

  final String? talbiyah;
  final List<String>? prohibitions;

  final String? bestDua;
  final String? importantNote;

  final String? weakExemption;

  final List<String>? throwingConditions;

  final List<String>? hadyTypes;

  final String? forMen;
  final String? forWomen;
  final List<String>? afterFirstTahallul;

  final String? afterCompletion;
  final String? description;
  final String? exemption;

  final List<HajjJamarat>? jamarat;
  final String? overnightInMina;
  final String? earlyDeparture;

  HajjRitual({
    required this.order,
    required this.day,
    required this.name,
    required this.ruling,
    this.actions,
    this.note,
    this.time,
    this.talbiyah,
    this.prohibitions,
    this.bestDua,
    this.importantNote,
    this.weakExemption,
    this.throwingConditions,
    this.hadyTypes,
    this.forMen,
    this.forWomen,
    this.afterFirstTahallul,
    this.afterCompletion,
    this.description,
    this.exemption,
    this.jamarat,
    this.overnightInMina,
    this.earlyDeparture,
  });

  factory HajjRitual.fromJson(Map<String, dynamic> json) {
    return HajjRitual(
      order: json['order'] ?? 0,
      day: json['day'] ?? '',
      name: json['name'] ?? '',
      ruling: json['ruling'] ?? '',
      actions: json['actions'] != null
          ? List<String>.from(json['actions'])
          : null,
      note: json['note'],
      time: json['time'],
      talbiyah: json['talbiyah'],
      prohibitions: json['prohibitions'] != null
          ? List<String>.from(json['prohibitions'])
          : null,
      bestDua: json['best_dua'],
      importantNote: json['important_note'],
      weakExemption: json['weak_exemption'],
      throwingConditions: json['throwing_conditions'] != null
          ? List<String>.from(json['throwing_conditions'])
          : null,
      hadyTypes: json['hady_types'] != null
          ? List<String>.from(json['hady_types'])
          : null,
      forMen: json['for_men'],
      forWomen: json['for_women'],
      afterFirstTahallul: json['after_first_tahallul'] != null
          ? List<String>.from(json['after_first_tahallul'])
          : null,
      afterCompletion: json['after_completion'],
      description: json['description'],
      exemption: json['exemption'],
      jamarat: (json['jamarat'] as List<dynamic>?)
          ?.map((e) => HajjJamarat.fromJson(e as Map<String, dynamic>))
          .toList(),
      overnightInMina: json['overnight_in_mina'],
      earlyDeparture: json['early_departure'],
    );
  }

  Map<String, dynamic> toJson() => {
        'order': order,
        'day': day,
        'name': name,
        'ruling': ruling,
        if (actions != null) 'actions': actions,
        if (note != null) 'note': note,
        if (time != null) 'time': time,
        if (talbiyah != null) 'talbiyah': talbiyah,
        if (prohibitions != null) 'prohibitions': prohibitions,
        if (bestDua != null) 'best_dua': bestDua,
        if (importantNote != null) 'important_note': importantNote,
        if (weakExemption != null) 'weak_exemption': weakExemption,
        if (throwingConditions != null) 'throwing_conditions': throwingConditions,
        if (hadyTypes != null) 'hady_types': hadyTypes,
        if (forMen != null) 'for_men': forMen,
        if (forWomen != null) 'for_women': forWomen,
        if (afterFirstTahallul != null) 'after_first_tahallul': afterFirstTahallul,
        if (afterCompletion != null) 'after_completion': afterCompletion,
        if (description != null) 'description': description,
        if (exemption != null) 'exemption': exemption,
        if (jamarat != null) 'jamarat': jamarat!.map((e) => e.toJson()).toList(),
        if (overnightInMina != null) 'overnight_in_mina': overnightInMina,
        if (earlyDeparture != null) 'early_departure': earlyDeparture,
      };
}

class HajjJamarat {
  final String name;
  final int stonesCount;
  final String order;

  HajjJamarat({
    required this.name,
    required this.stonesCount,
    required this.order,
  });

  factory HajjJamarat.fromJson(Map<String, dynamic> json) {
    return HajjJamarat(
      name: json['name'] ?? '',
      stonesCount: json['stones_count'] ?? 0,
      order: json['order'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'stones_count': stonesCount,
        'order': order,
      };
}

class HajjExpiation {
  final String violation;
  final String expiation;

  HajjExpiation({
    required this.violation,
    required this.expiation,
  });

  factory HajjExpiation.fromJson(Map<String, dynamic> json) {
    return HajjExpiation(
      violation: json['violation'] ?? '',
      expiation: json['expiation'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'violation': violation,
        'expiation': expiation,
      };
}

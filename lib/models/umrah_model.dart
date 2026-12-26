class UmrahModel {
  final String worship;
  final String definition;
  final String ruling;
  final String bestTime;
  final List<UmrahRitual> rituals;
  final List<String> pillars;
  final List<String> obligations;
  final List<String> generalTips;

  UmrahModel({
    required this.worship,
    required this.definition,
    required this.ruling,
    required this.bestTime,
    required this.rituals,
    required this.pillars,
    required this.obligations,
    required this.generalTips,
  });

  factory UmrahModel.fromJson(Map<String, dynamic> json) {
    return UmrahModel(
      worship: json['worship'] ?? '',
      definition: json['definition'] ?? '',
      ruling: json['ruling'] ?? '',
      bestTime: json['best_time'] ?? '',
      rituals: (json['rituals'] as List<dynamic>?)
              ?.map((e) => UmrahRitual.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      pillars: List<String>.from(json['pillars'] ?? []),
      obligations: List<String>.from(json['obligations'] ?? []),
      generalTips: List<String>.from(json['general_tips'] ?? []),
    );
  }

  Map<String, dynamic> toJson() => {
        'worship': worship,
        'definition': definition,
        'ruling': ruling,
        'best_time': bestTime,
        'rituals': rituals.map((e) => e.toJson()).toList(),
        'pillars': pillars,
        'obligations': obligations,
        'general_tips': generalTips,
      };
}

class UmrahRitual {
  final int order;
  final String name;
  final String ruling;
  final String description;

  final List<String>? actions;
  final UmrahMiqats? miqats;
  final List<String>? prohibitions;

  final String? talbiyahText;
  final List<String>? notes;

  final List<String>? conditions;
  final String? duaBetweenCorners;

  final String? location;
  final TawafRecitation? recitation;

  final String? duaSafaMarwa;

  final String? forMen;
  final String? forWomen;
  final String? afterCompletion;

  UmrahRitual({
    required this.order,
    required this.name,
    required this.ruling,
    required this.description,
    this.actions,
    this.miqats,
    this.prohibitions,
    this.talbiyahText,
    this.notes,
    this.conditions,
    this.duaBetweenCorners,
    this.location,
    this.recitation,
    this.duaSafaMarwa,
    this.forMen,
    this.forWomen,
    this.afterCompletion,
  });

  factory UmrahRitual.fromJson(Map<String, dynamic> json) {
    return UmrahRitual(
      order: json['order'] ?? 0,
      name: json['name'] ?? '',
      ruling: json['ruling'] ?? '',
      description: json['description'] ?? '',
      actions: json['actions'] != null
          ? List<String>.from(json['actions'])
          : null,
      miqats: json['miqats'] != null
          ? UmrahMiqats.fromJson(json['miqats'])
          : null,
      prohibitions: json['prohibitions'] != null
          ? List<String>.from(json['prohibitions'])
          : null,
      talbiyahText: json['talbiyah_text'],
      notes: json['notes'] != null ? List<String>.from(json['notes']) : null,
      conditions: json['conditions'] != null
          ? List<String>.from(json['conditions'])
          : null,
      duaBetweenCorners: json['dua_between_corners'],
      location: json['location'],
      recitation: json['recitation'] != null
          ? TawafRecitation.fromJson(json['recitation'])
          : null,
      duaSafaMarwa: json['dua_safa_marwa'],
      forMen: json['for_men'],
      forWomen: json['for_women'],
      afterCompletion: json['after_completion'],
    );
  }

  Map<String, dynamic> toJson() => {
        'order': order,
        'name': name,
        'ruling': ruling,
        'description': description,
        if (actions != null) 'actions': actions,
        if (miqats != null) 'miqats': miqats!.toJson(),
        if (prohibitions != null) 'prohibitions': prohibitions,
        if (talbiyahText != null) 'talbiyah_text': talbiyahText,
        if (notes != null) 'notes': notes,
        if (conditions != null) 'conditions': conditions,
        if (duaBetweenCorners != null) 'dua_between_corners': duaBetweenCorners,
        if (location != null) 'location': location,
        if (recitation != null) 'recitation': recitation!.toJson(),
        if (duaSafaMarwa != null) 'dua_safa_marwa': duaSafaMarwa,
        if (forMen != null) 'for_men': forMen,
        if (forWomen != null) 'for_women': forWomen,
        if (afterCompletion != null) 'after_completion': afterCompletion,
      };
}

class UmrahMiqats {
  final String dhulHulayfah;
  final String alJuhfah;
  final String yalamlam;
  final String qarnAlManazil;
  final String dhatIrq;

  UmrahMiqats({
    required this.dhulHulayfah,
    required this.alJuhfah,
    required this.yalamlam,
    required this.qarnAlManazil,
    required this.dhatIrq,
  });

  factory UmrahMiqats.fromJson(Map<String, dynamic> json) {
    return UmrahMiqats(
      dhulHulayfah: json['dhul_hulayfah'] ?? '',
      alJuhfah: json['al_juhfah'] ?? '',
      yalamlam: json['yalamlam'] ?? '',
      qarnAlManazil: json['qarn_al_manazil'] ?? '',
      dhatIrq: json['dhat_irq'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'dhul_hulayfah': dhulHulayfah,
        'al_juhfah': alJuhfah,
        'yalamlam': yalamlam,
        'qarn_al_manazil': qarnAlManazil,
        'dhat_irq': dhatIrq,
      };

  List<MapEntry<String, String>> toList() => [
        MapEntry('ذو الحليفة', dhulHulayfah),
        MapEntry('الجحفة', alJuhfah),
        MapEntry('يلملم', yalamlam),
        MapEntry('قرن المنازل', qarnAlManazil),
        MapEntry('ذات عرق', dhatIrq),
      ];
}

class TawafRecitation {
  final String firstRakah;
  final String secondRakah;

  TawafRecitation({
    required this.firstRakah,
    required this.secondRakah,
  });

  factory TawafRecitation.fromJson(Map<String, dynamic> json) {
    return TawafRecitation(
      firstRakah: json['first_rakah'] ?? '',
      secondRakah: json['second_rakah'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'first_rakah': firstRakah,
        'second_rakah': secondRakah,
      };
}

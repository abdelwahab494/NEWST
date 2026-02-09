
class Team {
  final String idTeam;
  final String? idESPN;
  final String? idAPIfootball;
  final String? intLoved;
  final String strTeam;
  final String? strTeamAlternate;
  final String? strTeamShort;
  final String? intFormedYear;
  final String strSport;
  final String strLeague;
  final String idLeague;
  final String? strLeague2;
  final String? idLeague2;
  final String? strLeague3;
  final String? idLeague3;
  final String? strLeague4;
  final String? idLeague4;
  final String? strLeague5;
  final String? idLeague5;
  final String? strLeague6;
  final String? idLeague6;
  final String? strLeague7;
  final String? idLeague7;
  final dynamic strDivision; // null في الداتا
  final String? idVenue;
  final String? strStadium;
  final String? strKeywords;
  final String? strRSS;
  final String? strLocation;
  final String? intStadiumCapacity;
  final String? strWebsite;
  final String? strFacebook;
  final String? strTwitter;
  final String? strInstagram;
  final String? strDescriptionEN;
  final String? strDescriptionDE;
  final String? strDescriptionFR;
  final String? strDescriptionCN;
  final String? strDescriptionIT;
  final String? strDescriptionJP;
  final String? strDescriptionRU;
  final String? strDescriptionES;
  final String? strDescriptionPT;
  final String? strDescriptionSE;
  final String? strDescriptionNL;
  final String? strDescriptionHU;
  final String? strDescriptionNO;
  final String? strDescriptionIL;
  final String? strDescriptionPL;
  final String? strColour1;
  final String? strColour2;
  final String? strColour3;
  final String strGender;
  final String strCountry;
  final String strBadge;
  final String strLogo;
  final String? strFanart1;
  final String? strFanart2;
  final String? strFanart3;
  final String? strFanart4;
  final String? strBanner;
  final String? strEquipment;
  final String? strYoutube;
  final String strLocked;

  Team({
    required this.idTeam,
    this.idESPN,
    this.idAPIfootball,
    this.intLoved,
    required this.strTeam,
    this.strTeamAlternate,
    this.strTeamShort,
    this.intFormedYear,
    required this.strSport,
    required this.strLeague,
    required this.idLeague,
    this.strLeague2,
    this.idLeague2,
    this.strLeague3,
    this.idLeague3,
    this.strLeague4,
    this.idLeague4,
    this.strLeague5,
    this.idLeague5,
    this.strLeague6,
    this.idLeague6,
    this.strLeague7,
    this.idLeague7,
    this.strDivision,
    this.idVenue,
    this.strStadium,
    this.strKeywords,
    this.strRSS,
    this.strLocation,
    this.intStadiumCapacity,
    this.strWebsite,
    this.strFacebook,
    this.strTwitter,
    this.strInstagram,
    this.strDescriptionEN,
    this.strDescriptionDE,
    this.strDescriptionFR,
    this.strDescriptionCN,
    this.strDescriptionIT,
    this.strDescriptionJP,
    this.strDescriptionRU,
    this.strDescriptionES,
    this.strDescriptionPT,
    this.strDescriptionSE,
    this.strDescriptionNL,
    this.strDescriptionHU,
    this.strDescriptionNO,
    this.strDescriptionIL,
    this.strDescriptionPL,
    this.strColour1,
    this.strColour2,
    this.strColour3,
    required this.strGender,
    required this.strCountry,
    required this.strBadge,
    required this.strLogo,
    this.strFanart1,
    this.strFanart2,
    this.strFanart3,
    this.strFanart4,
    this.strBanner,
    this.strEquipment,
    this.strYoutube,
    required this.strLocked,
  });

  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      idTeam: json['idTeam'] as String,
      idESPN: json['idESPN'] as String?,
      idAPIfootball: json['idAPIfootball'] as String?,
      intLoved: json['intLoved'] as String?,
      strTeam: json['strTeam'] as String,
      strTeamAlternate: json['strTeamAlternate'] as String?,
      strTeamShort: json['strTeamShort'] as String?,
      intFormedYear: json['intFormedYear'] as String?,
      strSport: json['strSport'] as String,
      strLeague: json['strLeague'] as String,
      idLeague: json['idLeague'] as String,
      strLeague2: json['strLeague2'] as String?,
      idLeague2: json['idLeague2'] as String?,
      strLeague3: json['strLeague3'] as String?,
      idLeague3: json['idLeague3'] as String?,
      strLeague4: json['strLeague4'] as String?,
      idLeague4: json['idLeague4'] as String?,
      strLeague5: json['strLeague5'] as String?,
      idLeague5: json['idLeague5'] as String?,
      strLeague6: json['strLeague6'] as String?,
      idLeague6: json['idLeague6'] as String?,
      strLeague7: json['strLeague7'] as String?,
      idLeague7: json['idLeague7'] as String?,
      strDivision: json['strDivision'],
      idVenue: json['idVenue'] as String?,
      strStadium: json['strStadium'] as String?,
      strKeywords: json['strKeywords'] as String?,
      strRSS: json['strRSS'] as String?,
      strLocation: json['strLocation'] as String?,
      intStadiumCapacity: json['intStadiumCapacity'] as String?,
      strWebsite: json['strWebsite'] as String?,
      strFacebook: json['strFacebook'] as String?,
      strTwitter: json['strTwitter'] as String?,
      strInstagram: json['strInstagram'] as String?,
      strDescriptionEN: json['strDescriptionEN'] as String?,
      strDescriptionDE: json['strDescriptionDE'] as String?,
      strDescriptionFR: json['strDescriptionFR'] as String?,
      strDescriptionCN: json['strDescriptionCN'] as String?,
      strDescriptionIT: json['strDescriptionIT'] as String?,
      strDescriptionJP: json['strDescriptionJP'] as String?,
      strDescriptionRU: json['strDescriptionRU'] as String?,
      strDescriptionES: json['strDescriptionES'] as String?,
      strDescriptionPT: json['strDescriptionPT'] as String?,
      strDescriptionSE: json['strDescriptionSE'] as String?,
      strDescriptionNL: json['strDescriptionNL'] as String?,
      strDescriptionHU: json['strDescriptionHU'] as String?,
      strDescriptionNO: json['strDescriptionNO'] as String?,
      strDescriptionIL: json['strDescriptionIL'] as String?,
      strDescriptionPL: json['strDescriptionPL'] as String?,
      strColour1: json['strColour1'] as String?,
      strColour2: json['strColour2'] as String?,
      strColour3: json['strColour3'] as String?,
      strGender: json['strGender'] as String,
      strCountry: json['strCountry'] as String,
      strBadge: json['strBadge'] as String,
      strLogo: json['strLogo'] as String,
      strFanart1: json['strFanart1'] as String?,
      strFanart2: json['strFanart2'] as String?,
      strFanart3: json['strFanart3'] as String?,
      strFanart4: json['strFanart4'] as String?,
      strBanner: json['strBanner'] as String?,
      strEquipment: json['strEquipment'] as String?,
      strYoutube: json['strYoutube'] as String?,
      strLocked: json['strLocked'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idTeam': idTeam,
      'idESPN': idESPN,
      'idAPIfootball': idAPIfootball,
      'intLoved': intLoved,
      'strTeam': strTeam,
      'strTeamAlternate': strTeamAlternate,
      'strTeamShort': strTeamShort,
      'intFormedYear': intFormedYear,
      'strSport': strSport,
      'strLeague': strLeague,
      'idLeague': idLeague,
      'strLeague2': strLeague2,
      'idLeague2': idLeague2,
      'strLeague3': strLeague3,
      'idLeague3': idLeague3,
      'strLeague4': strLeague4,
      'idLeague4': idLeague4,
      'strLeague5': strLeague5,
      'idLeague5': idLeague5,
      'strLeague6': strLeague6,
      'idLeague6': idLeague6,
      'strLeague7': strLeague7,
      'idLeague7': idLeague7,
      'strDivision': strDivision,
      'idVenue': idVenue,
      'strStadium': strStadium,
      'strKeywords': strKeywords,
      'strRSS': strRSS,
      'strLocation': strLocation,
      'intStadiumCapacity': intStadiumCapacity,
      'strWebsite': strWebsite,
      'strFacebook': strFacebook,
      'strTwitter': strTwitter,
      'strInstagram': strInstagram,
      'strDescriptionEN': strDescriptionEN,
      'strDescriptionDE': strDescriptionDE,
      'strDescriptionFR': strDescriptionFR,
      'strDescriptionCN': strDescriptionCN,
      'strDescriptionIT': strDescriptionIT,
      'strDescriptionJP': strDescriptionJP,
      'strDescriptionRU': strDescriptionRU,
      'strDescriptionES': strDescriptionES,
      'strDescriptionPT': strDescriptionPT,
      'strDescriptionSE': strDescriptionSE,
      'strDescriptionNL': strDescriptionNL,
      'strDescriptionHU': strDescriptionHU,
      'strDescriptionNO': strDescriptionNO,
      'strDescriptionIL': strDescriptionIL,
      'strDescriptionPL': strDescriptionPL,
      'strColour1': strColour1,
      'strColour2': strColour2,
      'strColour3': strColour3,
      'strGender': strGender,
      'strCountry': strCountry,
      'strBadge': strBadge,
      'strLogo': strLogo,
      'strFanart1': strFanart1,
      'strFanart2': strFanart2,
      'strFanart3': strFanart3,
      'strFanart4': strFanart4,
      'strBanner': strBanner,
      'strEquipment': strEquipment,
      'strYoutube': strYoutube,
      'strLocked': strLocked,
    };
  }

  @override
  String toString() => 'Team($strTeam - $strLeague)';
}
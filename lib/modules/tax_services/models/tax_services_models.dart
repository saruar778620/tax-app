class StateAgencyModel {
  const StateAgencyModel({
    required this.abbr,
    required this.name,
    required this.agencyName,
    required this.subtitle,
    required this.phone,
    required this.website,
    required this.address,
    required this.hours,
  });

  final String abbr;
  final String name;
  final String agencyName;
  final String subtitle;
  final String phone;
  final String website;
  final String address;
  final String hours;
}

class IrsOfficeModel {
  const IrsOfficeModel({
    required this.name,
    required this.address,
    required this.distance,
    required this.imageAsset,
    required this.phone,
    required this.hours,
  });

  final String name;
  final String address;
  final String distance;
  final String imageAsset;
  final String phone;
  final String hours;
}

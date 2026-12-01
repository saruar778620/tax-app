import '../../../core/constants/app_assets.dart';

String _string(dynamic value, [String fallback = '']) {
  if (value == null) return fallback;
  if (value is Map) {
    return _string(
      value['name'] ??
          value['value'] ??
          value['number'] ??
          value['phone'] ??
          value['url'],
      fallback,
    );
  }
  return value.toString();
}

Map<String, dynamic> _map(dynamic value) =>
    value is Map<String, dynamic> ? value : <String, dynamic>{};

class StateAgencyModel {
  const StateAgencyModel({
    this.id = '',
    required this.abbr,
    required this.name,
    required this.agencyName,
    required this.subtitle,
    required this.phone,
    required this.website,
    required this.address,
    required this.hours,
  });

  final String id;
  final String abbr;
  final String name;
  final String agencyName;
  final String subtitle;
  final String phone;
  final String website;
  final String address;
  final String hours;

  factory StateAgencyModel.fromJson(Map<String, dynamic> json) {
    final agency = _map(json['agency'] ?? json['department'] ?? json['contact']);
    final code = _string(
      json['code'] ?? json['stateCode'] ?? json['abbr'] ?? json['id'],
    ).toUpperCase();
    final name = _string(json['name'] ?? json['stateName'], 'State agency');
    final agencyName = _string(
      json['agencyName'] ??
          agency['name'] ??
          json['agency'] ??
          json['departmentName'],
      '$name Department of Revenue',
    );
    return StateAgencyModel(
      id: _string(json['id'] ?? json['_id'] ?? code),
      abbr: code,
      name: name,
      agencyName: agencyName,
      subtitle: _string(
        json['subtitle'],
        'State of $name · Income tax',
      ),
      phone: _string(json['phone'] ?? json['phoneNumber'] ?? agency['phone']),
      website: _string(
        json['website'] ?? json['websiteUrl'] ?? agency['website'],
      ),
      address: _string(json['address'] ?? agency['address']),
      hours: _string(
        json['hours'] ?? json['businessHours'] ?? agency['hours'],
      ),
    );
  }
}

class IrsOfficeModel {
  const IrsOfficeModel({
    this.id = '',
    required this.name,
    required this.address,
    required this.distance,
    this.imageAsset = AppAssets.irsOffice1,
    this.imageUrl = '',
    required this.phone,
    required this.hours,
  });

  final String id;
  final String name;
  final String address;
  final String distance;
  final String imageAsset;
  final String imageUrl;
  final String phone;
  final String hours;

  factory IrsOfficeModel.fromJson(Map<String, dynamic> json) {
    final rawAddress = json['address'];
    final address = _map(rawAddress);
    final distance = json['distanceMi'] ?? json['distance'];
    final distanceText = distance is num
        ? '${distance.toStringAsFixed(1)} mi'
        : _string(distance);
    return IrsOfficeModel(
      id: _string(json['id'] ?? json['_id']),
      name: _string(
        json['name'] ?? json['officeName'],
        'IRS Taxpayer Assistance Center',
      ),
      address: _string(
        json['formattedAddress'] ??
            json['addressText'] ??
            (rawAddress is String ? rawAddress : address['formatted']),
        _string(json['addressLine'] ?? address['line1']),
      ),
      distance: distanceText,
      imageUrl: _string(json['imageUrl'] ?? json['photoUrl']),
      phone: _string(json['phone'] ?? json['phoneNumber']),
      hours: _string(json['hours'] ?? json['businessHours']),
    );
  }
}

class IrsHelplineModel {
  const IrsHelplineModel({
    required this.title,
    required this.phone,
    required this.hours,
  });

  final String title;
  final String phone;
  final String hours;

  factory IrsHelplineModel.fromJson(Map<String, dynamic> json) {
    return IrsHelplineModel(
      title: _string(json['title'] ?? json['name'], 'IRS Support'),
      phone: _string(json['phone'] ?? json['phoneNumber']),
      hours: _string(json['hours'] ?? json['availability']),
    );
  }
}

class IrsInfoModel {
  const IrsInfoModel({
    required this.name,
    required this.phone,
    required this.website,
    required this.hours,
    required this.helplines,
  });

  final String name;
  final String phone;
  final String website;
  final String hours;
  final List<IrsHelplineModel> helplines;

  factory IrsInfoModel.fromJson(dynamic value) {
    final root = _map(value);
    final wrapped = _map(root['irs'] ?? root['info'] ?? root['data']);
    final data = wrapped.isEmpty ? root : wrapped;
    final contact = _map(data['contact']);
    final rawHelplines =
        data['helplines'] ?? data['contacts'] ?? data['contactNumbers'];
    final helplines = rawHelplines is List
        ? rawHelplines
            .whereType<Map<String, dynamic>>()
            .map(IrsHelplineModel.fromJson)
            .toList()
        : <IrsHelplineModel>[];
    return IrsInfoModel(
      name: _string(data['name'] ?? data['title'], 'Internal Revenue Service'),
      phone: _string(data['phone'] ?? contact['phone'], '1-800-829-1040'),
      website: _string(data['website'] ?? data['websiteUrl'], 'www.irs.gov'),
      hours: _string(data['hours'] ?? contact['hours'], 'Mon–Fri, 7 AM–7 PM'),
      helplines: helplines,
    );
  }
}

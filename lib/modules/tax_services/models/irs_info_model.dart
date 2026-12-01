import '../../../core/constants/external_links.dart';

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
    value is Map ? Map<String, dynamic>.from(value) : <String, dynamic>{};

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
    this.paymentUrl = ExternalLinks.irsPayments,
    this.paymentPlanUrl = ExternalLinks.irsPaymentPlan,
    this.paymentStatusUrl = ExternalLinks.irsPaymentStatus,
    this.paymentOptionsUrl = ExternalLinks.irsPaymentOptions,
    this.idmeCreateUrl = ExternalLinks.idmeCreate,
    this.idmeSignInUrl = ExternalLinks.idmeSignIn,
    this.idmeHelpUrl = ExternalLinks.idmeHelp,
  });

  final String name;
  final String phone;
  final String website;
  final String hours;
  final List<IrsHelplineModel> helplines;
  final String paymentUrl;
  final String paymentPlanUrl;
  final String paymentStatusUrl;
  final String paymentOptionsUrl;
  final String idmeCreateUrl;
  final String idmeSignInUrl;
  final String idmeHelpUrl;

  factory IrsInfoModel.fromJson(dynamic value) {
    final root = _map(value);
    final wrapped = _map(root['irs'] ?? root['info'] ?? root['data']);
    final data = wrapped.isEmpty ? root : wrapped;
    final contact = _map(data['contact']);
    final links = _map(data['links']);
    final payments = _map(data['payments'] ?? links['payments']);
    final idme = _map(data['idme'] ?? links['idme']);
    final rawHelplines =
        data['helplines'] ?? data['contacts'] ?? data['contactNumbers'];
    final helplines = rawHelplines is List
        ? rawHelplines
              .whereType<Map>()
              .map((item) => IrsHelplineModel.fromJson(_map(item)))
              .toList()
        : <IrsHelplineModel>[];
    return IrsInfoModel(
      name: _string(data['name'] ?? data['title'], 'Internal Revenue Service'),
      phone: _string(data['phone'] ?? contact['phone'], '1-800-829-1040'),
      website: _string(data['website'] ?? data['websiteUrl'], 'www.irs.gov'),
      hours: _string(data['hours'] ?? contact['hours'], 'Mon–Fri, 7 AM–7 PM'),
      helplines: helplines,
      paymentUrl: _string(
        data['paymentUrl'] ?? data['paymentPortalUrl'] ?? payments['payTaxes'],
        ExternalLinks.irsPayments,
      ),
      paymentPlanUrl: _string(
        data['paymentPlanUrl'] ?? payments['paymentPlan'],
        ExternalLinks.irsPaymentPlan,
      ),
      paymentStatusUrl: _string(
        data['paymentStatusUrl'] ?? payments['paymentStatus'],
        ExternalLinks.irsPaymentStatus,
      ),
      paymentOptionsUrl: _string(
        data['paymentOptionsUrl'] ?? payments['paymentOptions'],
        ExternalLinks.irsPaymentOptions,
      ),
      idmeCreateUrl: _string(
        data['idmeCreateUrl'] ?? idme['create'],
        ExternalLinks.idmeCreate,
      ),
      idmeSignInUrl: _string(
        data['idmeSignInUrl'] ?? idme['signIn'],
        ExternalLinks.idmeSignIn,
      ),
      idmeHelpUrl: _string(
        data['idmeHelpUrl'] ?? idme['help'],
        ExternalLinks.idmeHelp,
      ),
    );
  }
}

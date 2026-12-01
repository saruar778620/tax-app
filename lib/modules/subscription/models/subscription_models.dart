String _stringValue(dynamic value, [String fallback = '']) =>
    value == null ? fallback : value.toString();

Map<String, dynamic> _objectValue(dynamic value) =>
    value is Map<String, dynamic> ? value : <String, dynamic>{};

List<dynamic> _arrayValue(dynamic value) => value is List ? value : <dynamic>[];

String _dateValue(dynamic value) {
  if (value == null) return '—';
  final date = DateTime.tryParse(value.toString());
  if (date == null) return value.toString();
  final localDate = date.toLocal();
  return '${localDate.month}/${localDate.day}/${localDate.year}';
}

String _subscriptionPlanName(String planKey, bool isTrial) {
  if (planKey == 'free') return isTrial ? 'Free Trial' : 'Free';
  if (planKey == 'monthly') return 'Premium Monthly';
  if (planKey == 'annual') return 'Premium Annual';
  return 'No active plan';
}

String _priceValue(dynamic value, String currency) {
  if (value == null) return '';
  final price = value.toString();
  if (price.contains(currency) && currency.isNotEmpty) return price;
  if (currency.toUpperCase() == 'USD' || currency.isEmpty) {
    final amount = num.tryParse(price);
    return amount == null ? price : '\$${amount.toStringAsFixed(2)}';
  }
  return '$currency $price';
}

class SubscriptionPlanModel {
  const SubscriptionPlanModel({
    required this.key,
    required this.name,
    required this.currency,
    required this.monthlyPrice,
    required this.annualPrice,
    required this.features,
    required this.billingCycle,
  });

  final String key;
  final String name;
  final String currency;
  final String monthlyPrice;
  final String annualPrice;
  final String billingCycle;
  final List<String> features;

  factory SubscriptionPlanModel.fromJson(Map<String, dynamic> json) {
    final pricing = _objectValue(json['prices']);
    final currency = _stringValue(json['currency'] ?? json['currencyCode']);
    final key = _stringValue(json['planKey'] ?? json['key'] ?? json['id']);
    final cycle = _stringValue(
      json['billingCycle'] ?? json['interval'] ?? json['period'],
      key.toLowerCase().contains('annual') ? 'year' : '',
    ).toLowerCase();
    final directPrice = json['price'];
    final features = _arrayValue(json['features']).map((item) {
      return item is Map<String, dynamic>
          ? _stringValue(item['name'] ?? item['title'])
          : _stringValue(item);
    }).where((item) => item.isNotEmpty).toList();
    return SubscriptionPlanModel(
      key: key,
      name: _stringValue(json['name'] ?? json['displayName'], 'Plan'),
      currency: currency,
      monthlyPrice: _priceValue(
        json['monthlyPrice'] ??
            json['priceMonthly'] ??
            pricing['monthly'] ??
            (cycle.contains('year') ? null : directPrice),
        currency,
      ),
      annualPrice: _priceValue(
        json['annualPrice'] ??
            json['priceAnnual'] ??
            pricing['annual'] ??
            (cycle.contains('year') ? directPrice : null),
        currency,
      ),
      billingCycle: cycle,
      features: features,
    );
  }

  String get periodLabel {
    if (billingCycle.contains('month')) return 'Monthly';
    if (billingCycle.contains('annual') || billingCycle.contains('year')) {
      return 'Yearly';
    }
    if (billingCycle == 'forever' || billingCycle == 'lifetime') {
      return 'Forever';
    }
    return billingCycle.isEmpty ? '—' : billingCycle;
  }

  bool get hasCycle =>
      key.toLowerCase().contains('monthly') ||
      key.toLowerCase().contains('annual') ||
      key.toLowerCase().contains('year') ||
      billingCycle.contains('month') ||
      billingCycle.contains('annual') ||
      billingCycle.contains('year');

  bool get isAnnual =>
      key.toLowerCase().contains('annual') ||
      key.toLowerCase().contains('year') ||
      billingCycle.contains('annual') ||
      billingCycle.contains('year');

  String priceFor(bool annual) {
    if (annual && annualPrice.isNotEmpty) return annualPrice;
    return monthlyPrice.isNotEmpty ? monthlyPrice : annualPrice;
  }
}

class CurrentSubscriptionModel {
  const CurrentSubscriptionModel({
    required this.planName,
    required this.status,
    required this.price,
    required this.billingCycle,
    required this.startedAt,
    required this.renewsAt,
    required this.autoRenew,
  });

  final String planName;
  final String status;
  final String price;
  final String billingCycle;
  final String startedAt;
  final String renewsAt;
  final bool? autoRenew;

  factory CurrentSubscriptionModel.fromResponse(dynamic response) {
    final root = _objectValue(response);
    final nested = _objectValue(
      root['subscription'] ?? root['currentSubscription'] ?? root['data'],
    );
    final subscription = nested.isNotEmpty ? nested : root;
    final plan = _objectValue(subscription['plan']);
    final status = _stringValue(subscription['status'], 'inactive');
    final planKey = _stringValue(
      subscription['planKey'] ?? plan['key'] ?? plan['planKey'],
    ).toLowerCase();
    final fallbackName = _subscriptionPlanName(
      planKey,
      status.toLowerCase().contains('trial'),
    );
    final rawCycle = _stringValue(
      subscription['billingCycle'] ??
          subscription['interval'] ??
          plan['billingCycle'] ??
          plan['period'],
    ).toLowerCase();
    final cycle = rawCycle.contains('year')
        ? 'Annual'
        : rawCycle.contains('month')
            ? 'Monthly'
            : status.toLowerCase().contains('trial')
                ? 'Trial'
                : '—';
    return CurrentSubscriptionModel(
      planName: _stringValue(
        plan['name'] ?? subscription['planName'] ?? subscription['name'],
        fallbackName,
      ),
      status: status,
      price: _priceValue(
        subscription['price'] ?? plan['price'],
        _stringValue(subscription['currency'] ?? plan['currency']),
      ),
      billingCycle: cycle,
      startedAt: _dateValue(
        subscription['startedAt'] ?? subscription['startDate'],
      ),
      renewsAt: _dateValue(
        subscription['renewsAt'] ??
            subscription['nextBillingDate'] ??
            subscription['currentPeriodEnd'] ??
            subscription['trialEndsAt'],
      ),
      autoRenew: subscription['autoRenew'] is bool
          ? subscription['autoRenew'] as bool
          : null,
    );
  }

  bool get isTrial => status.toLowerCase().contains('trial');
}

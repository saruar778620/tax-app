import 'package:flutter_test/flutter_test.dart';
import 'package:tax_app/modules/tax_services/models/irs_info_model.dart';
import 'package:tax_app/modules/tax_services/models/tax_services_models.dart';

void main() {
  group('Tax services API models', () {
    test('maps IRS contact and service URLs from the API', () {
      final info = IrsInfoModel.fromJson({
        'irs': {
          'name': 'IRS',
          'contact': {'phone': '800-555-0100', 'hours': 'Weekdays'},
          'website': 'https://irs.example.test',
          'helplines': [
            {'title': 'Individual tax', 'phone': '800-555-0101'},
          ],
          'payments': {
            'payTaxes': 'https://irs.example.test/pay',
            'paymentPlan': 'https://irs.example.test/plan',
          },
          'idme': {'create': 'https://id.example.test/register'},
        },
      });

      expect(info.name, 'IRS');
      expect(info.phone, '800-555-0100');
      expect(info.helplines.single.phone, '800-555-0101');
      expect(info.paymentUrl, 'https://irs.example.test/pay');
      expect(info.paymentPlanUrl, 'https://irs.example.test/plan');
      expect(info.idmeCreateUrl, 'https://id.example.test/register');
    });

    test('maps state-filtered IRS office contact details and services', () {
      final office = IrsOfficeModel.fromJson({
        'id': 'office-1',
        'name': 'Taxpayer Center',
        'address': {'formatted': '10 Main Street'},
        'phone': '800-555-0102',
        'website': 'https://irs.example.test/office',
        'services': ['Tax return assistance'],
        'location': {
          'type': 'Point',
          'coordinates': [-118.24, 34.05],
        },
      });

      expect(office.address, '10 Main Street');
      expect(office.phone, '800-555-0102');
      expect(office.website, 'https://irs.example.test/office');
      expect(office.services, ['Tax return assistance']);
      expect(office.latitude, 34.05);
      expect(office.longitude, -118.24);
    });
  });
}

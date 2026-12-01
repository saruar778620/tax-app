import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/network/api_exceptions.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../models/tax_services_models.dart';
import '../services/tax_services_service.dart';

mixin TaxServicesDetailsMixin on GetxController {
  TaxServicesService get taxServicesService;
  StateAgencyModel? get selectedState;
  set selectedState(StateAgencyModel? value);
  IrsOfficeModel? get selectedOffice;
  set selectedOffice(IrsOfficeModel? value);
  String? get officesError;
  bool get isLoadingOffices;
  Future<void> fetchNearbyOffices();

  Future<void> openNearbyOffices() async {
    await fetchNearbyOffices();
    if (officesError == null) Get.toNamed(AppRoutes.nearbyIrsOffices);
    if (officesError != null) {
      AppSnackbar.showError(title: 'IRS Offices', message: officesError!);
    }
  }

  Future<void> openStateDetails(StateAgencyModel state) async {
    if (state.abbr.isEmpty) {
      selectedState = state;
      Get.toNamed(AppRoutes.stateAgencyDetails, arguments: state);
      return;
    }
    try {
      final response = await taxServicesService.getState(state.abbr);
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Could not load this state agency.'
              : response.message,
        );
      }
      final data = _map(response.data);
      final stateData = _map(data['state'] ?? data['agency']);
      selectedState = StateAgencyModel.fromJson(
        stateData.isEmpty ? data : stateData,
      );
      Get.toNamed(AppRoutes.stateAgencyDetails, arguments: selectedState);
    } on ApiException catch (error) {
      AppSnackbar.showError(title: 'State Tax Agency', message: error.message);
    } catch (_) {
      AppSnackbar.showError(
        title: 'State Tax Agency',
        message: 'Could not load this state agency. Please try again.',
      );
    }
  }

  Future<void> openOfficeDetails(IrsOfficeModel office) async {
    if (office.id.isEmpty) {
      selectedOffice = office;
      Get.toNamed(AppRoutes.irsOfficeDetails, arguments: office);
      return;
    }
    try {
      final response = await taxServicesService.getOffice(office.id);
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Could not load office details.'
              : response.message,
        );
      }
      final data = _map(response.data);
      final officeData = _map(data['office']);
      selectedOffice = IrsOfficeModel.fromJson(
        officeData.isEmpty ? data : officeData,
      );
      Get.toNamed(AppRoutes.irsOfficeDetails, arguments: selectedOffice);
    } on ApiException catch (error) {
      AppSnackbar.showError(title: 'IRS Offices', message: error.message);
    } catch (_) {
      AppSnackbar.showError(
        title: 'IRS Offices',
        message: 'Could not load office details. Please try again.',
      );
    }
  }

  Future<void> openWebsite(String value, {String title = 'Website'}) async {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      AppSnackbar.showError(title: title, message: 'No website is available.');
      return;
    }
    final parsed = Uri.tryParse(
      trimmed.contains('://') ? trimmed : 'https://$trimmed',
    );
    if (parsed == null ||
        !const ['http', 'https'].contains(parsed.scheme.toLowerCase()) ||
        parsed.host.isEmpty) {
      AppSnackbar.showError(title: title, message: 'Website URL is invalid.');
      return;
    }
    try {
      final opened = await launchUrl(
        parsed,
        mode: LaunchMode.externalApplication,
      );
      if (!opened) {
        AppSnackbar.showError(title: title, message: 'Could not open website.');
      }
    } on Exception catch (error) {
      AppSnackbar.showError(title: title, message: error.toString());
    }
  }

  Future<void> callPhone(String value, {String title = 'Phone'}) async {
    final number = value.trim();
    final normalized = number.replaceAll(RegExp(r'[^0-9+*#]'), '');
    if (normalized.isEmpty) {
      AppSnackbar.showError(
        title: title,
        message: 'No phone number is available.',
      );
      return;
    }
    try {
      final opened = await launchUrl(
        Uri(scheme: 'tel', path: normalized),
        mode: LaunchMode.externalApplication,
      );
      if (!opened) {
        AppSnackbar.showError(
          title: title,
          message: 'Could not open phone app.',
        );
      }
    } on Exception catch (error) {
      AppSnackbar.showError(title: title, message: error.toString());
    }
  }

  Future<void> openDirections(String address) async {
    if (address.trim().isEmpty) {
      AppSnackbar.showError(
        title: 'IRS Offices',
        message: 'Office address is not available.',
      );
      return;
    }
    final uri = Uri.https('www.google.com', '/maps/search/', {
      'api': '1',
      'query': address,
    });
    await openWebsite(uri.toString(), title: 'IRS Offices');
  }

  Map<String, dynamic> _map(dynamic value) =>
      value is Map<String, dynamic> ? value : <String, dynamic>{};
}

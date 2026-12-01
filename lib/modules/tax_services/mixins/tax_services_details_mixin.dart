import 'package:get/get.dart';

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

  void triggerAction(String title, String message) {
    AppSnackbar.showSuccess(title: title, message: message);
  }

  Map<String, dynamic> _map(dynamic value) =>
      value is Map<String, dynamic> ? value : <String, dynamic>{};
}

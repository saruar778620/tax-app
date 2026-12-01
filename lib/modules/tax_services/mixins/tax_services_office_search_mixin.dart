import 'package:get/get.dart';
import 'package:share_plus_platform_interface/share_plus_platform_interface.dart';

import '../../../core/network/api_exceptions.dart';
import '../../../core/utils/app_snackbar.dart';
import '../models/tax_services_models.dart';
import '../services/tax_services_service.dart';

mixin TaxServicesOfficeSearchMixin on GetxController {
  TaxServicesService get taxServicesService;
  List<StateAgencyModel> get states;
  List<IrsOfficeModel> get nearbyOffices;
  String get selectedOfficeState;
  bool get isLoadingOffices;
  set isLoadingOffices(bool value);
  String? get officesError;
  set officesError(String? value);

  Future<void> fetchNearbyOffices() async {
    if (isLoadingOffices) return;
    isLoadingOffices = true;
    officesError = null;
    nearbyOffices.clear();
    update();
    try {
      String? stateCode;
      for (final state in states) {
        if (state.name == selectedOfficeState) {
          stateCode = state.abbr;
          break;
        }
      }
      if (stateCode == null || stateCode.isEmpty) {
        throw const ApiException(message: 'Choose a state before searching.');
      }
      final response = await taxServicesService.getOffices(state: stateCode);
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Could not load IRS offices.'
              : response.message,
        );
      }
      nearbyOffices
        ..clear()
        ..addAll(_readOffices(response.data));
    } on ApiException catch (error) {
      officesError = error.message;
    } catch (error) {
      officesError = error.toString();
    } finally {
      isLoadingOffices = false;
      update();
    }
  }

  Future<void> shareNearbyOffices() async {
    if (nearbyOffices.isEmpty) {
      AppSnackbar.showError(
        title: 'IRS Offices',
        message: 'There are no office results to share.',
      );
      return;
    }
    final results = nearbyOffices
        .map((office) {
          final distance = office.distance.isEmpty
              ? ''
              : '\nDistance: ${office.distance}';
          return '${office.name}\n${office.address}$distance';
        })
        .join('\n\n');
    try {
      await SharePlatform.instance.share(
        ShareParams(title: 'Nearby IRS Offices', text: results),
      );
    } catch (error) {
      AppSnackbar.showError(
        title: 'IRS Offices',
        message: 'Could not share office results: $error',
      );
    }
  }

  List<IrsOfficeModel> _readOffices(dynamic data) {
    dynamic items = data;
    if (items is Map) {
      items =
          items['offices'] ??
          items['items'] ??
          items['results'] ??
          items['data'] ??
          const [];
    }
    if (items is! List) return [];
    return items
        .whereType<Map>()
        .map((item) => IrsOfficeModel.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }
}

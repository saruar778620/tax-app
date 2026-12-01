import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:tax_app/core/network/api_client.dart';
import 'package:tax_app/core/network/api_response_model.dart';
import 'package:tax_app/core/services/storage_service.dart';
import 'package:tax_app/modules/tax_services/mixins/tax_services_office_search_mixin.dart';
import 'package:tax_app/modules/tax_services/models/tax_services_models.dart';
import 'package:tax_app/modules/tax_services/services/tax_services_service.dart';

void main() {
  test(
    'searches offices by selected state without device coordinates',
    () async {
      final apiClient = _RecordingApiClient();
      final controller = _OfficeSearchController(
        TaxServicesService(apiClient: apiClient),
      );

      await controller.fetchNearbyOffices();

      expect(apiClient.queryParams, {'state': 'AL'});
      expect(controller.officesError, isNull);
    },
  );
}

class _RecordingApiClient extends ApiClient {
  _RecordingApiClient() : super(storage: StorageService());

  Map<String, dynamic>? queryParams;

  @override
  Future<ApiResponse> get(
    String path, {
    Map<String, dynamic>? queryParams,
  }) async {
    this.queryParams = queryParams;
    return const ApiResponse(success: true, message: '', data: []);
  }
}

class _OfficeSearchController extends GetxController
    with TaxServicesOfficeSearchMixin {
  _OfficeSearchController(this._service);

  final TaxServicesService _service;
  final List<StateAgencyModel> _states = [
    const StateAgencyModel(
      abbr: 'AL',
      name: 'Alabama',
      agencyName: 'Alabama Department of Revenue',
      subtitle: '',
      phone: '',
      website: '',
      address: '',
      hours: '',
    ),
  ];

  @override
  TaxServicesService get taxServicesService => _service;
  @override
  List<StateAgencyModel> get states => _states;
  @override
  final List<IrsOfficeModel> nearbyOffices = [];
  @override
  String get selectedOfficeState => 'Alabama';
  @override
  bool isLoadingOffices = false;
  @override
  String? officesError;
}

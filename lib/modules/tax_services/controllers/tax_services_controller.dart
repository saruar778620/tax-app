import 'dart:async';

import 'package:get/get.dart';

import '../../../core/network/api_exceptions.dart';
import '../mixins/tax_services_details_mixin.dart';
import '../models/tax_services_models.dart';
import '../services/tax_services_service.dart';

class TaxServicesController extends GetxController
    with TaxServicesDetailsMixin {
  final TaxServicesService _service = Get.find<TaxServicesService>();
  final List<StateAgencyModel> states = [];
  final List<IrsOfficeModel> nearbyOffices = [];

  String stateSearchQuery = '';
  String selectedOfficeState = '';
  IrsInfoModel? irsInfo;
  @override
  StateAgencyModel? selectedState;
  @override
  IrsOfficeModel? selectedOffice;
  bool isLoadingStates = false;
  bool isLoadingIrsInfo = false;
  @override
  bool isLoadingOffices = false;
  String? statesError;
  String? irsInfoError;
  @override
  String? officesError;
  Timer? _stateSearchTimer;
  int _stateRequest = 0;

  @override
  TaxServicesService get taxServicesService => _service;

  List<StateAgencyModel> get featuredStates => states.take(3).toList();
  List<String> get allStateNames =>
      states.skip(3).map((state) => state.name).toList();
  List<String> get officeStates => states.map((state) => state.name).toList();

  List<StateAgencyModel> get filteredStates {
    final query = stateSearchQuery.trim().toLowerCase();
    if (query.isEmpty) return states;
    return states.where((state) {
      return state.name.toLowerCase().contains(query) ||
          state.abbr.toLowerCase().contains(query);
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    fetchIrsInfo();
    fetchStates();
  }

  Future<void> fetchIrsInfo() async {
    isLoadingIrsInfo = true;
    irsInfoError = null;
    update();
    try {
      final response = await _service.getIrsInfo();
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Could not load IRS information.'
              : response.message,
        );
      }
      irsInfo = IrsInfoModel.fromJson(response.data);
    } on ApiException catch (error) {
      irsInfoError = error.message;
    } catch (_) {
      irsInfoError = 'Could not load IRS information. Please try again.';
    } finally {
      isLoadingIrsInfo = false;
      update();
    }
  }

  Future<void> fetchStates([String? search]) async {
    final request = ++_stateRequest;
    isLoadingStates = true;
    statesError = null;
    update();
    try {
      final response = await _service.getStates(search: search);
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Could not load state agencies.'
              : response.message,
        );
      }
      final data = response.data;
      final rawStates = data is List
          ? data
          : data is Map
              ? data['states'] ?? data['items'] ?? const []
              : const [];
      if (request != _stateRequest) return;
      states
        ..clear()
        ..addAll(rawStates is List
            ? rawStates
                .whereType<Map<String, dynamic>>()
                .map(StateAgencyModel.fromJson)
                .toList()
            : []);
      if (selectedOfficeState.isEmpty && states.isNotEmpty) {
        selectedOfficeState = states.first.name;
      }
    } on ApiException catch (error) {
      if (request == _stateRequest) statesError = error.message;
    } catch (_) {
      if (request == _stateRequest) {
        statesError = 'Could not load state agencies. Please try again.';
      }
    } finally {
      if (request == _stateRequest) {
        isLoadingStates = false;
        update();
      }
    }
  }

  void updateStateSearch(String value) {
    stateSearchQuery = value;
    update();
    _stateSearchTimer?.cancel();
    _stateSearchTimer = Timer(
      const Duration(milliseconds: 350),
      () => fetchStates(value),
    );
  }

  void setSelectedOfficeState(String value) {
    selectedOfficeState = value;
    update();
  }

  @override
  Future<void> fetchNearbyOffices() async {
    if (isLoadingOffices) return;
    isLoadingOffices = true;
    officesError = null;
    update();
    try {
      String? stateCode;
      for (final state in states) {
        if (state.name == selectedOfficeState) {
          stateCode = state.abbr;
          break;
        }
      }
      final response = await _service.getOffices(state: stateCode);
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Could not load IRS offices.'
              : response.message,
        );
      }
      final data = response.data;
      final rawOffices = data is List
          ? data
          : data is Map
              ? data['offices'] ?? data['items'] ?? const []
              : const [];
      nearbyOffices
        ..clear()
        ..addAll(rawOffices is List
            ? rawOffices
                .whereType<Map<String, dynamic>>()
                .map(IrsOfficeModel.fromJson)
                .toList()
            : []);
    } on ApiException catch (error) {
      officesError = error.message;
    } catch (_) {
      officesError = 'Could not load IRS offices. Please try again.';
    } finally {
      isLoadingOffices = false;
      update();
    }
  }

  @override
  void onClose() {
    _stateSearchTimer?.cancel();
    super.onClose();
  }
}

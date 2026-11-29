import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../models/tax_services_models.dart';

class TaxServicesController extends GetxController {
  String stateSearchQuery = '';
  String selectedOfficeState = 'New York';

  final List<String> officeStates = const [
    'New York',
    'California',
    'Texas',
    'Florida',
    'Washington, DC',
  ];

  final List<StateAgencyModel> featuredStates = const [
    StateAgencyModel(
      abbr: 'CA',
      name: 'California',
      agencyName: 'Franchise Tax Board',
      subtitle: 'State of California · Income tax',
      phone: '(800) 852-5711',
      website: 'ftb.ca.gov',
      address: 'PO Box 942840, Sacramento, CA 94240',
      hours: 'Mon–Fri, 8 AM – 5 PM PT',
    ),
    StateAgencyModel(
      abbr: 'NC',
      name: 'North Carolina',
      agencyName: 'NC Department of Revenue',
      subtitle: 'State of North Carolina · Income tax',
      phone: '(877) 252-3052',
      website: 'ncdor.gov',
      address: 'PO Box 25000, Raleigh, NC 27640',
      hours: 'Mon–Fri, 8 AM – 5 PM ET',
    ),
    StateAgencyModel(
      abbr: 'SC',
      name: 'South Carolina',
      agencyName: 'SC Department of Revenue',
      subtitle: 'State of South Carolina · Income tax',
      phone: '(844) 898-8542',
      website: 'dor.sc.gov',
      address: '300A Outlet Pointe Blvd, Columbia, SC 29210',
      hours: 'Mon–Fri, 8:30 AM – 5 PM ET',
    ),
  ];

  final List<String> allStateNames = const [
    'Alabama',
    'Alaska',
    'Arizona',
    'Arkansas',
    'Colorado',
  ];

  final List<IrsOfficeModel> nearbyOffices = const [
    IrsOfficeModel(
      name: 'IRS Taxpayer Assistance Center',
      address: '1111 Constitution Ave NW,\nWashington, DC 20224',
      distance: '2.5 mi',
      imageAsset: AppAssets.irsOffice1,
      phone: '1-800-829-1040',
      hours: 'Mon – Fri, 8 AM – 5 PM (ET)',
    ),
    IrsOfficeModel(
      name: 'IRS Local Office',
      address: '1200 Pennsylvania Ave NW,\nWashington, DC 20004',
      distance: '3.8 mi',
      imageAsset: AppAssets.irsOffice2,
      phone: '1-800-829-1040',
      hours: 'Mon – Fri, 8:30 AM – 4:30 PM (ET)',
    ),
  ];

  void updateStateSearch(String value) {
    stateSearchQuery = value;
    update();
  }

  void setSelectedOfficeState(String value) {
    selectedOfficeState = value;
    update();
  }

  void openStateDetails(StateAgencyModel state) {
    Get.toNamed(AppRoutes.stateAgencyDetails, arguments: state);
  }

  void openOfficeDetails(IrsOfficeModel office) {
    Get.toNamed(AppRoutes.irsOfficeDetails, arguments: office);
  }

  void triggerAction(String title, String message) {
    AppSnackbar.showSuccess(title: title, message: message);
  }
}

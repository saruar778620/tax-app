import '../../../core/network/api_exceptions.dart';
import '../../../core/utils/app_snackbar.dart';

String pdfEditorMessage(Object error) =>
    error is ApiException ? error.message : error.toString();

void showPdfEditorError(String message) {
  AppSnackbar.showError(title: 'Edit PDF', message: message);
}

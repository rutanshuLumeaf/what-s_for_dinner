part of '../core.dart';

extension AlertsHelper on BuildContext {
  void showErrorMessage({required String title, String? content, Icon? icon}) {
    ScaffoldMessenger.of(this).showSnackBar(
      AlertMessage(
        title: title,
        icon: Icon(Icons.warning,color: colorScheme.onPrimary,),
        backgroundColor: colorScheme.error,
        foregroundColor: colorScheme.onError,
      ),
    );
  }

  void showSuccessMessage({
    required String title,
    String? content,
    Icon? icon,
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      AlertMessage(
        title: title,
        icon: Icon(Icons.check_circle_outline_rounded,color: colorScheme.onPrimary),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
    );
  }
}

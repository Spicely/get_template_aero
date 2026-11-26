part of 'utils.dart';

/////////////////////////////////////////////////////////////////////////
///
/// All rights reserved.
///
/// author: Spicely
///
/// Summary: 错误类
///
/// Date: 2024年12月09日 13:38:43 Monday
///
//////////////////////////////////////////////////////////////////////////

class _Error {
  _Error._();

  void dioError(DioException dioError) {
    utils.logger.e(dioError);
  }

  void error(Object error) {
    SmartDialog.dismiss(status: SmartStatus.loading);
    utils.logger.e(error);
    switch (error) {
      case ToastException():
        SmartDialog.showToast(error.message);
      case PermissionException():
        SmartDialog.show(
          clickMaskDismiss: false,
          backType: SmartBackType.block,
          builder: (_) => PermissionDialog(exception: error),
        );
      case LoginCancelException(showPrompt: true):
        break;
      case InsufficientPointsException():
        SmartDialog.showToast('积分余额不足');
      case DioException():
        SmartDialog.showToast(error.message ?? '');
      default:
        break;
    }
  }

  void report(Object error, {StackTrace? stack}) async {
    utils.logger.e(error, stackTrace: stack);
  }
}

// get_empty_app_language.dart
//

import 'package:flutter_framework_core/app/app_helper/app_helper.dart';
import 'package:flutter_framework_core/app/localization/localization.dart';

/// Generates and returns an empty [AppLanguage].
AppLanguage getEmptyAppLanguage() {
  return AppLanguage(id: AppHelper.uuid, idTitle: '', name: '');
}

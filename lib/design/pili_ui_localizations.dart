import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:prism_ui/l10n.dart';

/// The words prism_ui's own components show, in the two languages this app
/// ships. A component that needs "Copy" reads it here rather than from the
/// app's own strings, so the components stay package-shaped.
class PiliUiLocalizations implements UiLocalizations {
  const PiliUiLocalizations(this._languageCode);

  static const LocalizationsDelegate<UiLocalizations> delegate =
      _PiliUiLocalizationsDelegate();

  final String _languageCode;

  bool get _en => _languageCode.startsWith('en');

  String _pick(String zh, String en) => _en ? en : zh;

  @override
  String get back => _pick('返回', 'Back');

  @override
  String get cancel => _pick('取消', 'Cancel');

  @override
  String get clearSearch => _pick('清除搜索', 'Clear Search');

  @override
  String get close => _pick('关闭', 'Close');

  @override
  String get copy => _pick('复制', 'Copy');

  @override
  String get cut => _pick('剪切', 'Cut');

  @override
  String get dialog => _pick('对话框', 'Dialog');

  @override
  String get hidePassword => _pick('隐藏密码', 'Hide Password');

  @override
  String get more => _pick('更多', 'More');

  @override
  String get noSearchResults => _pick('没有搜索结果', 'No Results');

  @override
  String get paste => _pick('粘贴', 'Paste');

  @override
  String get reset => _pick('重置', 'Reset');

  @override
  String get select => _pick('选择', 'Select');

  @override
  String get search => _pick('搜索', 'Search');

  @override
  String get selectAll => _pick('全选', 'Select All');

  @override
  String get showLess => _pick('收起', 'Show Less');

  @override
  String get showMore => _pick('展开', 'Show More');

  @override
  String get showPassword => _pick('显示密码', 'Show Password');

  @override
  String get sort => _pick('排序', 'Sort');

  @override
  String get submit => _pick('确定', 'Submit');
}

class _PiliUiLocalizationsDelegate
    extends LocalizationsDelegate<UiLocalizations> {
  const _PiliUiLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      locale.languageCode == 'zh' || locale.languageCode == 'en';

  @override
  Future<UiLocalizations> load(Locale locale) =>
      SynchronousFuture(PiliUiLocalizations(locale.languageCode));

  @override
  bool shouldReload(_PiliUiLocalizationsDelegate old) => false;
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Todo App';

  @override
  String get todos => 'Todos';

  @override
  String get addTodo => 'Add Todo';

  @override
  String get editTodo => 'Edit Todo';

  @override
  String get deleteTodo => 'Delete Todo';

  @override
  String get title => 'Title';

  @override
  String get description => 'Description';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get completed => 'Completed';

  @override
  String get pending => 'Pending';

  @override
  String get emptyTodos => 'No todos yet';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get myanmar => 'Myanmar';

  @override
  String get titleRequired => 'Title is required';

  @override
  String get confirmDeleteTodo => 'Delete this todo?';

  @override
  String get deleteTodoMessage => 'This action cannot be undone.';

  @override
  String get errorLoadingTodos => 'Unable to load todos';

  @override
  String get errorSavingTodo => 'Unable to save todo';

  @override
  String get errorDeletingTodo => 'Unable to delete todo';

  @override
  String get theme => 'Theme';

  @override
  String get systemTheme => 'System';

  @override
  String get lightTheme => 'Light';

  @override
  String get darkTheme => 'Dark';
}

import 'package:devlog/db_helpers/string_list_converter_drift.dart';
import 'package:devlog/utilities/app_strings/app_strings.dart';
import 'package:drift/drift.dart';

@DataClassName(MyAppString.cardModelTableName)
class DriftCardTable extends Table{
  IntColumn get id => integer().unique()();
  TextColumn get slug => text().nullable()();
  IntColumn get boardId => integer().nullable()();
  IntColumn get listId => integer().nullable()();
  TextColumn get title => text().nullable()();
  IntColumn get cardNumber => integer().nullable()();
  IntColumn get pos => integer().nullable()();
  IntColumn get totalWorkingTime => integer()();
  DateTimeColumn get dueDate => dateTime().nullable()();
  DateTimeColumn get startTime => dateTime().nullable()();
  DateTimeColumn get endTime => dateTime().nullable()();
  DateTimeColumn get archivedAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  TextColumn get status => text()();
  TextColumn get rework =>text().nullable()();
  BoolColumn get isDueDateComplete => boolean().nullable()();
  TextColumn get boardName =>text().nullable()();
  DateTimeColumn get boardCreatedAt => dateTime().nullable()();
  TextColumn get listName => text().nullable()();
  TextColumn get boardKey => text().nullable()();
  IntColumn get teamId => integer().nullable()();
  TextColumn get teamName => text().nullable()();
  TextColumn get labels => text().map(const StringListConverter()).nullable()();
}

@DataClassName(MyAppString.apiCallsStoringTable)
class DriftApiCallsStoringTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get email => text().nullable().withLength(max: 254)();
  TextColumn get data => text().nullable()();
  TextColumn get type => text().withDefault(const Constant('update')).check(type.isIn(['update', 'comment', 'duedate']))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName(MyAppString.teams)
class DriftTeams extends Table{
  IntColumn get id => integer().unique()();
  TextColumn get name => text()();
}

@DataClassName(MyAppString.userEvents)
class DriftUserEvents extends Table{
  IntColumn get cardId => integer().unique()();
  TextColumn get path => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
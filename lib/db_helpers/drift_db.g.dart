// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'drift_db.dart';

// ignore_for_file: type=lint
class $DriftCardTableTable extends DriftCardTable
    with TableInfo<$DriftCardTableTable, card_model> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DriftCardTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
      'slug', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _boardIdMeta =
      const VerificationMeta('boardId');
  @override
  late final GeneratedColumn<int> boardId = GeneratedColumn<int>(
      'board_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _listIdMeta = const VerificationMeta('listId');
  @override
  late final GeneratedColumn<int> listId = GeneratedColumn<int>(
      'list_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cardNumberMeta =
      const VerificationMeta('cardNumber');
  @override
  late final GeneratedColumn<int> cardNumber = GeneratedColumn<int>(
      'card_number', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _posMeta = const VerificationMeta('pos');
  @override
  late final GeneratedColumn<int> pos = GeneratedColumn<int>(
      'pos', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _totalWorkingTimeMeta =
      const VerificationMeta('totalWorkingTime');
  @override
  late final GeneratedColumn<int> totalWorkingTime = GeneratedColumn<int>(
      'total_working_time', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _dueDateMeta =
      const VerificationMeta('dueDate');
  @override
  late final GeneratedColumn<DateTime> dueDate = GeneratedColumn<DateTime>(
      'due_date', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _startTimeMeta =
      const VerificationMeta('startTime');
  @override
  late final GeneratedColumn<DateTime> startTime = GeneratedColumn<DateTime>(
      'start_time', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _endTimeMeta =
      const VerificationMeta('endTime');
  @override
  late final GeneratedColumn<DateTime> endTime = GeneratedColumn<DateTime>(
      'end_time', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _archivedAtMeta =
      const VerificationMeta('archivedAt');
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
      'archived_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _reworkMeta = const VerificationMeta('rework');
  @override
  late final GeneratedColumn<String> rework = GeneratedColumn<String>(
      'rework', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isDueDateCompleteMeta =
      const VerificationMeta('isDueDateComplete');
  @override
  late final GeneratedColumn<bool> isDueDateComplete = GeneratedColumn<bool>(
      'is_due_date_complete', aliasedName, true,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_due_date_complete" IN (0, 1))'));
  static const VerificationMeta _boardNameMeta =
      const VerificationMeta('boardName');
  @override
  late final GeneratedColumn<String> boardName = GeneratedColumn<String>(
      'board_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _boardCreatedAtMeta =
      const VerificationMeta('boardCreatedAt');
  @override
  late final GeneratedColumn<DateTime> boardCreatedAt =
      GeneratedColumn<DateTime>('board_created_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _listNameMeta =
      const VerificationMeta('listName');
  @override
  late final GeneratedColumn<String> listName = GeneratedColumn<String>(
      'list_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _boardKeyMeta =
      const VerificationMeta('boardKey');
  @override
  late final GeneratedColumn<String> boardKey = GeneratedColumn<String>(
      'board_key', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _teamIdMeta = const VerificationMeta('teamId');
  @override
  late final GeneratedColumn<int> teamId = GeneratedColumn<int>(
      'team_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _teamNameMeta =
      const VerificationMeta('teamName');
  @override
  late final GeneratedColumn<String> teamName = GeneratedColumn<String>(
      'team_name', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>?, String> labels =
      GeneratedColumn<String>('labels', aliasedName, true,
              type: DriftSqlType.string, requiredDuringInsert: false)
          .withConverter<List<String>?>($DriftCardTableTable.$converterlabelsn);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        slug,
        boardId,
        listId,
        title,
        cardNumber,
        pos,
        totalWorkingTime,
        dueDate,
        startTime,
        endTime,
        archivedAt,
        createdAt,
        status,
        rework,
        isDueDateComplete,
        boardName,
        boardCreatedAt,
        listName,
        boardKey,
        teamId,
        teamName,
        labels
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'drift_card_table';
  @override
  VerificationContext validateIntegrity(Insertable<card_model> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('slug')) {
      context.handle(
          _slugMeta, slug.isAcceptableOrUnknown(data['slug']!, _slugMeta));
    }
    if (data.containsKey('board_id')) {
      context.handle(_boardIdMeta,
          boardId.isAcceptableOrUnknown(data['board_id']!, _boardIdMeta));
    }
    if (data.containsKey('list_id')) {
      context.handle(_listIdMeta,
          listId.isAcceptableOrUnknown(data['list_id']!, _listIdMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    }
    if (data.containsKey('card_number')) {
      context.handle(
          _cardNumberMeta,
          cardNumber.isAcceptableOrUnknown(
              data['card_number']!, _cardNumberMeta));
    }
    if (data.containsKey('pos')) {
      context.handle(
          _posMeta, pos.isAcceptableOrUnknown(data['pos']!, _posMeta));
    }
    if (data.containsKey('total_working_time')) {
      context.handle(
          _totalWorkingTimeMeta,
          totalWorkingTime.isAcceptableOrUnknown(
              data['total_working_time']!, _totalWorkingTimeMeta));
    } else if (isInserting) {
      context.missing(_totalWorkingTimeMeta);
    }
    if (data.containsKey('due_date')) {
      context.handle(_dueDateMeta,
          dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta));
    }
    if (data.containsKey('start_time')) {
      context.handle(_startTimeMeta,
          startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta));
    }
    if (data.containsKey('end_time')) {
      context.handle(_endTimeMeta,
          endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta));
    }
    if (data.containsKey('archived_at')) {
      context.handle(
          _archivedAtMeta,
          archivedAt.isAcceptableOrUnknown(
              data['archived_at']!, _archivedAtMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('rework')) {
      context.handle(_reworkMeta,
          rework.isAcceptableOrUnknown(data['rework']!, _reworkMeta));
    }
    if (data.containsKey('is_due_date_complete')) {
      context.handle(
          _isDueDateCompleteMeta,
          isDueDateComplete.isAcceptableOrUnknown(
              data['is_due_date_complete']!, _isDueDateCompleteMeta));
    }
    if (data.containsKey('board_name')) {
      context.handle(_boardNameMeta,
          boardName.isAcceptableOrUnknown(data['board_name']!, _boardNameMeta));
    }
    if (data.containsKey('board_created_at')) {
      context.handle(
          _boardCreatedAtMeta,
          boardCreatedAt.isAcceptableOrUnknown(
              data['board_created_at']!, _boardCreatedAtMeta));
    }
    if (data.containsKey('list_name')) {
      context.handle(_listNameMeta,
          listName.isAcceptableOrUnknown(data['list_name']!, _listNameMeta));
    }
    if (data.containsKey('board_key')) {
      context.handle(_boardKeyMeta,
          boardKey.isAcceptableOrUnknown(data['board_key']!, _boardKeyMeta));
    }
    if (data.containsKey('team_id')) {
      context.handle(_teamIdMeta,
          teamId.isAcceptableOrUnknown(data['team_id']!, _teamIdMeta));
    }
    if (data.containsKey('team_name')) {
      context.handle(_teamNameMeta,
          teamName.isAcceptableOrUnknown(data['team_name']!, _teamNameMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  card_model map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return card_model(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      slug: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}slug']),
      boardId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}board_id']),
      listId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}list_id']),
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title']),
      cardNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}card_number']),
      pos: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}pos']),
      totalWorkingTime: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}total_working_time'])!,
      dueDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}due_date']),
      startTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_time']),
      endTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}end_time']),
      archivedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}archived_at']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      rework: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}rework']),
      isDueDateComplete: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}is_due_date_complete']),
      boardName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}board_name']),
      boardCreatedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}board_created_at']),
      listName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}list_name']),
      boardKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}board_key']),
      teamId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}team_id']),
      teamName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}team_name']),
      labels: $DriftCardTableTable.$converterlabelsn.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}labels'])),
    );
  }

  @override
  $DriftCardTableTable createAlias(String alias) {
    return $DriftCardTableTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converterlabels =
      const StringListConverter();
  static TypeConverter<List<String>?, String?> $converterlabelsn =
      NullAwareTypeConverter.wrap($converterlabels);
}

class card_model extends DataClass implements Insertable<card_model> {
  final int id;
  final String? slug;
  final int? boardId;
  final int? listId;
  final String? title;
  final int? cardNumber;
  final int? pos;
  final int totalWorkingTime;
  final DateTime? dueDate;
  final DateTime? startTime;
  final DateTime? endTime;
  final DateTime? archivedAt;
  final DateTime? createdAt;
  final String status;
  final String? rework;
  final bool? isDueDateComplete;
  final String? boardName;
  final DateTime? boardCreatedAt;
  final String? listName;
  final String? boardKey;
  final int? teamId;
  final String? teamName;
  final List<String>? labels;
  const card_model(
      {required this.id,
      this.slug,
      this.boardId,
      this.listId,
      this.title,
      this.cardNumber,
      this.pos,
      required this.totalWorkingTime,
      this.dueDate,
      this.startTime,
      this.endTime,
      this.archivedAt,
      this.createdAt,
      required this.status,
      this.rework,
      this.isDueDateComplete,
      this.boardName,
      this.boardCreatedAt,
      this.listName,
      this.boardKey,
      this.teamId,
      this.teamName,
      this.labels});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || slug != null) {
      map['slug'] = Variable<String>(slug);
    }
    if (!nullToAbsent || boardId != null) {
      map['board_id'] = Variable<int>(boardId);
    }
    if (!nullToAbsent || listId != null) {
      map['list_id'] = Variable<int>(listId);
    }
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    if (!nullToAbsent || cardNumber != null) {
      map['card_number'] = Variable<int>(cardNumber);
    }
    if (!nullToAbsent || pos != null) {
      map['pos'] = Variable<int>(pos);
    }
    map['total_working_time'] = Variable<int>(totalWorkingTime);
    if (!nullToAbsent || dueDate != null) {
      map['due_date'] = Variable<DateTime>(dueDate);
    }
    if (!nullToAbsent || startTime != null) {
      map['start_time'] = Variable<DateTime>(startTime);
    }
    if (!nullToAbsent || endTime != null) {
      map['end_time'] = Variable<DateTime>(endTime);
    }
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || rework != null) {
      map['rework'] = Variable<String>(rework);
    }
    if (!nullToAbsent || isDueDateComplete != null) {
      map['is_due_date_complete'] = Variable<bool>(isDueDateComplete);
    }
    if (!nullToAbsent || boardName != null) {
      map['board_name'] = Variable<String>(boardName);
    }
    if (!nullToAbsent || boardCreatedAt != null) {
      map['board_created_at'] = Variable<DateTime>(boardCreatedAt);
    }
    if (!nullToAbsent || listName != null) {
      map['list_name'] = Variable<String>(listName);
    }
    if (!nullToAbsent || boardKey != null) {
      map['board_key'] = Variable<String>(boardKey);
    }
    if (!nullToAbsent || teamId != null) {
      map['team_id'] = Variable<int>(teamId);
    }
    if (!nullToAbsent || teamName != null) {
      map['team_name'] = Variable<String>(teamName);
    }
    if (!nullToAbsent || labels != null) {
      map['labels'] = Variable<String>(
          $DriftCardTableTable.$converterlabelsn.toSql(labels));
    }
    return map;
  }

  DriftCardTableCompanion toCompanion(bool nullToAbsent) {
    return DriftCardTableCompanion(
      id: Value(id),
      slug: slug == null && nullToAbsent ? const Value.absent() : Value(slug),
      boardId: boardId == null && nullToAbsent
          ? const Value.absent()
          : Value(boardId),
      listId:
          listId == null && nullToAbsent ? const Value.absent() : Value(listId),
      title:
          title == null && nullToAbsent ? const Value.absent() : Value(title),
      cardNumber: cardNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(cardNumber),
      pos: pos == null && nullToAbsent ? const Value.absent() : Value(pos),
      totalWorkingTime: Value(totalWorkingTime),
      dueDate: dueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDate),
      startTime: startTime == null && nullToAbsent
          ? const Value.absent()
          : Value(startTime),
      endTime: endTime == null && nullToAbsent
          ? const Value.absent()
          : Value(endTime),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      status: Value(status),
      rework:
          rework == null && nullToAbsent ? const Value.absent() : Value(rework),
      isDueDateComplete: isDueDateComplete == null && nullToAbsent
          ? const Value.absent()
          : Value(isDueDateComplete),
      boardName: boardName == null && nullToAbsent
          ? const Value.absent()
          : Value(boardName),
      boardCreatedAt: boardCreatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(boardCreatedAt),
      listName: listName == null && nullToAbsent
          ? const Value.absent()
          : Value(listName),
      boardKey: boardKey == null && nullToAbsent
          ? const Value.absent()
          : Value(boardKey),
      teamId:
          teamId == null && nullToAbsent ? const Value.absent() : Value(teamId),
      teamName: teamName == null && nullToAbsent
          ? const Value.absent()
          : Value(teamName),
      labels:
          labels == null && nullToAbsent ? const Value.absent() : Value(labels),
    );
  }

  factory card_model.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return card_model(
      id: serializer.fromJson<int>(json['id']),
      slug: serializer.fromJson<String?>(json['slug']),
      boardId: serializer.fromJson<int?>(json['boardId']),
      listId: serializer.fromJson<int?>(json['listId']),
      title: serializer.fromJson<String?>(json['title']),
      cardNumber: serializer.fromJson<int?>(json['cardNumber']),
      pos: serializer.fromJson<int?>(json['pos']),
      totalWorkingTime: serializer.fromJson<int>(json['totalWorkingTime']),
      dueDate: serializer.fromJson<DateTime?>(json['dueDate']),
      startTime: serializer.fromJson<DateTime?>(json['startTime']),
      endTime: serializer.fromJson<DateTime?>(json['endTime']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      status: serializer.fromJson<String>(json['status']),
      rework: serializer.fromJson<String?>(json['rework']),
      isDueDateComplete: serializer.fromJson<bool?>(json['isDueDateComplete']),
      boardName: serializer.fromJson<String?>(json['boardName']),
      boardCreatedAt: serializer.fromJson<DateTime?>(json['boardCreatedAt']),
      listName: serializer.fromJson<String?>(json['listName']),
      boardKey: serializer.fromJson<String?>(json['boardKey']),
      teamId: serializer.fromJson<int?>(json['teamId']),
      teamName: serializer.fromJson<String?>(json['teamName']),
      labels: serializer.fromJson<List<String>?>(json['labels']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'slug': serializer.toJson<String?>(slug),
      'boardId': serializer.toJson<int?>(boardId),
      'listId': serializer.toJson<int?>(listId),
      'title': serializer.toJson<String?>(title),
      'cardNumber': serializer.toJson<int?>(cardNumber),
      'pos': serializer.toJson<int?>(pos),
      'totalWorkingTime': serializer.toJson<int>(totalWorkingTime),
      'dueDate': serializer.toJson<DateTime?>(dueDate),
      'startTime': serializer.toJson<DateTime?>(startTime),
      'endTime': serializer.toJson<DateTime?>(endTime),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'status': serializer.toJson<String>(status),
      'rework': serializer.toJson<String?>(rework),
      'isDueDateComplete': serializer.toJson<bool?>(isDueDateComplete),
      'boardName': serializer.toJson<String?>(boardName),
      'boardCreatedAt': serializer.toJson<DateTime?>(boardCreatedAt),
      'listName': serializer.toJson<String?>(listName),
      'boardKey': serializer.toJson<String?>(boardKey),
      'teamId': serializer.toJson<int?>(teamId),
      'teamName': serializer.toJson<String?>(teamName),
      'labels': serializer.toJson<List<String>?>(labels),
    };
  }

  card_model copyWith(
          {int? id,
          Value<String?> slug = const Value.absent(),
          Value<int?> boardId = const Value.absent(),
          Value<int?> listId = const Value.absent(),
          Value<String?> title = const Value.absent(),
          Value<int?> cardNumber = const Value.absent(),
          Value<int?> pos = const Value.absent(),
          int? totalWorkingTime,
          Value<DateTime?> dueDate = const Value.absent(),
          Value<DateTime?> startTime = const Value.absent(),
          Value<DateTime?> endTime = const Value.absent(),
          Value<DateTime?> archivedAt = const Value.absent(),
          Value<DateTime?> createdAt = const Value.absent(),
          String? status,
          Value<String?> rework = const Value.absent(),
          Value<bool?> isDueDateComplete = const Value.absent(),
          Value<String?> boardName = const Value.absent(),
          Value<DateTime?> boardCreatedAt = const Value.absent(),
          Value<String?> listName = const Value.absent(),
          Value<String?> boardKey = const Value.absent(),
          Value<int?> teamId = const Value.absent(),
          Value<String?> teamName = const Value.absent(),
          Value<List<String>?> labels = const Value.absent()}) =>
      card_model(
        id: id ?? this.id,
        slug: slug.present ? slug.value : this.slug,
        boardId: boardId.present ? boardId.value : this.boardId,
        listId: listId.present ? listId.value : this.listId,
        title: title.present ? title.value : this.title,
        cardNumber: cardNumber.present ? cardNumber.value : this.cardNumber,
        pos: pos.present ? pos.value : this.pos,
        totalWorkingTime: totalWorkingTime ?? this.totalWorkingTime,
        dueDate: dueDate.present ? dueDate.value : this.dueDate,
        startTime: startTime.present ? startTime.value : this.startTime,
        endTime: endTime.present ? endTime.value : this.endTime,
        archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
        createdAt: createdAt.present ? createdAt.value : this.createdAt,
        status: status ?? this.status,
        rework: rework.present ? rework.value : this.rework,
        isDueDateComplete: isDueDateComplete.present
            ? isDueDateComplete.value
            : this.isDueDateComplete,
        boardName: boardName.present ? boardName.value : this.boardName,
        boardCreatedAt:
            boardCreatedAt.present ? boardCreatedAt.value : this.boardCreatedAt,
        listName: listName.present ? listName.value : this.listName,
        boardKey: boardKey.present ? boardKey.value : this.boardKey,
        teamId: teamId.present ? teamId.value : this.teamId,
        teamName: teamName.present ? teamName.value : this.teamName,
        labels: labels.present ? labels.value : this.labels,
      );
  card_model copyWithCompanion(DriftCardTableCompanion data) {
    return card_model(
      id: data.id.present ? data.id.value : this.id,
      slug: data.slug.present ? data.slug.value : this.slug,
      boardId: data.boardId.present ? data.boardId.value : this.boardId,
      listId: data.listId.present ? data.listId.value : this.listId,
      title: data.title.present ? data.title.value : this.title,
      cardNumber:
          data.cardNumber.present ? data.cardNumber.value : this.cardNumber,
      pos: data.pos.present ? data.pos.value : this.pos,
      totalWorkingTime: data.totalWorkingTime.present
          ? data.totalWorkingTime.value
          : this.totalWorkingTime,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
      archivedAt:
          data.archivedAt.present ? data.archivedAt.value : this.archivedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      status: data.status.present ? data.status.value : this.status,
      rework: data.rework.present ? data.rework.value : this.rework,
      isDueDateComplete: data.isDueDateComplete.present
          ? data.isDueDateComplete.value
          : this.isDueDateComplete,
      boardName: data.boardName.present ? data.boardName.value : this.boardName,
      boardCreatedAt: data.boardCreatedAt.present
          ? data.boardCreatedAt.value
          : this.boardCreatedAt,
      listName: data.listName.present ? data.listName.value : this.listName,
      boardKey: data.boardKey.present ? data.boardKey.value : this.boardKey,
      teamId: data.teamId.present ? data.teamId.value : this.teamId,
      teamName: data.teamName.present ? data.teamName.value : this.teamName,
      labels: data.labels.present ? data.labels.value : this.labels,
    );
  }

  @override
  String toString() {
    return (StringBuffer('card_model(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('boardId: $boardId, ')
          ..write('listId: $listId, ')
          ..write('title: $title, ')
          ..write('cardNumber: $cardNumber, ')
          ..write('pos: $pos, ')
          ..write('totalWorkingTime: $totalWorkingTime, ')
          ..write('dueDate: $dueDate, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('status: $status, ')
          ..write('rework: $rework, ')
          ..write('isDueDateComplete: $isDueDateComplete, ')
          ..write('boardName: $boardName, ')
          ..write('boardCreatedAt: $boardCreatedAt, ')
          ..write('listName: $listName, ')
          ..write('boardKey: $boardKey, ')
          ..write('teamId: $teamId, ')
          ..write('teamName: $teamName, ')
          ..write('labels: $labels')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        id,
        slug,
        boardId,
        listId,
        title,
        cardNumber,
        pos,
        totalWorkingTime,
        dueDate,
        startTime,
        endTime,
        archivedAt,
        createdAt,
        status,
        rework,
        isDueDateComplete,
        boardName,
        boardCreatedAt,
        listName,
        boardKey,
        teamId,
        teamName,
        labels
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is card_model &&
          other.id == this.id &&
          other.slug == this.slug &&
          other.boardId == this.boardId &&
          other.listId == this.listId &&
          other.title == this.title &&
          other.cardNumber == this.cardNumber &&
          other.pos == this.pos &&
          other.totalWorkingTime == this.totalWorkingTime &&
          other.dueDate == this.dueDate &&
          other.startTime == this.startTime &&
          other.endTime == this.endTime &&
          other.archivedAt == this.archivedAt &&
          other.createdAt == this.createdAt &&
          other.status == this.status &&
          other.rework == this.rework &&
          other.isDueDateComplete == this.isDueDateComplete &&
          other.boardName == this.boardName &&
          other.boardCreatedAt == this.boardCreatedAt &&
          other.listName == this.listName &&
          other.boardKey == this.boardKey &&
          other.teamId == this.teamId &&
          other.teamName == this.teamName &&
          other.labels == this.labels);
}

class DriftCardTableCompanion extends UpdateCompanion<card_model> {
  final Value<int> id;
  final Value<String?> slug;
  final Value<int?> boardId;
  final Value<int?> listId;
  final Value<String?> title;
  final Value<int?> cardNumber;
  final Value<int?> pos;
  final Value<int> totalWorkingTime;
  final Value<DateTime?> dueDate;
  final Value<DateTime?> startTime;
  final Value<DateTime?> endTime;
  final Value<DateTime?> archivedAt;
  final Value<DateTime?> createdAt;
  final Value<String> status;
  final Value<String?> rework;
  final Value<bool?> isDueDateComplete;
  final Value<String?> boardName;
  final Value<DateTime?> boardCreatedAt;
  final Value<String?> listName;
  final Value<String?> boardKey;
  final Value<int?> teamId;
  final Value<String?> teamName;
  final Value<List<String>?> labels;
  final Value<int> rowid;
  const DriftCardTableCompanion({
    this.id = const Value.absent(),
    this.slug = const Value.absent(),
    this.boardId = const Value.absent(),
    this.listId = const Value.absent(),
    this.title = const Value.absent(),
    this.cardNumber = const Value.absent(),
    this.pos = const Value.absent(),
    this.totalWorkingTime = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.status = const Value.absent(),
    this.rework = const Value.absent(),
    this.isDueDateComplete = const Value.absent(),
    this.boardName = const Value.absent(),
    this.boardCreatedAt = const Value.absent(),
    this.listName = const Value.absent(),
    this.boardKey = const Value.absent(),
    this.teamId = const Value.absent(),
    this.teamName = const Value.absent(),
    this.labels = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DriftCardTableCompanion.insert({
    required int id,
    this.slug = const Value.absent(),
    this.boardId = const Value.absent(),
    this.listId = const Value.absent(),
    this.title = const Value.absent(),
    this.cardNumber = const Value.absent(),
    this.pos = const Value.absent(),
    required int totalWorkingTime,
    this.dueDate = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    required String status,
    this.rework = const Value.absent(),
    this.isDueDateComplete = const Value.absent(),
    this.boardName = const Value.absent(),
    this.boardCreatedAt = const Value.absent(),
    this.listName = const Value.absent(),
    this.boardKey = const Value.absent(),
    this.teamId = const Value.absent(),
    this.teamName = const Value.absent(),
    this.labels = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        totalWorkingTime = Value(totalWorkingTime),
        status = Value(status);
  static Insertable<card_model> custom({
    Expression<int>? id,
    Expression<String>? slug,
    Expression<int>? boardId,
    Expression<int>? listId,
    Expression<String>? title,
    Expression<int>? cardNumber,
    Expression<int>? pos,
    Expression<int>? totalWorkingTime,
    Expression<DateTime>? dueDate,
    Expression<DateTime>? startTime,
    Expression<DateTime>? endTime,
    Expression<DateTime>? archivedAt,
    Expression<DateTime>? createdAt,
    Expression<String>? status,
    Expression<String>? rework,
    Expression<bool>? isDueDateComplete,
    Expression<String>? boardName,
    Expression<DateTime>? boardCreatedAt,
    Expression<String>? listName,
    Expression<String>? boardKey,
    Expression<int>? teamId,
    Expression<String>? teamName,
    Expression<String>? labels,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slug != null) 'slug': slug,
      if (boardId != null) 'board_id': boardId,
      if (listId != null) 'list_id': listId,
      if (title != null) 'title': title,
      if (cardNumber != null) 'card_number': cardNumber,
      if (pos != null) 'pos': pos,
      if (totalWorkingTime != null) 'total_working_time': totalWorkingTime,
      if (dueDate != null) 'due_date': dueDate,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (archivedAt != null) 'archived_at': archivedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (status != null) 'status': status,
      if (rework != null) 'rework': rework,
      if (isDueDateComplete != null) 'is_due_date_complete': isDueDateComplete,
      if (boardName != null) 'board_name': boardName,
      if (boardCreatedAt != null) 'board_created_at': boardCreatedAt,
      if (listName != null) 'list_name': listName,
      if (boardKey != null) 'board_key': boardKey,
      if (teamId != null) 'team_id': teamId,
      if (teamName != null) 'team_name': teamName,
      if (labels != null) 'labels': labels,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DriftCardTableCompanion copyWith(
      {Value<int>? id,
      Value<String?>? slug,
      Value<int?>? boardId,
      Value<int?>? listId,
      Value<String?>? title,
      Value<int?>? cardNumber,
      Value<int?>? pos,
      Value<int>? totalWorkingTime,
      Value<DateTime?>? dueDate,
      Value<DateTime?>? startTime,
      Value<DateTime?>? endTime,
      Value<DateTime?>? archivedAt,
      Value<DateTime?>? createdAt,
      Value<String>? status,
      Value<String?>? rework,
      Value<bool?>? isDueDateComplete,
      Value<String?>? boardName,
      Value<DateTime?>? boardCreatedAt,
      Value<String?>? listName,
      Value<String?>? boardKey,
      Value<int?>? teamId,
      Value<String?>? teamName,
      Value<List<String>?>? labels,
      Value<int>? rowid}) {
    return DriftCardTableCompanion(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      boardId: boardId ?? this.boardId,
      listId: listId ?? this.listId,
      title: title ?? this.title,
      cardNumber: cardNumber ?? this.cardNumber,
      pos: pos ?? this.pos,
      totalWorkingTime: totalWorkingTime ?? this.totalWorkingTime,
      dueDate: dueDate ?? this.dueDate,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      archivedAt: archivedAt ?? this.archivedAt,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      rework: rework ?? this.rework,
      isDueDateComplete: isDueDateComplete ?? this.isDueDateComplete,
      boardName: boardName ?? this.boardName,
      boardCreatedAt: boardCreatedAt ?? this.boardCreatedAt,
      listName: listName ?? this.listName,
      boardKey: boardKey ?? this.boardKey,
      teamId: teamId ?? this.teamId,
      teamName: teamName ?? this.teamName,
      labels: labels ?? this.labels,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (boardId.present) {
      map['board_id'] = Variable<int>(boardId.value);
    }
    if (listId.present) {
      map['list_id'] = Variable<int>(listId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (cardNumber.present) {
      map['card_number'] = Variable<int>(cardNumber.value);
    }
    if (pos.present) {
      map['pos'] = Variable<int>(pos.value);
    }
    if (totalWorkingTime.present) {
      map['total_working_time'] = Variable<int>(totalWorkingTime.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<DateTime>(dueDate.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<DateTime>(startTime.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<DateTime>(endTime.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rework.present) {
      map['rework'] = Variable<String>(rework.value);
    }
    if (isDueDateComplete.present) {
      map['is_due_date_complete'] = Variable<bool>(isDueDateComplete.value);
    }
    if (boardName.present) {
      map['board_name'] = Variable<String>(boardName.value);
    }
    if (boardCreatedAt.present) {
      map['board_created_at'] = Variable<DateTime>(boardCreatedAt.value);
    }
    if (listName.present) {
      map['list_name'] = Variable<String>(listName.value);
    }
    if (boardKey.present) {
      map['board_key'] = Variable<String>(boardKey.value);
    }
    if (teamId.present) {
      map['team_id'] = Variable<int>(teamId.value);
    }
    if (teamName.present) {
      map['team_name'] = Variable<String>(teamName.value);
    }
    if (labels.present) {
      map['labels'] = Variable<String>(
          $DriftCardTableTable.$converterlabelsn.toSql(labels.value));
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DriftCardTableCompanion(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('boardId: $boardId, ')
          ..write('listId: $listId, ')
          ..write('title: $title, ')
          ..write('cardNumber: $cardNumber, ')
          ..write('pos: $pos, ')
          ..write('totalWorkingTime: $totalWorkingTime, ')
          ..write('dueDate: $dueDate, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('status: $status, ')
          ..write('rework: $rework, ')
          ..write('isDueDateComplete: $isDueDateComplete, ')
          ..write('boardName: $boardName, ')
          ..write('boardCreatedAt: $boardCreatedAt, ')
          ..write('listName: $listName, ')
          ..write('boardKey: $boardKey, ')
          ..write('teamId: $teamId, ')
          ..write('teamName: $teamName, ')
          ..write('labels: $labels, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DriftApiCallsStoringTableTable extends DriftApiCallsStoringTable
    with TableInfo<$DriftApiCallsStoringTableTable, api_call_store> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DriftApiCallsStoringTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
      'email', aliasedName, true,
      additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 254),
      type: DriftSqlType.string,
      requiredDuringInsert: false);
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
      'data', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      check: () => type.isIn(['update', 'comment', 'duedate']),
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('update'));
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [id, email, data, type, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'drift_api_calls_storing_table';
  @override
  VerificationContext validateIntegrity(Insertable<api_call_store> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('email')) {
      context.handle(
          _emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    }
    if (data.containsKey('data')) {
      context.handle(
          _dataMeta, this.data.isAcceptableOrUnknown(data['data']!, _dataMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  api_call_store map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return api_call_store(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      email: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}email']),
      data: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data']),
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $DriftApiCallsStoringTableTable createAlias(String alias) {
    return $DriftApiCallsStoringTableTable(attachedDatabase, alias);
  }
}

class api_call_store extends DataClass implements Insertable<api_call_store> {
  final int id;
  final String? email;
  final String? data;
  final String type;
  final DateTime updatedAt;
  const api_call_store(
      {required this.id,
      this.email,
      this.data,
      required this.type,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || data != null) {
      map['data'] = Variable<String>(data);
    }
    map['type'] = Variable<String>(type);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  DriftApiCallsStoringTableCompanion toCompanion(bool nullToAbsent) {
    return DriftApiCallsStoringTableCompanion(
      id: Value(id),
      email:
          email == null && nullToAbsent ? const Value.absent() : Value(email),
      data: data == null && nullToAbsent ? const Value.absent() : Value(data),
      type: Value(type),
      updatedAt: Value(updatedAt),
    );
  }

  factory api_call_store.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return api_call_store(
      id: serializer.fromJson<int>(json['id']),
      email: serializer.fromJson<String?>(json['email']),
      data: serializer.fromJson<String?>(json['data']),
      type: serializer.fromJson<String>(json['type']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'email': serializer.toJson<String?>(email),
      'data': serializer.toJson<String?>(data),
      'type': serializer.toJson<String>(type),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  api_call_store copyWith(
          {int? id,
          Value<String?> email = const Value.absent(),
          Value<String?> data = const Value.absent(),
          String? type,
          DateTime? updatedAt}) =>
      api_call_store(
        id: id ?? this.id,
        email: email.present ? email.value : this.email,
        data: data.present ? data.value : this.data,
        type: type ?? this.type,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  api_call_store copyWithCompanion(DriftApiCallsStoringTableCompanion data) {
    return api_call_store(
      id: data.id.present ? data.id.value : this.id,
      email: data.email.present ? data.email.value : this.email,
      data: data.data.present ? data.data.value : this.data,
      type: data.type.present ? data.type.value : this.type,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('api_call_store(')
          ..write('id: $id, ')
          ..write('email: $email, ')
          ..write('data: $data, ')
          ..write('type: $type, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, email, data, type, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is api_call_store &&
          other.id == this.id &&
          other.email == this.email &&
          other.data == this.data &&
          other.type == this.type &&
          other.updatedAt == this.updatedAt);
}

class DriftApiCallsStoringTableCompanion
    extends UpdateCompanion<api_call_store> {
  final Value<int> id;
  final Value<String?> email;
  final Value<String?> data;
  final Value<String> type;
  final Value<DateTime> updatedAt;
  const DriftApiCallsStoringTableCompanion({
    this.id = const Value.absent(),
    this.email = const Value.absent(),
    this.data = const Value.absent(),
    this.type = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  DriftApiCallsStoringTableCompanion.insert({
    this.id = const Value.absent(),
    this.email = const Value.absent(),
    this.data = const Value.absent(),
    this.type = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  static Insertable<api_call_store> custom({
    Expression<int>? id,
    Expression<String>? email,
    Expression<String>? data,
    Expression<String>? type,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (email != null) 'email': email,
      if (data != null) 'data': data,
      if (type != null) 'type': type,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  DriftApiCallsStoringTableCompanion copyWith(
      {Value<int>? id,
      Value<String?>? email,
      Value<String?>? data,
      Value<String>? type,
      Value<DateTime>? updatedAt}) {
    return DriftApiCallsStoringTableCompanion(
      id: id ?? this.id,
      email: email ?? this.email,
      data: data ?? this.data,
      type: type ?? this.type,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DriftApiCallsStoringTableCompanion(')
          ..write('id: $id, ')
          ..write('email: $email, ')
          ..write('data: $data, ')
          ..write('type: $type, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $DriftTeamsTable extends DriftTeams
    with TableInfo<$DriftTeamsTable, teams> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DriftTeamsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'drift_teams';
  @override
  VerificationContext validateIntegrity(Insertable<teams> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  teams map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return teams(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
    );
  }

  @override
  $DriftTeamsTable createAlias(String alias) {
    return $DriftTeamsTable(attachedDatabase, alias);
  }
}

class teams extends DataClass implements Insertable<teams> {
  final int id;
  final String name;
  const teams({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    return map;
  }

  DriftTeamsCompanion toCompanion(bool nullToAbsent) {
    return DriftTeamsCompanion(
      id: Value(id),
      name: Value(name),
    );
  }

  factory teams.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return teams(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
    };
  }

  teams copyWith({int? id, String? name}) => teams(
        id: id ?? this.id,
        name: name ?? this.name,
      );
  teams copyWithCompanion(DriftTeamsCompanion data) {
    return teams(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('teams(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is teams && other.id == this.id && other.name == this.name);
}

class DriftTeamsCompanion extends UpdateCompanion<teams> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> rowid;
  const DriftTeamsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DriftTeamsCompanion.insert({
    required int id,
    required String name,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name);
  static Insertable<teams> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DriftTeamsCompanion copyWith(
      {Value<int>? id, Value<String>? name, Value<int>? rowid}) {
    return DriftTeamsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DriftTeamsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DriftUserEventsTable extends DriftUserEvents
    with TableInfo<$DriftUserEventsTable, userevents> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DriftUserEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  @override
  late final GeneratedColumn<int> cardId = GeneratedColumn<int>(
      'card_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  @override
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
      'path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [cardId, path, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'drift_user_events';
  @override
  VerificationContext validateIntegrity(Insertable<userevents> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('card_id')) {
      context.handle(_cardIdMeta,
          cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta));
    } else if (isInserting) {
      context.missing(_cardIdMeta);
    }
    if (data.containsKey('path')) {
      context.handle(
          _pathMeta, path.isAcceptableOrUnknown(data['path']!, _pathMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  userevents map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return userevents(
      cardId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}card_id'])!,
      path: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}path']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $DriftUserEventsTable createAlias(String alias) {
    return $DriftUserEventsTable(attachedDatabase, alias);
  }
}

class userevents extends DataClass implements Insertable<userevents> {
  final int cardId;
  final String? path;
  final DateTime createdAt;
  const userevents({required this.cardId, this.path, required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['card_id'] = Variable<int>(cardId);
    if (!nullToAbsent || path != null) {
      map['path'] = Variable<String>(path);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  DriftUserEventsCompanion toCompanion(bool nullToAbsent) {
    return DriftUserEventsCompanion(
      cardId: Value(cardId),
      path: path == null && nullToAbsent ? const Value.absent() : Value(path),
      createdAt: Value(createdAt),
    );
  }

  factory userevents.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return userevents(
      cardId: serializer.fromJson<int>(json['cardId']),
      path: serializer.fromJson<String?>(json['path']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'cardId': serializer.toJson<int>(cardId),
      'path': serializer.toJson<String?>(path),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  userevents copyWith(
          {int? cardId,
          Value<String?> path = const Value.absent(),
          DateTime? createdAt}) =>
      userevents(
        cardId: cardId ?? this.cardId,
        path: path.present ? path.value : this.path,
        createdAt: createdAt ?? this.createdAt,
      );
  userevents copyWithCompanion(DriftUserEventsCompanion data) {
    return userevents(
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      path: data.path.present ? data.path.value : this.path,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('userevents(')
          ..write('cardId: $cardId, ')
          ..write('path: $path, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(cardId, path, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is userevents &&
          other.cardId == this.cardId &&
          other.path == this.path &&
          other.createdAt == this.createdAt);
}

class DriftUserEventsCompanion extends UpdateCompanion<userevents> {
  final Value<int> cardId;
  final Value<String?> path;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const DriftUserEventsCompanion({
    this.cardId = const Value.absent(),
    this.path = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DriftUserEventsCompanion.insert({
    required int cardId,
    this.path = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : cardId = Value(cardId);
  static Insertable<userevents> custom({
    Expression<int>? cardId,
    Expression<String>? path,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (cardId != null) 'card_id': cardId,
      if (path != null) 'path': path,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DriftUserEventsCompanion copyWith(
      {Value<int>? cardId,
      Value<String?>? path,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return DriftUserEventsCompanion(
      cardId: cardId ?? this.cardId,
      path: path ?? this.path,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cardId.present) {
      map['card_id'] = Variable<int>(cardId.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DriftUserEventsCompanion(')
          ..write('cardId: $cardId, ')
          ..write('path: $path, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DriftCardTableTable driftCardTable = $DriftCardTableTable(this);
  late final $DriftApiCallsStoringTableTable driftApiCallsStoringTable =
      $DriftApiCallsStoringTableTable(this);
  late final $DriftTeamsTable driftTeams = $DriftTeamsTable(this);
  late final $DriftUserEventsTable driftUserEvents =
      $DriftUserEventsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [driftCardTable, driftApiCallsStoringTable, driftTeams, driftUserEvents];
}

typedef $$DriftCardTableTableCreateCompanionBuilder = DriftCardTableCompanion
    Function({
  required int id,
  Value<String?> slug,
  Value<int?> boardId,
  Value<int?> listId,
  Value<String?> title,
  Value<int?> cardNumber,
  Value<int?> pos,
  required int totalWorkingTime,
  Value<DateTime?> dueDate,
  Value<DateTime?> startTime,
  Value<DateTime?> endTime,
  Value<DateTime?> archivedAt,
  Value<DateTime?> createdAt,
  required String status,
  Value<String?> rework,
  Value<bool?> isDueDateComplete,
  Value<String?> boardName,
  Value<DateTime?> boardCreatedAt,
  Value<String?> listName,
  Value<String?> boardKey,
  Value<int?> teamId,
  Value<String?> teamName,
  Value<List<String>?> labels,
  Value<int> rowid,
});
typedef $$DriftCardTableTableUpdateCompanionBuilder = DriftCardTableCompanion
    Function({
  Value<int> id,
  Value<String?> slug,
  Value<int?> boardId,
  Value<int?> listId,
  Value<String?> title,
  Value<int?> cardNumber,
  Value<int?> pos,
  Value<int> totalWorkingTime,
  Value<DateTime?> dueDate,
  Value<DateTime?> startTime,
  Value<DateTime?> endTime,
  Value<DateTime?> archivedAt,
  Value<DateTime?> createdAt,
  Value<String> status,
  Value<String?> rework,
  Value<bool?> isDueDateComplete,
  Value<String?> boardName,
  Value<DateTime?> boardCreatedAt,
  Value<String?> listName,
  Value<String?> boardKey,
  Value<int?> teamId,
  Value<String?> teamName,
  Value<List<String>?> labels,
  Value<int> rowid,
});

class $$DriftCardTableTableFilterComposer
    extends Composer<_$AppDatabase, $DriftCardTableTable> {
  $$DriftCardTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get slug => $composableBuilder(
      column: $table.slug, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get boardId => $composableBuilder(
      column: $table.boardId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get listId => $composableBuilder(
      column: $table.listId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get cardNumber => $composableBuilder(
      column: $table.cardNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get pos => $composableBuilder(
      column: $table.pos, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalWorkingTime => $composableBuilder(
      column: $table.totalWorkingTime,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dueDate => $composableBuilder(
      column: $table.dueDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startTime => $composableBuilder(
      column: $table.startTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endTime => $composableBuilder(
      column: $table.endTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get rework => $composableBuilder(
      column: $table.rework, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isDueDateComplete => $composableBuilder(
      column: $table.isDueDateComplete,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get boardName => $composableBuilder(
      column: $table.boardName, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get boardCreatedAt => $composableBuilder(
      column: $table.boardCreatedAt,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get listName => $composableBuilder(
      column: $table.listName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get boardKey => $composableBuilder(
      column: $table.boardKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get teamId => $composableBuilder(
      column: $table.teamId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get teamName => $composableBuilder(
      column: $table.teamName, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<List<String>?, List<String>, String>
      get labels => $composableBuilder(
          column: $table.labels,
          builder: (column) => ColumnWithTypeConverterFilters(column));
}

class $$DriftCardTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DriftCardTableTable> {
  $$DriftCardTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get slug => $composableBuilder(
      column: $table.slug, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get boardId => $composableBuilder(
      column: $table.boardId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get listId => $composableBuilder(
      column: $table.listId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get cardNumber => $composableBuilder(
      column: $table.cardNumber, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get pos => $composableBuilder(
      column: $table.pos, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalWorkingTime => $composableBuilder(
      column: $table.totalWorkingTime,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dueDate => $composableBuilder(
      column: $table.dueDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startTime => $composableBuilder(
      column: $table.startTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endTime => $composableBuilder(
      column: $table.endTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get rework => $composableBuilder(
      column: $table.rework, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isDueDateComplete => $composableBuilder(
      column: $table.isDueDateComplete,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get boardName => $composableBuilder(
      column: $table.boardName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get boardCreatedAt => $composableBuilder(
      column: $table.boardCreatedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get listName => $composableBuilder(
      column: $table.listName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get boardKey => $composableBuilder(
      column: $table.boardKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get teamId => $composableBuilder(
      column: $table.teamId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get teamName => $composableBuilder(
      column: $table.teamName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get labels => $composableBuilder(
      column: $table.labels, builder: (column) => ColumnOrderings(column));
}

class $$DriftCardTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DriftCardTableTable> {
  $$DriftCardTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<int> get boardId =>
      $composableBuilder(column: $table.boardId, builder: (column) => column);

  GeneratedColumn<int> get listId =>
      $composableBuilder(column: $table.listId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get cardNumber => $composableBuilder(
      column: $table.cardNumber, builder: (column) => column);

  GeneratedColumn<int> get pos =>
      $composableBuilder(column: $table.pos, builder: (column) => column);

  GeneratedColumn<int> get totalWorkingTime => $composableBuilder(
      column: $table.totalWorkingTime, builder: (column) => column);

  GeneratedColumn<DateTime> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<DateTime> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  GeneratedColumn<DateTime> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
      column: $table.archivedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get rework =>
      $composableBuilder(column: $table.rework, builder: (column) => column);

  GeneratedColumn<bool> get isDueDateComplete => $composableBuilder(
      column: $table.isDueDateComplete, builder: (column) => column);

  GeneratedColumn<String> get boardName =>
      $composableBuilder(column: $table.boardName, builder: (column) => column);

  GeneratedColumn<DateTime> get boardCreatedAt => $composableBuilder(
      column: $table.boardCreatedAt, builder: (column) => column);

  GeneratedColumn<String> get listName =>
      $composableBuilder(column: $table.listName, builder: (column) => column);

  GeneratedColumn<String> get boardKey =>
      $composableBuilder(column: $table.boardKey, builder: (column) => column);

  GeneratedColumn<int> get teamId =>
      $composableBuilder(column: $table.teamId, builder: (column) => column);

  GeneratedColumn<String> get teamName =>
      $composableBuilder(column: $table.teamName, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>?, String> get labels =>
      $composableBuilder(column: $table.labels, builder: (column) => column);
}

class $$DriftCardTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DriftCardTableTable,
    card_model,
    $$DriftCardTableTableFilterComposer,
    $$DriftCardTableTableOrderingComposer,
    $$DriftCardTableTableAnnotationComposer,
    $$DriftCardTableTableCreateCompanionBuilder,
    $$DriftCardTableTableUpdateCompanionBuilder,
    (
      card_model,
      BaseReferences<_$AppDatabase, $DriftCardTableTable, card_model>
    ),
    card_model,
    PrefetchHooks Function()> {
  $$DriftCardTableTableTableManager(
      _$AppDatabase db, $DriftCardTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DriftCardTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DriftCardTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DriftCardTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> slug = const Value.absent(),
            Value<int?> boardId = const Value.absent(),
            Value<int?> listId = const Value.absent(),
            Value<String?> title = const Value.absent(),
            Value<int?> cardNumber = const Value.absent(),
            Value<int?> pos = const Value.absent(),
            Value<int> totalWorkingTime = const Value.absent(),
            Value<DateTime?> dueDate = const Value.absent(),
            Value<DateTime?> startTime = const Value.absent(),
            Value<DateTime?> endTime = const Value.absent(),
            Value<DateTime?> archivedAt = const Value.absent(),
            Value<DateTime?> createdAt = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String?> rework = const Value.absent(),
            Value<bool?> isDueDateComplete = const Value.absent(),
            Value<String?> boardName = const Value.absent(),
            Value<DateTime?> boardCreatedAt = const Value.absent(),
            Value<String?> listName = const Value.absent(),
            Value<String?> boardKey = const Value.absent(),
            Value<int?> teamId = const Value.absent(),
            Value<String?> teamName = const Value.absent(),
            Value<List<String>?> labels = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DriftCardTableCompanion(
            id: id,
            slug: slug,
            boardId: boardId,
            listId: listId,
            title: title,
            cardNumber: cardNumber,
            pos: pos,
            totalWorkingTime: totalWorkingTime,
            dueDate: dueDate,
            startTime: startTime,
            endTime: endTime,
            archivedAt: archivedAt,
            createdAt: createdAt,
            status: status,
            rework: rework,
            isDueDateComplete: isDueDateComplete,
            boardName: boardName,
            boardCreatedAt: boardCreatedAt,
            listName: listName,
            boardKey: boardKey,
            teamId: teamId,
            teamName: teamName,
            labels: labels,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int id,
            Value<String?> slug = const Value.absent(),
            Value<int?> boardId = const Value.absent(),
            Value<int?> listId = const Value.absent(),
            Value<String?> title = const Value.absent(),
            Value<int?> cardNumber = const Value.absent(),
            Value<int?> pos = const Value.absent(),
            required int totalWorkingTime,
            Value<DateTime?> dueDate = const Value.absent(),
            Value<DateTime?> startTime = const Value.absent(),
            Value<DateTime?> endTime = const Value.absent(),
            Value<DateTime?> archivedAt = const Value.absent(),
            Value<DateTime?> createdAt = const Value.absent(),
            required String status,
            Value<String?> rework = const Value.absent(),
            Value<bool?> isDueDateComplete = const Value.absent(),
            Value<String?> boardName = const Value.absent(),
            Value<DateTime?> boardCreatedAt = const Value.absent(),
            Value<String?> listName = const Value.absent(),
            Value<String?> boardKey = const Value.absent(),
            Value<int?> teamId = const Value.absent(),
            Value<String?> teamName = const Value.absent(),
            Value<List<String>?> labels = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DriftCardTableCompanion.insert(
            id: id,
            slug: slug,
            boardId: boardId,
            listId: listId,
            title: title,
            cardNumber: cardNumber,
            pos: pos,
            totalWorkingTime: totalWorkingTime,
            dueDate: dueDate,
            startTime: startTime,
            endTime: endTime,
            archivedAt: archivedAt,
            createdAt: createdAt,
            status: status,
            rework: rework,
            isDueDateComplete: isDueDateComplete,
            boardName: boardName,
            boardCreatedAt: boardCreatedAt,
            listName: listName,
            boardKey: boardKey,
            teamId: teamId,
            teamName: teamName,
            labels: labels,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DriftCardTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DriftCardTableTable,
    card_model,
    $$DriftCardTableTableFilterComposer,
    $$DriftCardTableTableOrderingComposer,
    $$DriftCardTableTableAnnotationComposer,
    $$DriftCardTableTableCreateCompanionBuilder,
    $$DriftCardTableTableUpdateCompanionBuilder,
    (
      card_model,
      BaseReferences<_$AppDatabase, $DriftCardTableTable, card_model>
    ),
    card_model,
    PrefetchHooks Function()>;
typedef $$DriftApiCallsStoringTableTableCreateCompanionBuilder
    = DriftApiCallsStoringTableCompanion Function({
  Value<int> id,
  Value<String?> email,
  Value<String?> data,
  Value<String> type,
  Value<DateTime> updatedAt,
});
typedef $$DriftApiCallsStoringTableTableUpdateCompanionBuilder
    = DriftApiCallsStoringTableCompanion Function({
  Value<int> id,
  Value<String?> email,
  Value<String?> data,
  Value<String> type,
  Value<DateTime> updatedAt,
});

class $$DriftApiCallsStoringTableTableFilterComposer
    extends Composer<_$AppDatabase, $DriftApiCallsStoringTableTable> {
  $$DriftApiCallsStoringTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get data => $composableBuilder(
      column: $table.data, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$DriftApiCallsStoringTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DriftApiCallsStoringTableTable> {
  $$DriftApiCallsStoringTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get data => $composableBuilder(
      column: $table.data, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$DriftApiCallsStoringTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DriftApiCallsStoringTableTable> {
  $$DriftApiCallsStoringTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$DriftApiCallsStoringTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DriftApiCallsStoringTableTable,
    api_call_store,
    $$DriftApiCallsStoringTableTableFilterComposer,
    $$DriftApiCallsStoringTableTableOrderingComposer,
    $$DriftApiCallsStoringTableTableAnnotationComposer,
    $$DriftApiCallsStoringTableTableCreateCompanionBuilder,
    $$DriftApiCallsStoringTableTableUpdateCompanionBuilder,
    (
      api_call_store,
      BaseReferences<_$AppDatabase, $DriftApiCallsStoringTableTable,
          api_call_store>
    ),
    api_call_store,
    PrefetchHooks Function()> {
  $$DriftApiCallsStoringTableTableTableManager(
      _$AppDatabase db, $DriftApiCallsStoringTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DriftApiCallsStoringTableTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$DriftApiCallsStoringTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DriftApiCallsStoringTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> email = const Value.absent(),
            Value<String?> data = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              DriftApiCallsStoringTableCompanion(
            id: id,
            email: email,
            data: data,
            type: type,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String?> email = const Value.absent(),
            Value<String?> data = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              DriftApiCallsStoringTableCompanion.insert(
            id: id,
            email: email,
            data: data,
            type: type,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DriftApiCallsStoringTableTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $DriftApiCallsStoringTableTable,
        api_call_store,
        $$DriftApiCallsStoringTableTableFilterComposer,
        $$DriftApiCallsStoringTableTableOrderingComposer,
        $$DriftApiCallsStoringTableTableAnnotationComposer,
        $$DriftApiCallsStoringTableTableCreateCompanionBuilder,
        $$DriftApiCallsStoringTableTableUpdateCompanionBuilder,
        (
          api_call_store,
          BaseReferences<_$AppDatabase, $DriftApiCallsStoringTableTable,
              api_call_store>
        ),
        api_call_store,
        PrefetchHooks Function()>;
typedef $$DriftTeamsTableCreateCompanionBuilder = DriftTeamsCompanion Function({
  required int id,
  required String name,
  Value<int> rowid,
});
typedef $$DriftTeamsTableUpdateCompanionBuilder = DriftTeamsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<int> rowid,
});

class $$DriftTeamsTableFilterComposer
    extends Composer<_$AppDatabase, $DriftTeamsTable> {
  $$DriftTeamsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));
}

class $$DriftTeamsTableOrderingComposer
    extends Composer<_$AppDatabase, $DriftTeamsTable> {
  $$DriftTeamsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));
}

class $$DriftTeamsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DriftTeamsTable> {
  $$DriftTeamsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);
}

class $$DriftTeamsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DriftTeamsTable,
    teams,
    $$DriftTeamsTableFilterComposer,
    $$DriftTeamsTableOrderingComposer,
    $$DriftTeamsTableAnnotationComposer,
    $$DriftTeamsTableCreateCompanionBuilder,
    $$DriftTeamsTableUpdateCompanionBuilder,
    (teams, BaseReferences<_$AppDatabase, $DriftTeamsTable, teams>),
    teams,
    PrefetchHooks Function()> {
  $$DriftTeamsTableTableManager(_$AppDatabase db, $DriftTeamsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DriftTeamsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DriftTeamsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DriftTeamsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DriftTeamsCompanion(
            id: id,
            name: name,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int id,
            required String name,
            Value<int> rowid = const Value.absent(),
          }) =>
              DriftTeamsCompanion.insert(
            id: id,
            name: name,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DriftTeamsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DriftTeamsTable,
    teams,
    $$DriftTeamsTableFilterComposer,
    $$DriftTeamsTableOrderingComposer,
    $$DriftTeamsTableAnnotationComposer,
    $$DriftTeamsTableCreateCompanionBuilder,
    $$DriftTeamsTableUpdateCompanionBuilder,
    (teams, BaseReferences<_$AppDatabase, $DriftTeamsTable, teams>),
    teams,
    PrefetchHooks Function()>;
typedef $$DriftUserEventsTableCreateCompanionBuilder = DriftUserEventsCompanion
    Function({
  required int cardId,
  Value<String?> path,
  Value<DateTime> createdAt,
  Value<int> rowid,
});
typedef $$DriftUserEventsTableUpdateCompanionBuilder = DriftUserEventsCompanion
    Function({
  Value<int> cardId,
  Value<String?> path,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

class $$DriftUserEventsTableFilterComposer
    extends Composer<_$AppDatabase, $DriftUserEventsTable> {
  $$DriftUserEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get cardId => $composableBuilder(
      column: $table.cardId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get path => $composableBuilder(
      column: $table.path, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$DriftUserEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $DriftUserEventsTable> {
  $$DriftUserEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get cardId => $composableBuilder(
      column: $table.cardId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get path => $composableBuilder(
      column: $table.path, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$DriftUserEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DriftUserEventsTable> {
  $$DriftUserEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get cardId =>
      $composableBuilder(column: $table.cardId, builder: (column) => column);

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$DriftUserEventsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DriftUserEventsTable,
    userevents,
    $$DriftUserEventsTableFilterComposer,
    $$DriftUserEventsTableOrderingComposer,
    $$DriftUserEventsTableAnnotationComposer,
    $$DriftUserEventsTableCreateCompanionBuilder,
    $$DriftUserEventsTableUpdateCompanionBuilder,
    (
      userevents,
      BaseReferences<_$AppDatabase, $DriftUserEventsTable, userevents>
    ),
    userevents,
    PrefetchHooks Function()> {
  $$DriftUserEventsTableTableManager(
      _$AppDatabase db, $DriftUserEventsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DriftUserEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DriftUserEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DriftUserEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> cardId = const Value.absent(),
            Value<String?> path = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DriftUserEventsCompanion(
            cardId: cardId,
            path: path,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required int cardId,
            Value<String?> path = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              DriftUserEventsCompanion.insert(
            cardId: cardId,
            path: path,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DriftUserEventsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DriftUserEventsTable,
    userevents,
    $$DriftUserEventsTableFilterComposer,
    $$DriftUserEventsTableOrderingComposer,
    $$DriftUserEventsTableAnnotationComposer,
    $$DriftUserEventsTableCreateCompanionBuilder,
    $$DriftUserEventsTableUpdateCompanionBuilder,
    (
      userevents,
      BaseReferences<_$AppDatabase, $DriftUserEventsTable, userevents>
    ),
    userevents,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DriftCardTableTableTableManager get driftCardTable =>
      $$DriftCardTableTableTableManager(_db, _db.driftCardTable);
  $$DriftApiCallsStoringTableTableTableManager get driftApiCallsStoringTable =>
      $$DriftApiCallsStoringTableTableTableManager(
          _db, _db.driftApiCallsStoringTable);
  $$DriftTeamsTableTableManager get driftTeams =>
      $$DriftTeamsTableTableManager(_db, _db.driftTeams);
  $$DriftUserEventsTableTableManager get driftUserEvents =>
      $$DriftUserEventsTableTableManager(_db, _db.driftUserEvents);
}

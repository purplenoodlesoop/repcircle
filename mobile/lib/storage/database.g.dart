// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class PendingEntries extends Table with TableInfo<PendingEntries, PendingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  PendingEntries(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _logKeyMeta = const VerificationMeta('logKey');
  late final GeneratedColumn<String> logKey = GeneratedColumn<String>(
    'log_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _activityMeta = const VerificationMeta(
    'activity',
  );
  late final GeneratedColumn<int> activity = GeneratedColumn<int>(
    'activity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
    'day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    logKey,
    groupId,
    activity,
    amount,
    day,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<PendingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('log_key')) {
      context.handle(
        _logKeyMeta,
        logKey.isAcceptableOrUnknown(data['log_key']!, _logKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_logKeyMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('activity')) {
      context.handle(
        _activityMeta,
        activity.isAcceptableOrUnknown(data['activity']!, _activityMeta),
      );
    } else if (isInserting) {
      context.missing(_activityMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {groupId, logKey};
  @override
  PendingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingRow(
      logKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}log_key'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_id'],
      )!,
      activity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}activity'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount'],
      )!,
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day'],
      )!,
    );
  }

  @override
  PendingEntries createAlias(String alias) {
    return PendingEntries(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY(group_id, log_key)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class PendingRow extends DataClass implements Insertable<PendingRow> {
  final String logKey;
  final String groupId;
  final int activity;
  final int amount;
  final String day;
  const PendingRow({
    required this.logKey,
    required this.groupId,
    required this.activity,
    required this.amount,
    required this.day,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['log_key'] = Variable<String>(logKey);
    map['group_id'] = Variable<String>(groupId);
    map['activity'] = Variable<int>(activity);
    map['amount'] = Variable<int>(amount);
    map['day'] = Variable<String>(day);
    return map;
  }

  PendingEntriesCompanion toCompanion(bool nullToAbsent) {
    return PendingEntriesCompanion(
      logKey: Value(logKey),
      groupId: Value(groupId),
      activity: Value(activity),
      amount: Value(amount),
      day: Value(day),
    );
  }

  factory PendingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingRow(
      logKey: serializer.fromJson<String>(json['log_key']),
      groupId: serializer.fromJson<String>(json['group_id']),
      activity: serializer.fromJson<int>(json['activity']),
      amount: serializer.fromJson<int>(json['amount']),
      day: serializer.fromJson<String>(json['day']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'log_key': serializer.toJson<String>(logKey),
      'group_id': serializer.toJson<String>(groupId),
      'activity': serializer.toJson<int>(activity),
      'amount': serializer.toJson<int>(amount),
      'day': serializer.toJson<String>(day),
    };
  }

  PendingRow copyWith({
    String? logKey,
    String? groupId,
    int? activity,
    int? amount,
    String? day,
  }) => PendingRow(
    logKey: logKey ?? this.logKey,
    groupId: groupId ?? this.groupId,
    activity: activity ?? this.activity,
    amount: amount ?? this.amount,
    day: day ?? this.day,
  );
  PendingRow copyWithCompanion(PendingEntriesCompanion data) {
    return PendingRow(
      logKey: data.logKey.present ? data.logKey.value : this.logKey,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      activity: data.activity.present ? data.activity.value : this.activity,
      amount: data.amount.present ? data.amount.value : this.amount,
      day: data.day.present ? data.day.value : this.day,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingRow(')
          ..write('logKey: $logKey, ')
          ..write('groupId: $groupId, ')
          ..write('activity: $activity, ')
          ..write('amount: $amount, ')
          ..write('day: $day')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(logKey, groupId, activity, amount, day);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingRow &&
          other.logKey == this.logKey &&
          other.groupId == this.groupId &&
          other.activity == this.activity &&
          other.amount == this.amount &&
          other.day == this.day);
}

class PendingEntriesCompanion extends UpdateCompanion<PendingRow> {
  final Value<String> logKey;
  final Value<String> groupId;
  final Value<int> activity;
  final Value<int> amount;
  final Value<String> day;
  final Value<int> rowid;
  const PendingEntriesCompanion({
    this.logKey = const Value.absent(),
    this.groupId = const Value.absent(),
    this.activity = const Value.absent(),
    this.amount = const Value.absent(),
    this.day = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PendingEntriesCompanion.insert({
    required String logKey,
    required String groupId,
    required int activity,
    required int amount,
    required String day,
    this.rowid = const Value.absent(),
  }) : logKey = Value(logKey),
       groupId = Value(groupId),
       activity = Value(activity),
       amount = Value(amount),
       day = Value(day);
  static Insertable<PendingRow> custom({
    Expression<String>? logKey,
    Expression<String>? groupId,
    Expression<int>? activity,
    Expression<int>? amount,
    Expression<String>? day,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (logKey != null) 'log_key': logKey,
      if (groupId != null) 'group_id': groupId,
      if (activity != null) 'activity': activity,
      if (amount != null) 'amount': amount,
      if (day != null) 'day': day,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PendingEntriesCompanion copyWith({
    Value<String>? logKey,
    Value<String>? groupId,
    Value<int>? activity,
    Value<int>? amount,
    Value<String>? day,
    Value<int>? rowid,
  }) {
    return PendingEntriesCompanion(
      logKey: logKey ?? this.logKey,
      groupId: groupId ?? this.groupId,
      activity: activity ?? this.activity,
      amount: amount ?? this.amount,
      day: day ?? this.day,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (logKey.present) {
      map['log_key'] = Variable<String>(logKey.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (activity.present) {
      map['activity'] = Variable<int>(activity.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (day.present) {
      map['day'] = Variable<String>(day.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PendingEntriesCompanion(')
          ..write('logKey: $logKey, ')
          ..write('groupId: $groupId, ')
          ..write('activity: $activity, ')
          ..write('amount: $amount, ')
          ..write('day: $day, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Memberships extends Table with TableInfo<Memberships, CircleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Memberships(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _memberIdMeta = const VerificationMeta(
    'memberId',
  );
  late final GeneratedColumn<String> memberId = GeneratedColumn<String>(
    'member_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _tokenMeta = const VerificationMeta('token');
  late final GeneratedColumn<String> token = GeneratedColumn<String>(
    'token',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _inviteMeta = const VerificationMeta('invite');
  late final GeneratedColumn<String> invite = GeneratedColumn<String>(
    'invite',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _nicknameMeta = const VerificationMeta(
    'nickname',
  );
  late final GeneratedColumn<String> nickname = GeneratedColumn<String>(
    'nickname',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _creatorMeta = const VerificationMeta(
    'creator',
  );
  late final GeneratedColumn<bool> creator = GeneratedColumn<bool>(
    'creator',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    groupId,
    memberId,
    token,
    invite,
    name,
    nickname,
    creator,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'memberships';
  @override
  VerificationContext validateIntegrity(
    Insertable<CircleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('member_id')) {
      context.handle(
        _memberIdMeta,
        memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta),
      );
    } else if (isInserting) {
      context.missing(_memberIdMeta);
    }
    if (data.containsKey('token')) {
      context.handle(
        _tokenMeta,
        token.isAcceptableOrUnknown(data['token']!, _tokenMeta),
      );
    } else if (isInserting) {
      context.missing(_tokenMeta);
    }
    if (data.containsKey('invite')) {
      context.handle(
        _inviteMeta,
        invite.isAcceptableOrUnknown(data['invite']!, _inviteMeta),
      );
    } else if (isInserting) {
      context.missing(_inviteMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('nickname')) {
      context.handle(
        _nicknameMeta,
        nickname.isAcceptableOrUnknown(data['nickname']!, _nicknameMeta),
      );
    } else if (isInserting) {
      context.missing(_nicknameMeta);
    }
    if (data.containsKey('creator')) {
      context.handle(
        _creatorMeta,
        creator.isAcceptableOrUnknown(data['creator']!, _creatorMeta),
      );
    } else if (isInserting) {
      context.missing(_creatorMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {groupId};
  @override
  CircleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CircleRow(
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_id'],
      )!,
      memberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}member_id'],
      )!,
      token: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}token'],
      )!,
      invite: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invite'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      nickname: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nickname'],
      )!,
      creator: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}creator'],
      )!,
    );
  }

  @override
  Memberships createAlias(String alias) {
    return Memberships(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class CircleRow extends DataClass implements Insertable<CircleRow> {
  final String groupId;
  final String memberId;
  final String token;
  final String invite;
  final String name;
  final String nickname;
  final bool creator;
  const CircleRow({
    required this.groupId,
    required this.memberId,
    required this.token,
    required this.invite,
    required this.name,
    required this.nickname,
    required this.creator,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['group_id'] = Variable<String>(groupId);
    map['member_id'] = Variable<String>(memberId);
    map['token'] = Variable<String>(token);
    map['invite'] = Variable<String>(invite);
    map['name'] = Variable<String>(name);
    map['nickname'] = Variable<String>(nickname);
    map['creator'] = Variable<bool>(creator);
    return map;
  }

  MembershipsCompanion toCompanion(bool nullToAbsent) {
    return MembershipsCompanion(
      groupId: Value(groupId),
      memberId: Value(memberId),
      token: Value(token),
      invite: Value(invite),
      name: Value(name),
      nickname: Value(nickname),
      creator: Value(creator),
    );
  }

  factory CircleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CircleRow(
      groupId: serializer.fromJson<String>(json['group_id']),
      memberId: serializer.fromJson<String>(json['member_id']),
      token: serializer.fromJson<String>(json['token']),
      invite: serializer.fromJson<String>(json['invite']),
      name: serializer.fromJson<String>(json['name']),
      nickname: serializer.fromJson<String>(json['nickname']),
      creator: serializer.fromJson<bool>(json['creator']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'group_id': serializer.toJson<String>(groupId),
      'member_id': serializer.toJson<String>(memberId),
      'token': serializer.toJson<String>(token),
      'invite': serializer.toJson<String>(invite),
      'name': serializer.toJson<String>(name),
      'nickname': serializer.toJson<String>(nickname),
      'creator': serializer.toJson<bool>(creator),
    };
  }

  CircleRow copyWith({
    String? groupId,
    String? memberId,
    String? token,
    String? invite,
    String? name,
    String? nickname,
    bool? creator,
  }) => CircleRow(
    groupId: groupId ?? this.groupId,
    memberId: memberId ?? this.memberId,
    token: token ?? this.token,
    invite: invite ?? this.invite,
    name: name ?? this.name,
    nickname: nickname ?? this.nickname,
    creator: creator ?? this.creator,
  );
  CircleRow copyWithCompanion(MembershipsCompanion data) {
    return CircleRow(
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      token: data.token.present ? data.token.value : this.token,
      invite: data.invite.present ? data.invite.value : this.invite,
      name: data.name.present ? data.name.value : this.name,
      nickname: data.nickname.present ? data.nickname.value : this.nickname,
      creator: data.creator.present ? data.creator.value : this.creator,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CircleRow(')
          ..write('groupId: $groupId, ')
          ..write('memberId: $memberId, ')
          ..write('token: $token, ')
          ..write('invite: $invite, ')
          ..write('name: $name, ')
          ..write('nickname: $nickname, ')
          ..write('creator: $creator')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(groupId, memberId, token, invite, name, nickname, creator);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CircleRow &&
          other.groupId == this.groupId &&
          other.memberId == this.memberId &&
          other.token == this.token &&
          other.invite == this.invite &&
          other.name == this.name &&
          other.nickname == this.nickname &&
          other.creator == this.creator);
}

class MembershipsCompanion extends UpdateCompanion<CircleRow> {
  final Value<String> groupId;
  final Value<String> memberId;
  final Value<String> token;
  final Value<String> invite;
  final Value<String> name;
  final Value<String> nickname;
  final Value<bool> creator;
  final Value<int> rowid;
  const MembershipsCompanion({
    this.groupId = const Value.absent(),
    this.memberId = const Value.absent(),
    this.token = const Value.absent(),
    this.invite = const Value.absent(),
    this.name = const Value.absent(),
    this.nickname = const Value.absent(),
    this.creator = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MembershipsCompanion.insert({
    required String groupId,
    required String memberId,
    required String token,
    required String invite,
    required String name,
    required String nickname,
    required bool creator,
    this.rowid = const Value.absent(),
  }) : groupId = Value(groupId),
       memberId = Value(memberId),
       token = Value(token),
       invite = Value(invite),
       name = Value(name),
       nickname = Value(nickname),
       creator = Value(creator);
  static Insertable<CircleRow> custom({
    Expression<String>? groupId,
    Expression<String>? memberId,
    Expression<String>? token,
    Expression<String>? invite,
    Expression<String>? name,
    Expression<String>? nickname,
    Expression<bool>? creator,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (groupId != null) 'group_id': groupId,
      if (memberId != null) 'member_id': memberId,
      if (token != null) 'token': token,
      if (invite != null) 'invite': invite,
      if (name != null) 'name': name,
      if (nickname != null) 'nickname': nickname,
      if (creator != null) 'creator': creator,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MembershipsCompanion copyWith({
    Value<String>? groupId,
    Value<String>? memberId,
    Value<String>? token,
    Value<String>? invite,
    Value<String>? name,
    Value<String>? nickname,
    Value<bool>? creator,
    Value<int>? rowid,
  }) {
    return MembershipsCompanion(
      groupId: groupId ?? this.groupId,
      memberId: memberId ?? this.memberId,
      token: token ?? this.token,
      invite: invite ?? this.invite,
      name: name ?? this.name,
      nickname: nickname ?? this.nickname,
      creator: creator ?? this.creator,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<String>(memberId.value);
    }
    if (token.present) {
      map['token'] = Variable<String>(token.value);
    }
    if (invite.present) {
      map['invite'] = Variable<String>(invite.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (nickname.present) {
      map['nickname'] = Variable<String>(nickname.value);
    }
    if (creator.present) {
      map['creator'] = Variable<bool>(creator.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MembershipsCompanion(')
          ..write('groupId: $groupId, ')
          ..write('memberId: $memberId, ')
          ..write('token: $token, ')
          ..write('invite: $invite, ')
          ..write('name: $name, ')
          ..write('nickname: $nickname, ')
          ..write('creator: $creator, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Enrolments extends Table with TableInfo<Enrolments, EnrolmentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Enrolments(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tokenMeta = const VerificationMeta('token');
  late final GeneratedColumn<String> token = GeneratedColumn<String>(
    'token',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _inviteMeta = const VerificationMeta('invite');
  late final GeneratedColumn<String> invite = GeneratedColumn<String>(
    'invite',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _nicknameMeta = const VerificationMeta(
    'nickname',
  );
  late final GeneratedColumn<String> nickname = GeneratedColumn<String>(
    'nickname',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _timezoneMeta = const VerificationMeta(
    'timezone',
  );
  late final GeneratedColumn<String> timezone = GeneratedColumn<String>(
    'timezone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    token,
    invite,
    name,
    nickname,
    timezone,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'enrolments';
  @override
  VerificationContext validateIntegrity(
    Insertable<EnrolmentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('token')) {
      context.handle(
        _tokenMeta,
        token.isAcceptableOrUnknown(data['token']!, _tokenMeta),
      );
    } else if (isInserting) {
      context.missing(_tokenMeta);
    }
    if (data.containsKey('invite')) {
      context.handle(
        _inviteMeta,
        invite.isAcceptableOrUnknown(data['invite']!, _inviteMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('nickname')) {
      context.handle(
        _nicknameMeta,
        nickname.isAcceptableOrUnknown(data['nickname']!, _nicknameMeta),
      );
    } else if (isInserting) {
      context.missing(_nicknameMeta);
    }
    if (data.containsKey('timezone')) {
      context.handle(
        _timezoneMeta,
        timezone.isAcceptableOrUnknown(data['timezone']!, _timezoneMeta),
      );
    } else if (isInserting) {
      context.missing(_timezoneMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {token};
  @override
  EnrolmentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EnrolmentRow(
      token: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}token'],
      )!,
      invite: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invite'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      nickname: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nickname'],
      )!,
      timezone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timezone'],
      )!,
    );
  }

  @override
  Enrolments createAlias(String alias) {
    return Enrolments(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class EnrolmentRow extends DataClass implements Insertable<EnrolmentRow> {
  final String token;
  final String? invite;
  final String name;
  final String nickname;
  final String timezone;
  const EnrolmentRow({
    required this.token,
    this.invite,
    required this.name,
    required this.nickname,
    required this.timezone,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['token'] = Variable<String>(token);
    if (!nullToAbsent || invite != null) {
      map['invite'] = Variable<String>(invite);
    }
    map['name'] = Variable<String>(name);
    map['nickname'] = Variable<String>(nickname);
    map['timezone'] = Variable<String>(timezone);
    return map;
  }

  EnrolmentsCompanion toCompanion(bool nullToAbsent) {
    return EnrolmentsCompanion(
      token: Value(token),
      invite: invite == null && nullToAbsent
          ? const Value.absent()
          : Value(invite),
      name: Value(name),
      nickname: Value(nickname),
      timezone: Value(timezone),
    );
  }

  factory EnrolmentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EnrolmentRow(
      token: serializer.fromJson<String>(json['token']),
      invite: serializer.fromJson<String?>(json['invite']),
      name: serializer.fromJson<String>(json['name']),
      nickname: serializer.fromJson<String>(json['nickname']),
      timezone: serializer.fromJson<String>(json['timezone']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'token': serializer.toJson<String>(token),
      'invite': serializer.toJson<String?>(invite),
      'name': serializer.toJson<String>(name),
      'nickname': serializer.toJson<String>(nickname),
      'timezone': serializer.toJson<String>(timezone),
    };
  }

  EnrolmentRow copyWith({
    String? token,
    Value<String?> invite = const Value.absent(),
    String? name,
    String? nickname,
    String? timezone,
  }) => EnrolmentRow(
    token: token ?? this.token,
    invite: invite.present ? invite.value : this.invite,
    name: name ?? this.name,
    nickname: nickname ?? this.nickname,
    timezone: timezone ?? this.timezone,
  );
  EnrolmentRow copyWithCompanion(EnrolmentsCompanion data) {
    return EnrolmentRow(
      token: data.token.present ? data.token.value : this.token,
      invite: data.invite.present ? data.invite.value : this.invite,
      name: data.name.present ? data.name.value : this.name,
      nickname: data.nickname.present ? data.nickname.value : this.nickname,
      timezone: data.timezone.present ? data.timezone.value : this.timezone,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EnrolmentRow(')
          ..write('token: $token, ')
          ..write('invite: $invite, ')
          ..write('name: $name, ')
          ..write('nickname: $nickname, ')
          ..write('timezone: $timezone')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(token, invite, name, nickname, timezone);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EnrolmentRow &&
          other.token == this.token &&
          other.invite == this.invite &&
          other.name == this.name &&
          other.nickname == this.nickname &&
          other.timezone == this.timezone);
}

class EnrolmentsCompanion extends UpdateCompanion<EnrolmentRow> {
  final Value<String> token;
  final Value<String?> invite;
  final Value<String> name;
  final Value<String> nickname;
  final Value<String> timezone;
  final Value<int> rowid;
  const EnrolmentsCompanion({
    this.token = const Value.absent(),
    this.invite = const Value.absent(),
    this.name = const Value.absent(),
    this.nickname = const Value.absent(),
    this.timezone = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EnrolmentsCompanion.insert({
    required String token,
    this.invite = const Value.absent(),
    required String name,
    required String nickname,
    required String timezone,
    this.rowid = const Value.absent(),
  }) : token = Value(token),
       name = Value(name),
       nickname = Value(nickname),
       timezone = Value(timezone);
  static Insertable<EnrolmentRow> custom({
    Expression<String>? token,
    Expression<String>? invite,
    Expression<String>? name,
    Expression<String>? nickname,
    Expression<String>? timezone,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (token != null) 'token': token,
      if (invite != null) 'invite': invite,
      if (name != null) 'name': name,
      if (nickname != null) 'nickname': nickname,
      if (timezone != null) 'timezone': timezone,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EnrolmentsCompanion copyWith({
    Value<String>? token,
    Value<String?>? invite,
    Value<String>? name,
    Value<String>? nickname,
    Value<String>? timezone,
    Value<int>? rowid,
  }) {
    return EnrolmentsCompanion(
      token: token ?? this.token,
      invite: invite ?? this.invite,
      name: name ?? this.name,
      nickname: nickname ?? this.nickname,
      timezone: timezone ?? this.timezone,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (token.present) {
      map['token'] = Variable<String>(token.value);
    }
    if (invite.present) {
      map['invite'] = Variable<String>(invite.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (nickname.present) {
      map['nickname'] = Variable<String>(nickname.value);
    }
    if (timezone.present) {
      map['timezone'] = Variable<String>(timezone.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EnrolmentsCompanion(')
          ..write('token: $token, ')
          ..write('invite: $invite, ')
          ..write('name: $name, ')
          ..write('nickname: $nickname, ')
          ..write('timezone: $timezone, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class LogSequence extends Table with TableInfo<LogSequence, LogSequenceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LogSequence(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY CHECK (id = 0)',
  );
  static const VerificationMeta _nextMeta = const VerificationMeta('next');
  late final GeneratedColumn<int> next = GeneratedColumn<int>(
    'next',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [id, next];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'log_sequence';
  @override
  VerificationContext validateIntegrity(
    Insertable<LogSequenceRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('next')) {
      context.handle(
        _nextMeta,
        next.isAcceptableOrUnknown(data['next']!, _nextMeta),
      );
    } else if (isInserting) {
      context.missing(_nextMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LogSequenceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LogSequenceRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      next: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next'],
      )!,
    );
  }

  @override
  LogSequence createAlias(String alias) {
    return LogSequence(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class LogSequenceRow extends DataClass implements Insertable<LogSequenceRow> {
  final int id;
  final int next;
  const LogSequenceRow({required this.id, required this.next});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['next'] = Variable<int>(next);
    return map;
  }

  LogSequenceCompanion toCompanion(bool nullToAbsent) {
    return LogSequenceCompanion(id: Value(id), next: Value(next));
  }

  factory LogSequenceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LogSequenceRow(
      id: serializer.fromJson<int>(json['id']),
      next: serializer.fromJson<int>(json['next']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'next': serializer.toJson<int>(next),
    };
  }

  LogSequenceRow copyWith({int? id, int? next}) =>
      LogSequenceRow(id: id ?? this.id, next: next ?? this.next);
  LogSequenceRow copyWithCompanion(LogSequenceCompanion data) {
    return LogSequenceRow(
      id: data.id.present ? data.id.value : this.id,
      next: data.next.present ? data.next.value : this.next,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LogSequenceRow(')
          ..write('id: $id, ')
          ..write('next: $next')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, next);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LogSequenceRow &&
          other.id == this.id &&
          other.next == this.next);
}

class LogSequenceCompanion extends UpdateCompanion<LogSequenceRow> {
  final Value<int> id;
  final Value<int> next;
  const LogSequenceCompanion({
    this.id = const Value.absent(),
    this.next = const Value.absent(),
  });
  LogSequenceCompanion.insert({
    this.id = const Value.absent(),
    required int next,
  }) : next = Value(next);
  static Insertable<LogSequenceRow> custom({
    Expression<int>? id,
    Expression<int>? next,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (next != null) 'next': next,
    });
  }

  LogSequenceCompanion copyWith({Value<int>? id, Value<int>? next}) {
    return LogSequenceCompanion(id: id ?? this.id, next: next ?? this.next);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (next.present) {
      map['next'] = Variable<int>(next.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LogSequenceCompanion(')
          ..write('id: $id, ')
          ..write('next: $next')
          ..write(')'))
        .toString();
  }
}

abstract class _$LocalDatabase extends GeneratedDatabase {
  _$LocalDatabase(QueryExecutor e) : super(e);
  $LocalDatabaseManager get managers => $LocalDatabaseManager(this);
  late final PendingEntries pendingEntries = PendingEntries(this);
  late final Memberships memberships = Memberships(this);
  late final Enrolments enrolments = Enrolments(this);
  late final LogSequence logSequence = LogSequence(this);
  Selectable<PendingRow> allPending() {
    return customSelect(
      'SELECT * FROM pending_entries ORDER BY "rowid"',
      variables: [],
      readsFrom: {this.pendingEntries},
    ).asyncMap(this.pendingEntries.mapFromRow);
  }

  Future<int> putPending({
    required String logKey,
    required String groupId,
    required int activity,
    required int amount,
    required String day,
  }) {
    return customInsert(
      'INSERT INTO pending_entries (log_key, group_id, activity, amount, day) VALUES (?1, ?2, ?3, ?4, ?5)',
      variables: [
        Variable<String>(logKey),
        Variable<String>(groupId),
        Variable<int>(activity),
        Variable<int>(amount),
        Variable<String>(day),
      ],
      updates: {this.pendingEntries},
    );
  }

  Future<int> dropPending({required String groupId, required String logKey}) {
    return customUpdate(
      'DELETE FROM pending_entries WHERE group_id = ?1 AND log_key = ?2',
      variables: [Variable<String>(groupId), Variable<String>(logKey)],
      updates: {this.pendingEntries},
      updateKind: UpdateKind.delete,
    );
  }

  Selectable<CircleRow> allCircles() {
    return customSelect(
      'SELECT * FROM memberships ORDER BY "rowid"',
      variables: [],
      readsFrom: {this.memberships},
    ).asyncMap(this.memberships.mapFromRow);
  }

  Future<int> putCircle({
    required String groupId,
    required String memberId,
    required String token,
    required String invite,
    required String name,
    required String nickname,
    required bool creator,
  }) {
    return customInsert(
      'INSERT INTO memberships (group_id, member_id, token, invite, name, nickname, creator) VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7) ON CONFLICT (group_id) DO NOTHING',
      variables: [
        Variable<String>(groupId),
        Variable<String>(memberId),
        Variable<String>(token),
        Variable<String>(invite),
        Variable<String>(name),
        Variable<String>(nickname),
        Variable<bool>(creator),
      ],
      updates: {this.memberships},
    );
  }

  Selectable<CircleRow> circleOf({required String groupId}) {
    return customSelect(
      'SELECT * FROM memberships WHERE group_id = ?1',
      variables: [Variable<String>(groupId)],
      readsFrom: {this.memberships},
    ).asyncMap(this.memberships.mapFromRow);
  }

  Future<int> setInvite({required String invite, required String groupId}) {
    return customUpdate(
      'UPDATE memberships SET invite = ?1 WHERE group_id = ?2',
      variables: [Variable<String>(invite), Variable<String>(groupId)],
      updates: {this.memberships},
      updateKind: UpdateKind.update,
    );
  }

  Future<int> setName({required String name, required String groupId}) {
    return customUpdate(
      'UPDATE memberships SET name = ?1 WHERE group_id = ?2',
      variables: [Variable<String>(name), Variable<String>(groupId)],
      updates: {this.memberships},
      updateKind: UpdateKind.update,
    );
  }

  Selectable<EnrolmentRow> pendingEnrolments() {
    return customSelect(
      'SELECT * FROM enrolments ORDER BY "rowid"',
      variables: [],
      readsFrom: {this.enrolments},
    ).asyncMap(this.enrolments.mapFromRow);
  }

  Future<int> putEnrolment({
    required String token,
    required String? invite,
    required String name,
    required String nickname,
    required String timezone,
  }) {
    return customInsert(
      'INSERT OR REPLACE INTO enrolments (token, invite, name, nickname, timezone) VALUES (?1, ?2, ?3, ?4, ?5)',
      variables: [
        Variable<String>(token),
        Variable<String>(invite),
        Variable<String>(name),
        Variable<String>(nickname),
        Variable<String>(timezone),
      ],
      updates: {this.enrolments},
    );
  }

  Future<int> dropEnrolment({required String token}) {
    return customUpdate(
      'DELETE FROM enrolments WHERE token = ?1',
      variables: [Variable<String>(token)],
      updates: {this.enrolments},
      updateKind: UpdateKind.delete,
    );
  }

  Future<List<int>> nextLogSequence() {
    return customWriteReturning(
      'INSERT INTO log_sequence (id, next) VALUES (0, 1) ON CONFLICT (id) DO UPDATE SET next = next + 1 RETURNING next',
      variables: [],
      updates: {this.logSequence},
    ).then(
      (rows) => rows.map((QueryRow row) => row.read<int>('next')).toList(),
    );
  }

  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    pendingEntries,
    memberships,
    enrolments,
    logSequence,
  ];
}

typedef $PendingEntriesCreateCompanionBuilder =
    PendingEntriesCompanion Function({
      required String logKey,
      required String groupId,
      required int activity,
      required int amount,
      required String day,
      Value<int> rowid,
    });
typedef $PendingEntriesUpdateCompanionBuilder =
    PendingEntriesCompanion Function({
      Value<String> logKey,
      Value<String> groupId,
      Value<int> activity,
      Value<int> amount,
      Value<String> day,
      Value<int> rowid,
    });

class $PendingEntriesFilterComposer
    extends Composer<_$LocalDatabase, PendingEntries> {
  $PendingEntriesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get logKey => $composableBuilder(
    column: $table.logKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get activity => $composableBuilder(
    column: $table.activity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );
}

class $PendingEntriesOrderingComposer
    extends Composer<_$LocalDatabase, PendingEntries> {
  $PendingEntriesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get logKey => $composableBuilder(
    column: $table.logKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get activity => $composableBuilder(
    column: $table.activity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );
}

class $PendingEntriesAnnotationComposer
    extends Composer<_$LocalDatabase, PendingEntries> {
  $PendingEntriesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get logKey =>
      $composableBuilder(column: $table.logKey, builder: (column) => column);

  GeneratedColumn<String> get groupId =>
      $composableBuilder(column: $table.groupId, builder: (column) => column);

  GeneratedColumn<int> get activity =>
      $composableBuilder(column: $table.activity, builder: (column) => column);

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);
}

class $PendingEntriesTableManager
    extends
        RootTableManager<
          _$LocalDatabase,
          PendingEntries,
          PendingRow,
          $PendingEntriesFilterComposer,
          $PendingEntriesOrderingComposer,
          $PendingEntriesAnnotationComposer,
          $PendingEntriesCreateCompanionBuilder,
          $PendingEntriesUpdateCompanionBuilder,
          (
            PendingRow,
            BaseReferences<_$LocalDatabase, PendingEntries, PendingRow>,
          ),
          PendingRow,
          PrefetchHooks Function()
        > {
  $PendingEntriesTableManager(_$LocalDatabase db, PendingEntries table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $PendingEntriesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $PendingEntriesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $PendingEntriesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> logKey = const Value.absent(),
                Value<String> groupId = const Value.absent(),
                Value<int> activity = const Value.absent(),
                Value<int> amount = const Value.absent(),
                Value<String> day = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PendingEntriesCompanion(
                logKey: logKey,
                groupId: groupId,
                activity: activity,
                amount: amount,
                day: day,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String logKey,
                required String groupId,
                required int activity,
                required int amount,
                required String day,
                Value<int> rowid = const Value.absent(),
              }) => PendingEntriesCompanion.insert(
                logKey: logKey,
                groupId: groupId,
                activity: activity,
                amount: amount,
                day: day,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<PendingEntries, PendingRow>(table),
                  BaseReferences<_$LocalDatabase, PendingEntries, PendingRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $PendingEntriesProcessedTableManager =
    ProcessedTableManager<
      _$LocalDatabase,
      PendingEntries,
      PendingRow,
      $PendingEntriesFilterComposer,
      $PendingEntriesOrderingComposer,
      $PendingEntriesAnnotationComposer,
      $PendingEntriesCreateCompanionBuilder,
      $PendingEntriesUpdateCompanionBuilder,
      (PendingRow, BaseReferences<_$LocalDatabase, PendingEntries, PendingRow>),
      PendingRow,
      PrefetchHooks Function()
    >;
typedef $MembershipsCreateCompanionBuilder = MembershipsCompanion Function({
  required String groupId,
  required String memberId,
  required String token,
  required String invite,
  required String name,
  required String nickname,
  required bool creator,
  Value<int> rowid,
});
typedef $MembershipsUpdateCompanionBuilder = MembershipsCompanion Function({
  Value<String> groupId,
  Value<String> memberId,
  Value<String> token,
  Value<String> invite,
  Value<String> name,
  Value<String> nickname,
  Value<bool> creator,
  Value<int> rowid,
});

class $MembershipsFilterComposer
    extends Composer<_$LocalDatabase, Memberships> {
  $MembershipsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get memberId => $composableBuilder(
    column: $table.memberId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get token => $composableBuilder(
    column: $table.token,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get invite => $composableBuilder(
    column: $table.invite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nickname => $composableBuilder(
    column: $table.nickname,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get creator => $composableBuilder(
    column: $table.creator,
    builder: (column) => ColumnFilters(column),
  );
}

class $MembershipsOrderingComposer
    extends Composer<_$LocalDatabase, Memberships> {
  $MembershipsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get memberId => $composableBuilder(
    column: $table.memberId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get token => $composableBuilder(
    column: $table.token,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get invite => $composableBuilder(
    column: $table.invite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nickname => $composableBuilder(
    column: $table.nickname,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get creator => $composableBuilder(
    column: $table.creator,
    builder: (column) => ColumnOrderings(column),
  );
}

class $MembershipsAnnotationComposer
    extends Composer<_$LocalDatabase, Memberships> {
  $MembershipsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get groupId =>
      $composableBuilder(column: $table.groupId, builder: (column) => column);

  GeneratedColumn<String> get memberId =>
      $composableBuilder(column: $table.memberId, builder: (column) => column);

  GeneratedColumn<String> get token =>
      $composableBuilder(column: $table.token, builder: (column) => column);

  GeneratedColumn<String> get invite =>
      $composableBuilder(column: $table.invite, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get nickname =>
      $composableBuilder(column: $table.nickname, builder: (column) => column);

  GeneratedColumn<bool> get creator =>
      $composableBuilder(column: $table.creator, builder: (column) => column);
}

class $MembershipsTableManager
    extends
        RootTableManager<
          _$LocalDatabase,
          Memberships,
          CircleRow,
          $MembershipsFilterComposer,
          $MembershipsOrderingComposer,
          $MembershipsAnnotationComposer,
          $MembershipsCreateCompanionBuilder,
          $MembershipsUpdateCompanionBuilder,
          (CircleRow, BaseReferences<_$LocalDatabase, Memberships, CircleRow>),
          CircleRow,
          PrefetchHooks Function()
        > {
  $MembershipsTableManager(_$LocalDatabase db, Memberships table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $MembershipsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $MembershipsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $MembershipsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> groupId = const Value.absent(),
                Value<String> memberId = const Value.absent(),
                Value<String> token = const Value.absent(),
                Value<String> invite = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> nickname = const Value.absent(),
                Value<bool> creator = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MembershipsCompanion(
                groupId: groupId,
                memberId: memberId,
                token: token,
                invite: invite,
                name: name,
                nickname: nickname,
                creator: creator,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String groupId,
                required String memberId,
                required String token,
                required String invite,
                required String name,
                required String nickname,
                required bool creator,
                Value<int> rowid = const Value.absent(),
              }) => MembershipsCompanion.insert(
                groupId: groupId,
                memberId: memberId,
                token: token,
                invite: invite,
                name: name,
                nickname: nickname,
                creator: creator,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Memberships, CircleRow>(table),
                  BaseReferences<_$LocalDatabase, Memberships, CircleRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $MembershipsProcessedTableManager =
    ProcessedTableManager<
      _$LocalDatabase,
      Memberships,
      CircleRow,
      $MembershipsFilterComposer,
      $MembershipsOrderingComposer,
      $MembershipsAnnotationComposer,
      $MembershipsCreateCompanionBuilder,
      $MembershipsUpdateCompanionBuilder,
      (CircleRow, BaseReferences<_$LocalDatabase, Memberships, CircleRow>),
      CircleRow,
      PrefetchHooks Function()
    >;
typedef $EnrolmentsCreateCompanionBuilder = EnrolmentsCompanion Function({
  required String token,
  Value<String?> invite,
  required String name,
  required String nickname,
  required String timezone,
  Value<int> rowid,
});
typedef $EnrolmentsUpdateCompanionBuilder = EnrolmentsCompanion Function({
  Value<String> token,
  Value<String?> invite,
  Value<String> name,
  Value<String> nickname,
  Value<String> timezone,
  Value<int> rowid,
});

class $EnrolmentsFilterComposer extends Composer<_$LocalDatabase, Enrolments> {
  $EnrolmentsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get token => $composableBuilder(
    column: $table.token,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get invite => $composableBuilder(
    column: $table.invite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nickname => $composableBuilder(
    column: $table.nickname,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timezone => $composableBuilder(
    column: $table.timezone,
    builder: (column) => ColumnFilters(column),
  );
}

class $EnrolmentsOrderingComposer
    extends Composer<_$LocalDatabase, Enrolments> {
  $EnrolmentsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get token => $composableBuilder(
    column: $table.token,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get invite => $composableBuilder(
    column: $table.invite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nickname => $composableBuilder(
    column: $table.nickname,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timezone => $composableBuilder(
    column: $table.timezone,
    builder: (column) => ColumnOrderings(column),
  );
}

class $EnrolmentsAnnotationComposer
    extends Composer<_$LocalDatabase, Enrolments> {
  $EnrolmentsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get token =>
      $composableBuilder(column: $table.token, builder: (column) => column);

  GeneratedColumn<String> get invite =>
      $composableBuilder(column: $table.invite, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get nickname =>
      $composableBuilder(column: $table.nickname, builder: (column) => column);

  GeneratedColumn<String> get timezone =>
      $composableBuilder(column: $table.timezone, builder: (column) => column);
}

class $EnrolmentsTableManager
    extends
        RootTableManager<
          _$LocalDatabase,
          Enrolments,
          EnrolmentRow,
          $EnrolmentsFilterComposer,
          $EnrolmentsOrderingComposer,
          $EnrolmentsAnnotationComposer,
          $EnrolmentsCreateCompanionBuilder,
          $EnrolmentsUpdateCompanionBuilder,
          (
            EnrolmentRow,
            BaseReferences<_$LocalDatabase, Enrolments, EnrolmentRow>,
          ),
          EnrolmentRow,
          PrefetchHooks Function()
        > {
  $EnrolmentsTableManager(_$LocalDatabase db, Enrolments table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $EnrolmentsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $EnrolmentsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $EnrolmentsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> token = const Value.absent(),
                Value<String?> invite = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> nickname = const Value.absent(),
                Value<String> timezone = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EnrolmentsCompanion(
                token: token,
                invite: invite,
                name: name,
                nickname: nickname,
                timezone: timezone,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String token,
                Value<String?> invite = const Value.absent(),
                required String name,
                required String nickname,
                required String timezone,
                Value<int> rowid = const Value.absent(),
              }) => EnrolmentsCompanion.insert(
                token: token,
                invite: invite,
                name: name,
                nickname: nickname,
                timezone: timezone,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Enrolments, EnrolmentRow>(table),
                  BaseReferences<_$LocalDatabase, Enrolments, EnrolmentRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $EnrolmentsProcessedTableManager =
    ProcessedTableManager<
      _$LocalDatabase,
      Enrolments,
      EnrolmentRow,
      $EnrolmentsFilterComposer,
      $EnrolmentsOrderingComposer,
      $EnrolmentsAnnotationComposer,
      $EnrolmentsCreateCompanionBuilder,
      $EnrolmentsUpdateCompanionBuilder,
      (EnrolmentRow, BaseReferences<_$LocalDatabase, Enrolments, EnrolmentRow>),
      EnrolmentRow,
      PrefetchHooks Function()
    >;
typedef $LogSequenceCreateCompanionBuilder = LogSequenceCompanion Function({
  Value<int> id,
  required int next,
});
typedef $LogSequenceUpdateCompanionBuilder = LogSequenceCompanion Function({
  Value<int> id,
  Value<int> next,
});

class $LogSequenceFilterComposer
    extends Composer<_$LocalDatabase, LogSequence> {
  $LogSequenceFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get next => $composableBuilder(
    column: $table.next,
    builder: (column) => ColumnFilters(column),
  );
}

class $LogSequenceOrderingComposer
    extends Composer<_$LocalDatabase, LogSequence> {
  $LogSequenceOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get next => $composableBuilder(
    column: $table.next,
    builder: (column) => ColumnOrderings(column),
  );
}

class $LogSequenceAnnotationComposer
    extends Composer<_$LocalDatabase, LogSequence> {
  $LogSequenceAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get next =>
      $composableBuilder(column: $table.next, builder: (column) => column);
}

class $LogSequenceTableManager
    extends
        RootTableManager<
          _$LocalDatabase,
          LogSequence,
          LogSequenceRow,
          $LogSequenceFilterComposer,
          $LogSequenceOrderingComposer,
          $LogSequenceAnnotationComposer,
          $LogSequenceCreateCompanionBuilder,
          $LogSequenceUpdateCompanionBuilder,
          (
            LogSequenceRow,
            BaseReferences<_$LocalDatabase, LogSequence, LogSequenceRow>,
          ),
          LogSequenceRow,
          PrefetchHooks Function()
        > {
  $LogSequenceTableManager(_$LocalDatabase db, LogSequence table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $LogSequenceFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $LogSequenceOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $LogSequenceAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> next = const Value.absent(),
          }) => LogSequenceCompanion(id: id, next: next),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int next,
          }) => LogSequenceCompanion.insert(id: id, next: next),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<LogSequence, LogSequenceRow>(table),
                  BaseReferences<_$LocalDatabase, LogSequence, LogSequenceRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $LogSequenceProcessedTableManager =
    ProcessedTableManager<
      _$LocalDatabase,
      LogSequence,
      LogSequenceRow,
      $LogSequenceFilterComposer,
      $LogSequenceOrderingComposer,
      $LogSequenceAnnotationComposer,
      $LogSequenceCreateCompanionBuilder,
      $LogSequenceUpdateCompanionBuilder,
      (
        LogSequenceRow,
        BaseReferences<_$LocalDatabase, LogSequence, LogSequenceRow>,
      ),
      LogSequenceRow,
      PrefetchHooks Function()
    >;

class $LocalDatabaseManager {
  final _$LocalDatabase _db;
  $LocalDatabaseManager(this._db);
  $PendingEntriesTableManager get pendingEntries =>
      $PendingEntriesTableManager(_db, _db.pendingEntries);
  $MembershipsTableManager get memberships =>
      $MembershipsTableManager(_db, _db.memberships);
  $EnrolmentsTableManager get enrolments =>
      $EnrolmentsTableManager(_db, _db.enrolments);
  $LogSequenceTableManager get logSequence =>
      $LogSequenceTableManager(_db, _db.logSequence);
}

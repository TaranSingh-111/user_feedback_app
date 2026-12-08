// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feedback_database.dart';

// ignore_for_file: type=lint
class Feedbacks extends Table with TableInfo<Feedbacks, FeedbackRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Feedbacks(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _userUidMeta = const VerificationMeta(
    'userUid',
  );
  late final GeneratedColumn<String> userUid = GeneratedColumn<String>(
    'user_uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _userEmailMeta = const VerificationMeta(
    'userEmail',
  );
  late final GeneratedColumn<String> userEmail = GeneratedColumn<String>(
    'user_email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _userDisplayNameMeta = const VerificationMeta(
    'userDisplayName',
  );
  late final GeneratedColumn<String> userDisplayName = GeneratedColumn<String>(
    'user_display_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _submitterNameMeta = const VerificationMeta(
    'submitterName',
  );
  late final GeneratedColumn<String> submitterName = GeneratedColumn<String>(
    'submitter_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _submitterEmailMeta = const VerificationMeta(
    'submitterEmail',
  );
  late final GeneratedColumn<String> submitterEmail = GeneratedColumn<String>(
    'submitter_email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _submitterContactMeta = const VerificationMeta(
    'submitterContact',
  );
  late final GeneratedColumn<String> submitterContact = GeneratedColumn<String>(
    'submitter_contact',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _deviceModelMeta = const VerificationMeta(
    'deviceModel',
  );
  late final GeneratedColumn<String> deviceModel = GeneratedColumn<String>(
    'device_model',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _issueMeta = const VerificationMeta('issue');
  late final GeneratedColumn<String> issue = GeneratedColumn<String>(
    'issue',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userUid,
    userEmail,
    userDisplayName,
    submitterName,
    submitterEmail,
    submitterContact,
    deviceModel,
    issue,
    description,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'feedbacks';
  @override
  VerificationContext validateIntegrity(
    Insertable<FeedbackRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_uid')) {
      context.handle(
        _userUidMeta,
        userUid.isAcceptableOrUnknown(data['user_uid']!, _userUidMeta),
      );
    } else if (isInserting) {
      context.missing(_userUidMeta);
    }
    if (data.containsKey('user_email')) {
      context.handle(
        _userEmailMeta,
        userEmail.isAcceptableOrUnknown(data['user_email']!, _userEmailMeta),
      );
    }
    if (data.containsKey('user_display_name')) {
      context.handle(
        _userDisplayNameMeta,
        userDisplayName.isAcceptableOrUnknown(
          data['user_display_name']!,
          _userDisplayNameMeta,
        ),
      );
    }
    if (data.containsKey('submitter_name')) {
      context.handle(
        _submitterNameMeta,
        submitterName.isAcceptableOrUnknown(
          data['submitter_name']!,
          _submitterNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_submitterNameMeta);
    }
    if (data.containsKey('submitter_email')) {
      context.handle(
        _submitterEmailMeta,
        submitterEmail.isAcceptableOrUnknown(
          data['submitter_email']!,
          _submitterEmailMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_submitterEmailMeta);
    }
    if (data.containsKey('submitter_contact')) {
      context.handle(
        _submitterContactMeta,
        submitterContact.isAcceptableOrUnknown(
          data['submitter_contact']!,
          _submitterContactMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_submitterContactMeta);
    }
    if (data.containsKey('device_model')) {
      context.handle(
        _deviceModelMeta,
        deviceModel.isAcceptableOrUnknown(
          data['device_model']!,
          _deviceModelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_deviceModelMeta);
    }
    if (data.containsKey('issue')) {
      context.handle(
        _issueMeta,
        issue.isAcceptableOrUnknown(data['issue']!, _issueMeta),
      );
    } else if (isInserting) {
      context.missing(_issueMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FeedbackRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FeedbackRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      userUid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_uid'],
      )!,
      userEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_email'],
      ),
      userDisplayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_display_name'],
      ),
      submitterName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}submitter_name'],
      )!,
      submitterEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}submitter_email'],
      )!,
      submitterContact: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}submitter_contact'],
      )!,
      deviceModel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_model'],
      )!,
      issue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}issue'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
    );
  }

  @override
  Feedbacks createAlias(String alias) {
    return Feedbacks(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class FeedbackRow extends DataClass implements Insertable<FeedbackRow> {
  final String id;
  final String userUid;
  final String? userEmail;
  final String? userDisplayName;
  final String submitterName;
  final String submitterEmail;
  final String submitterContact;
  final String deviceModel;
  final String issue;
  final String description;
  const FeedbackRow({
    required this.id,
    required this.userUid,
    this.userEmail,
    this.userDisplayName,
    required this.submitterName,
    required this.submitterEmail,
    required this.submitterContact,
    required this.deviceModel,
    required this.issue,
    required this.description,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_uid'] = Variable<String>(userUid);
    if (!nullToAbsent || userEmail != null) {
      map['user_email'] = Variable<String>(userEmail);
    }
    if (!nullToAbsent || userDisplayName != null) {
      map['user_display_name'] = Variable<String>(userDisplayName);
    }
    map['submitter_name'] = Variable<String>(submitterName);
    map['submitter_email'] = Variable<String>(submitterEmail);
    map['submitter_contact'] = Variable<String>(submitterContact);
    map['device_model'] = Variable<String>(deviceModel);
    map['issue'] = Variable<String>(issue);
    map['description'] = Variable<String>(description);
    return map;
  }

  FeedbacksCompanion toCompanion(bool nullToAbsent) {
    return FeedbacksCompanion(
      id: Value(id),
      userUid: Value(userUid),
      userEmail: userEmail == null && nullToAbsent
          ? const Value.absent()
          : Value(userEmail),
      userDisplayName: userDisplayName == null && nullToAbsent
          ? const Value.absent()
          : Value(userDisplayName),
      submitterName: Value(submitterName),
      submitterEmail: Value(submitterEmail),
      submitterContact: Value(submitterContact),
      deviceModel: Value(deviceModel),
      issue: Value(issue),
      description: Value(description),
    );
  }

  factory FeedbackRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FeedbackRow(
      id: serializer.fromJson<String>(json['id']),
      userUid: serializer.fromJson<String>(json['user_uid']),
      userEmail: serializer.fromJson<String?>(json['user_email']),
      userDisplayName: serializer.fromJson<String?>(json['user_display_name']),
      submitterName: serializer.fromJson<String>(json['submitter_name']),
      submitterEmail: serializer.fromJson<String>(json['submitter_email']),
      submitterContact: serializer.fromJson<String>(json['submitter_contact']),
      deviceModel: serializer.fromJson<String>(json['device_model']),
      issue: serializer.fromJson<String>(json['issue']),
      description: serializer.fromJson<String>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'user_uid': serializer.toJson<String>(userUid),
      'user_email': serializer.toJson<String?>(userEmail),
      'user_display_name': serializer.toJson<String?>(userDisplayName),
      'submitter_name': serializer.toJson<String>(submitterName),
      'submitter_email': serializer.toJson<String>(submitterEmail),
      'submitter_contact': serializer.toJson<String>(submitterContact),
      'device_model': serializer.toJson<String>(deviceModel),
      'issue': serializer.toJson<String>(issue),
      'description': serializer.toJson<String>(description),
    };
  }

  FeedbackRow copyWith({
    String? id,
    String? userUid,
    Value<String?> userEmail = const Value.absent(),
    Value<String?> userDisplayName = const Value.absent(),
    String? submitterName,
    String? submitterEmail,
    String? submitterContact,
    String? deviceModel,
    String? issue,
    String? description,
  }) => FeedbackRow(
    id: id ?? this.id,
    userUid: userUid ?? this.userUid,
    userEmail: userEmail.present ? userEmail.value : this.userEmail,
    userDisplayName: userDisplayName.present
        ? userDisplayName.value
        : this.userDisplayName,
    submitterName: submitterName ?? this.submitterName,
    submitterEmail: submitterEmail ?? this.submitterEmail,
    submitterContact: submitterContact ?? this.submitterContact,
    deviceModel: deviceModel ?? this.deviceModel,
    issue: issue ?? this.issue,
    description: description ?? this.description,
  );
  FeedbackRow copyWithCompanion(FeedbacksCompanion data) {
    return FeedbackRow(
      id: data.id.present ? data.id.value : this.id,
      userUid: data.userUid.present ? data.userUid.value : this.userUid,
      userEmail: data.userEmail.present ? data.userEmail.value : this.userEmail,
      userDisplayName: data.userDisplayName.present
          ? data.userDisplayName.value
          : this.userDisplayName,
      submitterName: data.submitterName.present
          ? data.submitterName.value
          : this.submitterName,
      submitterEmail: data.submitterEmail.present
          ? data.submitterEmail.value
          : this.submitterEmail,
      submitterContact: data.submitterContact.present
          ? data.submitterContact.value
          : this.submitterContact,
      deviceModel: data.deviceModel.present
          ? data.deviceModel.value
          : this.deviceModel,
      issue: data.issue.present ? data.issue.value : this.issue,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FeedbackRow(')
          ..write('id: $id, ')
          ..write('userUid: $userUid, ')
          ..write('userEmail: $userEmail, ')
          ..write('userDisplayName: $userDisplayName, ')
          ..write('submitterName: $submitterName, ')
          ..write('submitterEmail: $submitterEmail, ')
          ..write('submitterContact: $submitterContact, ')
          ..write('deviceModel: $deviceModel, ')
          ..write('issue: $issue, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userUid,
    userEmail,
    userDisplayName,
    submitterName,
    submitterEmail,
    submitterContact,
    deviceModel,
    issue,
    description,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FeedbackRow &&
          other.id == this.id &&
          other.userUid == this.userUid &&
          other.userEmail == this.userEmail &&
          other.userDisplayName == this.userDisplayName &&
          other.submitterName == this.submitterName &&
          other.submitterEmail == this.submitterEmail &&
          other.submitterContact == this.submitterContact &&
          other.deviceModel == this.deviceModel &&
          other.issue == this.issue &&
          other.description == this.description);
}

class FeedbacksCompanion extends UpdateCompanion<FeedbackRow> {
  final Value<String> id;
  final Value<String> userUid;
  final Value<String?> userEmail;
  final Value<String?> userDisplayName;
  final Value<String> submitterName;
  final Value<String> submitterEmail;
  final Value<String> submitterContact;
  final Value<String> deviceModel;
  final Value<String> issue;
  final Value<String> description;
  final Value<int> rowid;
  const FeedbacksCompanion({
    this.id = const Value.absent(),
    this.userUid = const Value.absent(),
    this.userEmail = const Value.absent(),
    this.userDisplayName = const Value.absent(),
    this.submitterName = const Value.absent(),
    this.submitterEmail = const Value.absent(),
    this.submitterContact = const Value.absent(),
    this.deviceModel = const Value.absent(),
    this.issue = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FeedbacksCompanion.insert({
    required String id,
    required String userUid,
    this.userEmail = const Value.absent(),
    this.userDisplayName = const Value.absent(),
    required String submitterName,
    required String submitterEmail,
    required String submitterContact,
    required String deviceModel,
    required String issue,
    required String description,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       userUid = Value(userUid),
       submitterName = Value(submitterName),
       submitterEmail = Value(submitterEmail),
       submitterContact = Value(submitterContact),
       deviceModel = Value(deviceModel),
       issue = Value(issue),
       description = Value(description);
  static Insertable<FeedbackRow> custom({
    Expression<String>? id,
    Expression<String>? userUid,
    Expression<String>? userEmail,
    Expression<String>? userDisplayName,
    Expression<String>? submitterName,
    Expression<String>? submitterEmail,
    Expression<String>? submitterContact,
    Expression<String>? deviceModel,
    Expression<String>? issue,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userUid != null) 'user_uid': userUid,
      if (userEmail != null) 'user_email': userEmail,
      if (userDisplayName != null) 'user_display_name': userDisplayName,
      if (submitterName != null) 'submitter_name': submitterName,
      if (submitterEmail != null) 'submitter_email': submitterEmail,
      if (submitterContact != null) 'submitter_contact': submitterContact,
      if (deviceModel != null) 'device_model': deviceModel,
      if (issue != null) 'issue': issue,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FeedbacksCompanion copyWith({
    Value<String>? id,
    Value<String>? userUid,
    Value<String?>? userEmail,
    Value<String?>? userDisplayName,
    Value<String>? submitterName,
    Value<String>? submitterEmail,
    Value<String>? submitterContact,
    Value<String>? deviceModel,
    Value<String>? issue,
    Value<String>? description,
    Value<int>? rowid,
  }) {
    return FeedbacksCompanion(
      id: id ?? this.id,
      userUid: userUid ?? this.userUid,
      userEmail: userEmail ?? this.userEmail,
      userDisplayName: userDisplayName ?? this.userDisplayName,
      submitterName: submitterName ?? this.submitterName,
      submitterEmail: submitterEmail ?? this.submitterEmail,
      submitterContact: submitterContact ?? this.submitterContact,
      deviceModel: deviceModel ?? this.deviceModel,
      issue: issue ?? this.issue,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userUid.present) {
      map['user_uid'] = Variable<String>(userUid.value);
    }
    if (userEmail.present) {
      map['user_email'] = Variable<String>(userEmail.value);
    }
    if (userDisplayName.present) {
      map['user_display_name'] = Variable<String>(userDisplayName.value);
    }
    if (submitterName.present) {
      map['submitter_name'] = Variable<String>(submitterName.value);
    }
    if (submitterEmail.present) {
      map['submitter_email'] = Variable<String>(submitterEmail.value);
    }
    if (submitterContact.present) {
      map['submitter_contact'] = Variable<String>(submitterContact.value);
    }
    if (deviceModel.present) {
      map['device_model'] = Variable<String>(deviceModel.value);
    }
    if (issue.present) {
      map['issue'] = Variable<String>(issue.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FeedbacksCompanion(')
          ..write('id: $id, ')
          ..write('userUid: $userUid, ')
          ..write('userEmail: $userEmail, ')
          ..write('userDisplayName: $userDisplayName, ')
          ..write('submitterName: $submitterName, ')
          ..write('submitterEmail: $submitterEmail, ')
          ..write('submitterContact: $submitterContact, ')
          ..write('deviceModel: $deviceModel, ')
          ..write('issue: $issue, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class FeedbackMedia extends Table
    with TableInfo<FeedbackMedia, FeedbackMediaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  FeedbackMedia(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _feedbackIdMeta = const VerificationMeta(
    'feedbackId',
  );
  late final GeneratedColumn<String> feedbackId = GeneratedColumn<String>(
    'feedback_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES feedbacks(id)ON DELETE CASCADE',
  );
  static const VerificationMeta _localPathMeta = const VerificationMeta(
    'localPath',
  );
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
    'local_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _mediaTypeMeta = const VerificationMeta(
    'mediaType',
  );
  late final GeneratedColumn<String> mediaType = GeneratedColumn<String>(
    'media_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (media_type IN (\'image\', \'video\'))',
  );
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _mimeTypeMeta = const VerificationMeta(
    'mimeType',
  );
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
    'mime_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    feedbackId,
    localPath,
    mediaType,
    fileName,
    mimeType,
    sizeBytes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'feedback_media';
  @override
  VerificationContext validateIntegrity(
    Insertable<FeedbackMediaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('feedback_id')) {
      context.handle(
        _feedbackIdMeta,
        feedbackId.isAcceptableOrUnknown(data['feedback_id']!, _feedbackIdMeta),
      );
    } else if (isInserting) {
      context.missing(_feedbackIdMeta);
    }
    if (data.containsKey('local_path')) {
      context.handle(
        _localPathMeta,
        localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta),
      );
    } else if (isInserting) {
      context.missing(_localPathMeta);
    }
    if (data.containsKey('media_type')) {
      context.handle(
        _mediaTypeMeta,
        mediaType.isAcceptableOrUnknown(data['media_type']!, _mediaTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mediaTypeMeta);
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    }
    if (data.containsKey('mime_type')) {
      context.handle(
        _mimeTypeMeta,
        mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta),
      );
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FeedbackMediaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FeedbackMediaData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      feedbackId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feedback_id'],
      )!,
      localPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_path'],
      )!,
      mediaType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}media_type'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      ),
      mimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime_type'],
      ),
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      ),
    );
  }

  @override
  FeedbackMedia createAlias(String alias) {
    return FeedbackMedia(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class FeedbackMediaData extends DataClass
    implements Insertable<FeedbackMediaData> {
  final int id;
  final String feedbackId;
  final String localPath;
  final String mediaType;
  final String? fileName;
  final String? mimeType;
  final int? sizeBytes;
  const FeedbackMediaData({
    required this.id,
    required this.feedbackId,
    required this.localPath,
    required this.mediaType,
    this.fileName,
    this.mimeType,
    this.sizeBytes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['feedback_id'] = Variable<String>(feedbackId);
    map['local_path'] = Variable<String>(localPath);
    map['media_type'] = Variable<String>(mediaType);
    if (!nullToAbsent || fileName != null) {
      map['file_name'] = Variable<String>(fileName);
    }
    if (!nullToAbsent || mimeType != null) {
      map['mime_type'] = Variable<String>(mimeType);
    }
    if (!nullToAbsent || sizeBytes != null) {
      map['size_bytes'] = Variable<int>(sizeBytes);
    }
    return map;
  }

  FeedbackMediaCompanion toCompanion(bool nullToAbsent) {
    return FeedbackMediaCompanion(
      id: Value(id),
      feedbackId: Value(feedbackId),
      localPath: Value(localPath),
      mediaType: Value(mediaType),
      fileName: fileName == null && nullToAbsent
          ? const Value.absent()
          : Value(fileName),
      mimeType: mimeType == null && nullToAbsent
          ? const Value.absent()
          : Value(mimeType),
      sizeBytes: sizeBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(sizeBytes),
    );
  }

  factory FeedbackMediaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FeedbackMediaData(
      id: serializer.fromJson<int>(json['id']),
      feedbackId: serializer.fromJson<String>(json['feedback_id']),
      localPath: serializer.fromJson<String>(json['local_path']),
      mediaType: serializer.fromJson<String>(json['media_type']),
      fileName: serializer.fromJson<String?>(json['file_name']),
      mimeType: serializer.fromJson<String?>(json['mime_type']),
      sizeBytes: serializer.fromJson<int?>(json['size_bytes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'feedback_id': serializer.toJson<String>(feedbackId),
      'local_path': serializer.toJson<String>(localPath),
      'media_type': serializer.toJson<String>(mediaType),
      'file_name': serializer.toJson<String?>(fileName),
      'mime_type': serializer.toJson<String?>(mimeType),
      'size_bytes': serializer.toJson<int?>(sizeBytes),
    };
  }

  FeedbackMediaData copyWith({
    int? id,
    String? feedbackId,
    String? localPath,
    String? mediaType,
    Value<String?> fileName = const Value.absent(),
    Value<String?> mimeType = const Value.absent(),
    Value<int?> sizeBytes = const Value.absent(),
  }) => FeedbackMediaData(
    id: id ?? this.id,
    feedbackId: feedbackId ?? this.feedbackId,
    localPath: localPath ?? this.localPath,
    mediaType: mediaType ?? this.mediaType,
    fileName: fileName.present ? fileName.value : this.fileName,
    mimeType: mimeType.present ? mimeType.value : this.mimeType,
    sizeBytes: sizeBytes.present ? sizeBytes.value : this.sizeBytes,
  );
  FeedbackMediaData copyWithCompanion(FeedbackMediaCompanion data) {
    return FeedbackMediaData(
      id: data.id.present ? data.id.value : this.id,
      feedbackId: data.feedbackId.present
          ? data.feedbackId.value
          : this.feedbackId,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      mediaType: data.mediaType.present ? data.mediaType.value : this.mediaType,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FeedbackMediaData(')
          ..write('id: $id, ')
          ..write('feedbackId: $feedbackId, ')
          ..write('localPath: $localPath, ')
          ..write('mediaType: $mediaType, ')
          ..write('fileName: $fileName, ')
          ..write('mimeType: $mimeType, ')
          ..write('sizeBytes: $sizeBytes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    feedbackId,
    localPath,
    mediaType,
    fileName,
    mimeType,
    sizeBytes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FeedbackMediaData &&
          other.id == this.id &&
          other.feedbackId == this.feedbackId &&
          other.localPath == this.localPath &&
          other.mediaType == this.mediaType &&
          other.fileName == this.fileName &&
          other.mimeType == this.mimeType &&
          other.sizeBytes == this.sizeBytes);
}

class FeedbackMediaCompanion extends UpdateCompanion<FeedbackMediaData> {
  final Value<int> id;
  final Value<String> feedbackId;
  final Value<String> localPath;
  final Value<String> mediaType;
  final Value<String?> fileName;
  final Value<String?> mimeType;
  final Value<int?> sizeBytes;
  const FeedbackMediaCompanion({
    this.id = const Value.absent(),
    this.feedbackId = const Value.absent(),
    this.localPath = const Value.absent(),
    this.mediaType = const Value.absent(),
    this.fileName = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.sizeBytes = const Value.absent(),
  });
  FeedbackMediaCompanion.insert({
    this.id = const Value.absent(),
    required String feedbackId,
    required String localPath,
    required String mediaType,
    this.fileName = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.sizeBytes = const Value.absent(),
  }) : feedbackId = Value(feedbackId),
       localPath = Value(localPath),
       mediaType = Value(mediaType);
  static Insertable<FeedbackMediaData> custom({
    Expression<int>? id,
    Expression<String>? feedbackId,
    Expression<String>? localPath,
    Expression<String>? mediaType,
    Expression<String>? fileName,
    Expression<String>? mimeType,
    Expression<int>? sizeBytes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (feedbackId != null) 'feedback_id': feedbackId,
      if (localPath != null) 'local_path': localPath,
      if (mediaType != null) 'media_type': mediaType,
      if (fileName != null) 'file_name': fileName,
      if (mimeType != null) 'mime_type': mimeType,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
    });
  }

  FeedbackMediaCompanion copyWith({
    Value<int>? id,
    Value<String>? feedbackId,
    Value<String>? localPath,
    Value<String>? mediaType,
    Value<String?>? fileName,
    Value<String?>? mimeType,
    Value<int?>? sizeBytes,
  }) {
    return FeedbackMediaCompanion(
      id: id ?? this.id,
      feedbackId: feedbackId ?? this.feedbackId,
      localPath: localPath ?? this.localPath,
      mediaType: mediaType ?? this.mediaType,
      fileName: fileName ?? this.fileName,
      mimeType: mimeType ?? this.mimeType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (feedbackId.present) {
      map['feedback_id'] = Variable<String>(feedbackId.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (mediaType.present) {
      map['media_type'] = Variable<String>(mediaType.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FeedbackMediaCompanion(')
          ..write('id: $id, ')
          ..write('feedbackId: $feedbackId, ')
          ..write('localPath: $localPath, ')
          ..write('mediaType: $mediaType, ')
          ..write('fileName: $fileName, ')
          ..write('mimeType: $mimeType, ')
          ..write('sizeBytes: $sizeBytes')
          ..write(')'))
        .toString();
  }
}

abstract class _$FeedbackDatabase extends GeneratedDatabase {
  _$FeedbackDatabase(QueryExecutor e) : super(e);
  $FeedbackDatabaseManager get managers => $FeedbackDatabaseManager(this);
  late final Feedbacks feedbacks = Feedbacks(this);
  late final FeedbackMedia feedbackMedia = FeedbackMedia(this);
  late final Index feedbackMediaFeedbackIdIdx = Index(
    'feedback_media_feedback_id_idx',
    'CREATE INDEX feedback_media_feedback_id_idx ON feedback_media (feedback_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    feedbacks,
    feedbackMedia,
    feedbackMediaFeedbackIdIdx,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'feedbacks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('feedback_media', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $FeedbacksCreateCompanionBuilder =
    FeedbacksCompanion Function({
      required String id,
      required String userUid,
      Value<String?> userEmail,
      Value<String?> userDisplayName,
      required String submitterName,
      required String submitterEmail,
      required String submitterContact,
      required String deviceModel,
      required String issue,
      required String description,
      Value<int> rowid,
    });
typedef $FeedbacksUpdateCompanionBuilder =
    FeedbacksCompanion Function({
      Value<String> id,
      Value<String> userUid,
      Value<String?> userEmail,
      Value<String?> userDisplayName,
      Value<String> submitterName,
      Value<String> submitterEmail,
      Value<String> submitterContact,
      Value<String> deviceModel,
      Value<String> issue,
      Value<String> description,
      Value<int> rowid,
    });

final class $FeedbacksReferences
    extends BaseReferences<_$FeedbackDatabase, Feedbacks, FeedbackRow> {
  $FeedbacksReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<FeedbackMedia, List<FeedbackMediaData>>
  _feedbackMediaRefsTable(_$FeedbackDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.feedbackMedia,
        aliasName: 'feedbacks__id__feedback_media__feedback_id',
      );

  $FeedbackMediaProcessedTableManager get feedbackMediaRefs {
    final manager = $FeedbackMediaTableManager(
      $_db,
      $_db.feedbackMedia,
    ).filter((f) => f.feedbackId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_feedbackMediaRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $FeedbacksFilterComposer extends Composer<_$FeedbackDatabase, Feedbacks> {
  $FeedbacksFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userUid => $composableBuilder(
    column: $table.userUid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userEmail => $composableBuilder(
    column: $table.userEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userDisplayName => $composableBuilder(
    column: $table.userDisplayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get submitterName => $composableBuilder(
    column: $table.submitterName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get submitterEmail => $composableBuilder(
    column: $table.submitterEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get submitterContact => $composableBuilder(
    column: $table.submitterContact,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceModel => $composableBuilder(
    column: $table.deviceModel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get issue => $composableBuilder(
    column: $table.issue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> feedbackMediaRefs(
    Expression<bool> Function($FeedbackMediaFilterComposer f) f,
  ) {
    final $FeedbackMediaFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feedbackMedia,
      getReferencedColumn: (t) => t.feedbackId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FeedbackMediaFilterComposer(
            $db: $db,
            $table: $db.feedbackMedia,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $FeedbacksOrderingComposer
    extends Composer<_$FeedbackDatabase, Feedbacks> {
  $FeedbacksOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userUid => $composableBuilder(
    column: $table.userUid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userEmail => $composableBuilder(
    column: $table.userEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userDisplayName => $composableBuilder(
    column: $table.userDisplayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get submitterName => $composableBuilder(
    column: $table.submitterName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get submitterEmail => $composableBuilder(
    column: $table.submitterEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get submitterContact => $composableBuilder(
    column: $table.submitterContact,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceModel => $composableBuilder(
    column: $table.deviceModel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get issue => $composableBuilder(
    column: $table.issue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );
}

class $FeedbacksAnnotationComposer
    extends Composer<_$FeedbackDatabase, Feedbacks> {
  $FeedbacksAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userUid =>
      $composableBuilder(column: $table.userUid, builder: (column) => column);

  GeneratedColumn<String> get userEmail =>
      $composableBuilder(column: $table.userEmail, builder: (column) => column);

  GeneratedColumn<String> get userDisplayName => $composableBuilder(
    column: $table.userDisplayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get submitterName => $composableBuilder(
    column: $table.submitterName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get submitterEmail => $composableBuilder(
    column: $table.submitterEmail,
    builder: (column) => column,
  );

  GeneratedColumn<String> get submitterContact => $composableBuilder(
    column: $table.submitterContact,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deviceModel => $composableBuilder(
    column: $table.deviceModel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get issue =>
      $composableBuilder(column: $table.issue, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  Expression<T> feedbackMediaRefs<T extends Object>(
    Expression<T> Function($FeedbackMediaAnnotationComposer a) f,
  ) {
    final $FeedbackMediaAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feedbackMedia,
      getReferencedColumn: (t) => t.feedbackId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FeedbackMediaAnnotationComposer(
            $db: $db,
            $table: $db.feedbackMedia,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $FeedbacksTableManager
    extends
        RootTableManager<
          _$FeedbackDatabase,
          Feedbacks,
          FeedbackRow,
          $FeedbacksFilterComposer,
          $FeedbacksOrderingComposer,
          $FeedbacksAnnotationComposer,
          $FeedbacksCreateCompanionBuilder,
          $FeedbacksUpdateCompanionBuilder,
          (FeedbackRow, $FeedbacksReferences),
          FeedbackRow,
          PrefetchHooks Function({bool feedbackMediaRefs})
        > {
  $FeedbacksTableManager(_$FeedbackDatabase db, Feedbacks table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $FeedbacksFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $FeedbacksOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $FeedbacksAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> userUid = const Value.absent(),
                Value<String?> userEmail = const Value.absent(),
                Value<String?> userDisplayName = const Value.absent(),
                Value<String> submitterName = const Value.absent(),
                Value<String> submitterEmail = const Value.absent(),
                Value<String> submitterContact = const Value.absent(),
                Value<String> deviceModel = const Value.absent(),
                Value<String> issue = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FeedbacksCompanion(
                id: id,
                userUid: userUid,
                userEmail: userEmail,
                userDisplayName: userDisplayName,
                submitterName: submitterName,
                submitterEmail: submitterEmail,
                submitterContact: submitterContact,
                deviceModel: deviceModel,
                issue: issue,
                description: description,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String userUid,
                Value<String?> userEmail = const Value.absent(),
                Value<String?> userDisplayName = const Value.absent(),
                required String submitterName,
                required String submitterEmail,
                required String submitterContact,
                required String deviceModel,
                required String issue,
                required String description,
                Value<int> rowid = const Value.absent(),
              }) => FeedbacksCompanion.insert(
                id: id,
                userUid: userUid,
                userEmail: userEmail,
                userDisplayName: userDisplayName,
                submitterName: submitterName,
                submitterEmail: submitterEmail,
                submitterContact: submitterContact,
                deviceModel: deviceModel,
                issue: issue,
                description: description,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (e.readTable(table), $FeedbacksReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({feedbackMediaRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (feedbackMediaRefs) db.feedbackMedia,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (feedbackMediaRefs)
                    await $_getPrefetchedData<
                      FeedbackRow,
                      Feedbacks,
                      FeedbackMediaData
                    >(
                      currentTable: table,
                      referencedTable: $FeedbacksReferences
                          ._feedbackMediaRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $FeedbacksReferences(db, table, p0).feedbackMediaRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.feedbackId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $FeedbacksProcessedTableManager =
    ProcessedTableManager<
      _$FeedbackDatabase,
      Feedbacks,
      FeedbackRow,
      $FeedbacksFilterComposer,
      $FeedbacksOrderingComposer,
      $FeedbacksAnnotationComposer,
      $FeedbacksCreateCompanionBuilder,
      $FeedbacksUpdateCompanionBuilder,
      (FeedbackRow, $FeedbacksReferences),
      FeedbackRow,
      PrefetchHooks Function({bool feedbackMediaRefs})
    >;
typedef $FeedbackMediaCreateCompanionBuilder =
    FeedbackMediaCompanion Function({
      Value<int> id,
      required String feedbackId,
      required String localPath,
      required String mediaType,
      Value<String?> fileName,
      Value<String?> mimeType,
      Value<int?> sizeBytes,
    });
typedef $FeedbackMediaUpdateCompanionBuilder =
    FeedbackMediaCompanion Function({
      Value<int> id,
      Value<String> feedbackId,
      Value<String> localPath,
      Value<String> mediaType,
      Value<String?> fileName,
      Value<String?> mimeType,
      Value<int?> sizeBytes,
    });

final class $FeedbackMediaReferences
    extends
        BaseReferences<_$FeedbackDatabase, FeedbackMedia, FeedbackMediaData> {
  $FeedbackMediaReferences(super.$_db, super.$_table, super.$_typedResult);

  static Feedbacks _feedbackIdTable(_$FeedbackDatabase db) =>
      db.feedbacks.createAlias('feedback_media__feedback_id__feedbacks__id');

  $FeedbacksProcessedTableManager get feedbackId {
    final $_column = $_itemColumn<String>('feedback_id')!;

    final manager = $FeedbacksTableManager(
      $_db,
      $_db.feedbacks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_feedbackIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $FeedbackMediaFilterComposer
    extends Composer<_$FeedbackDatabase, FeedbackMedia> {
  $FeedbackMediaFilterComposer({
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

  ColumnFilters<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mediaType => $composableBuilder(
    column: $table.mediaType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  $FeedbacksFilterComposer get feedbackId {
    final $FeedbacksFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.feedbackId,
      referencedTable: $db.feedbacks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FeedbacksFilterComposer(
            $db: $db,
            $table: $db.feedbacks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $FeedbackMediaOrderingComposer
    extends Composer<_$FeedbackDatabase, FeedbackMedia> {
  $FeedbackMediaOrderingComposer({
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

  ColumnOrderings<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mediaType => $composableBuilder(
    column: $table.mediaType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  $FeedbacksOrderingComposer get feedbackId {
    final $FeedbacksOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.feedbackId,
      referencedTable: $db.feedbacks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FeedbacksOrderingComposer(
            $db: $db,
            $table: $db.feedbacks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $FeedbackMediaAnnotationComposer
    extends Composer<_$FeedbackDatabase, FeedbackMedia> {
  $FeedbackMediaAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<String> get mediaType =>
      $composableBuilder(column: $table.mediaType, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  $FeedbacksAnnotationComposer get feedbackId {
    final $FeedbacksAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.feedbackId,
      referencedTable: $db.feedbacks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $FeedbacksAnnotationComposer(
            $db: $db,
            $table: $db.feedbacks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $FeedbackMediaTableManager
    extends
        RootTableManager<
          _$FeedbackDatabase,
          FeedbackMedia,
          FeedbackMediaData,
          $FeedbackMediaFilterComposer,
          $FeedbackMediaOrderingComposer,
          $FeedbackMediaAnnotationComposer,
          $FeedbackMediaCreateCompanionBuilder,
          $FeedbackMediaUpdateCompanionBuilder,
          (FeedbackMediaData, $FeedbackMediaReferences),
          FeedbackMediaData,
          PrefetchHooks Function({bool feedbackId})
        > {
  $FeedbackMediaTableManager(_$FeedbackDatabase db, FeedbackMedia table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $FeedbackMediaFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $FeedbackMediaOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $FeedbackMediaAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> feedbackId = const Value.absent(),
                Value<String> localPath = const Value.absent(),
                Value<String> mediaType = const Value.absent(),
                Value<String?> fileName = const Value.absent(),
                Value<String?> mimeType = const Value.absent(),
                Value<int?> sizeBytes = const Value.absent(),
              }) => FeedbackMediaCompanion(
                id: id,
                feedbackId: feedbackId,
                localPath: localPath,
                mediaType: mediaType,
                fileName: fileName,
                mimeType: mimeType,
                sizeBytes: sizeBytes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String feedbackId,
                required String localPath,
                required String mediaType,
                Value<String?> fileName = const Value.absent(),
                Value<String?> mimeType = const Value.absent(),
                Value<int?> sizeBytes = const Value.absent(),
              }) => FeedbackMediaCompanion.insert(
                id: id,
                feedbackId: feedbackId,
                localPath: localPath,
                mediaType: mediaType,
                fileName: fileName,
                mimeType: mimeType,
                sizeBytes: sizeBytes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $FeedbackMediaReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({feedbackId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (feedbackId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.feedbackId,
                                referencedTable: $FeedbackMediaReferences
                                    ._feedbackIdTable(db),
                                referencedColumn: $FeedbackMediaReferences
                                    ._feedbackIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $FeedbackMediaProcessedTableManager =
    ProcessedTableManager<
      _$FeedbackDatabase,
      FeedbackMedia,
      FeedbackMediaData,
      $FeedbackMediaFilterComposer,
      $FeedbackMediaOrderingComposer,
      $FeedbackMediaAnnotationComposer,
      $FeedbackMediaCreateCompanionBuilder,
      $FeedbackMediaUpdateCompanionBuilder,
      (FeedbackMediaData, $FeedbackMediaReferences),
      FeedbackMediaData,
      PrefetchHooks Function({bool feedbackId})
    >;

class $FeedbackDatabaseManager {
  final _$FeedbackDatabase _db;
  $FeedbackDatabaseManager(this._db);
  $FeedbacksTableManager get feedbacks =>
      $FeedbacksTableManager(_db, _db.feedbacks);
  $FeedbackMediaTableManager get feedbackMedia =>
      $FeedbackMediaTableManager(_db, _db.feedbackMedia);
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $TemplatesTable extends Templates
    with TableInfo<$TemplatesTable, Template> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TemplatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _supportsTimersMeta = const VerificationMeta(
    'supportsTimers',
  );
  @override
  late final GeneratedColumn<bool> supportsTimers = GeneratedColumn<bool>(
    'supports_timers',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("supports_timers" IN (0, 1))',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<Set<CommonIngredient>?, String>
  ingredientsJson =
      GeneratedColumn<String>(
        'ingredients_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Set<CommonIngredient>?>(
        $TemplatesTable.$converteringredientsJsonn,
      );
  @override
  late final GeneratedColumnWithTypeConverter<Set<MeasurementUnit>?, String>
  measurementsJson =
      GeneratedColumn<String>(
        'measurements_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Set<MeasurementUnit>?>(
        $TemplatesTable.$convertermeasurementsJsonn,
      );
  static const VerificationMeta _reviewTagsMeta = const VerificationMeta(
    'reviewTags',
  );
  @override
  late final GeneratedColumn<String> reviewTags = GeneratedColumn<String>(
    'review_tags',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _ratingCategoriesMeta = const VerificationMeta(
    'ratingCategories',
  );
  @override
  late final GeneratedColumn<String> ratingCategories = GeneratedColumn<String>(
    'rating_categories',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    label,
    createdAt,
    updatedAt,
    completedAt,
    supportsTimers,
    ingredientsJson,
    measurementsJson,
    reviewTags,
    ratingCategories,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'templates';
  @override
  VerificationContext validateIntegrity(
    Insertable<Template> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('supports_timers')) {
      context.handle(
        _supportsTimersMeta,
        supportsTimers.isAcceptableOrUnknown(
          data['supports_timers']!,
          _supportsTimersMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_supportsTimersMeta);
    }
    if (data.containsKey('review_tags')) {
      context.handle(
        _reviewTagsMeta,
        reviewTags.isAcceptableOrUnknown(data['review_tags']!, _reviewTagsMeta),
      );
    }
    if (data.containsKey('rating_categories')) {
      context.handle(
        _ratingCategoriesMeta,
        ratingCategories.isAcceptableOrUnknown(
          data['rating_categories']!,
          _ratingCategoriesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Template map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Template(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      supportsTimers: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}supports_timers'],
      )!,
      ingredientsJson: $TemplatesTable.$converteringredientsJsonn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}ingredients_json'],
        ),
      ),
      measurementsJson: $TemplatesTable.$convertermeasurementsJsonn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}measurements_json'],
        ),
      ),
      reviewTags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}review_tags'],
      )!,
      ratingCategories: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rating_categories'],
      )!,
    );
  }

  @override
  $TemplatesTable createAlias(String alias) {
    return $TemplatesTable(attachedDatabase, alias);
  }

  static TypeConverter<Set<CommonIngredient>, String>
  $converteringredientsJson = const EnumSetConverter(CommonIngredient.values);
  static TypeConverter<Set<CommonIngredient>?, String?>
  $converteringredientsJsonn = NullAwareTypeConverter.wrap(
    $converteringredientsJson,
  );
  static TypeConverter<Set<MeasurementUnit>, String>
  $convertermeasurementsJson = const EnumSetConverter(MeasurementUnit.values);
  static TypeConverter<Set<MeasurementUnit>?, String?>
  $convertermeasurementsJsonn = NullAwareTypeConverter.wrap(
    $convertermeasurementsJson,
  );
}

class Template extends DataClass implements Insertable<Template> {
  final String id;
  final String label;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? completedAt;
  final bool supportsTimers;
  final Set<CommonIngredient>? ingredientsJson;
  final Set<MeasurementUnit>? measurementsJson;
  final String reviewTags;
  final String ratingCategories;
  const Template({
    required this.id,
    required this.label,
    required this.createdAt,
    this.updatedAt,
    this.completedAt,
    required this.supportsTimers,
    this.ingredientsJson,
    this.measurementsJson,
    required this.reviewTags,
    required this.ratingCategories,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['label'] = Variable<String>(label);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['supports_timers'] = Variable<bool>(supportsTimers);
    if (!nullToAbsent || ingredientsJson != null) {
      map['ingredients_json'] = Variable<String>(
        $TemplatesTable.$converteringredientsJsonn.toSql(ingredientsJson),
      );
    }
    if (!nullToAbsent || measurementsJson != null) {
      map['measurements_json'] = Variable<String>(
        $TemplatesTable.$convertermeasurementsJsonn.toSql(measurementsJson),
      );
    }
    map['review_tags'] = Variable<String>(reviewTags);
    map['rating_categories'] = Variable<String>(ratingCategories);
    return map;
  }

  TemplatesCompanion toCompanion(bool nullToAbsent) {
    return TemplatesCompanion(
      id: Value(id),
      label: Value(label),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      supportsTimers: Value(supportsTimers),
      ingredientsJson: ingredientsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(ingredientsJson),
      measurementsJson: measurementsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(measurementsJson),
      reviewTags: Value(reviewTags),
      ratingCategories: Value(ratingCategories),
    );
  }

  factory Template.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Template(
      id: serializer.fromJson<String>(json['id']),
      label: serializer.fromJson<String>(json['label']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      supportsTimers: serializer.fromJson<bool>(json['supportsTimers']),
      ingredientsJson: serializer.fromJson<Set<CommonIngredient>?>(
        json['ingredientsJson'],
      ),
      measurementsJson: serializer.fromJson<Set<MeasurementUnit>?>(
        json['measurementsJson'],
      ),
      reviewTags: serializer.fromJson<String>(json['reviewTags']),
      ratingCategories: serializer.fromJson<String>(json['ratingCategories']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'label': serializer.toJson<String>(label),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'supportsTimers': serializer.toJson<bool>(supportsTimers),
      'ingredientsJson': serializer.toJson<Set<CommonIngredient>?>(
        ingredientsJson,
      ),
      'measurementsJson': serializer.toJson<Set<MeasurementUnit>?>(
        measurementsJson,
      ),
      'reviewTags': serializer.toJson<String>(reviewTags),
      'ratingCategories': serializer.toJson<String>(ratingCategories),
    };
  }

  Template copyWith({
    String? id,
    String? label,
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
    Value<DateTime?> completedAt = const Value.absent(),
    bool? supportsTimers,
    Value<Set<CommonIngredient>?> ingredientsJson = const Value.absent(),
    Value<Set<MeasurementUnit>?> measurementsJson = const Value.absent(),
    String? reviewTags,
    String? ratingCategories,
  }) => Template(
    id: id ?? this.id,
    label: label ?? this.label,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    supportsTimers: supportsTimers ?? this.supportsTimers,
    ingredientsJson: ingredientsJson.present
        ? ingredientsJson.value
        : this.ingredientsJson,
    measurementsJson: measurementsJson.present
        ? measurementsJson.value
        : this.measurementsJson,
    reviewTags: reviewTags ?? this.reviewTags,
    ratingCategories: ratingCategories ?? this.ratingCategories,
  );
  Template copyWithCompanion(TemplatesCompanion data) {
    return Template(
      id: data.id.present ? data.id.value : this.id,
      label: data.label.present ? data.label.value : this.label,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      supportsTimers: data.supportsTimers.present
          ? data.supportsTimers.value
          : this.supportsTimers,
      ingredientsJson: data.ingredientsJson.present
          ? data.ingredientsJson.value
          : this.ingredientsJson,
      measurementsJson: data.measurementsJson.present
          ? data.measurementsJson.value
          : this.measurementsJson,
      reviewTags: data.reviewTags.present
          ? data.reviewTags.value
          : this.reviewTags,
      ratingCategories: data.ratingCategories.present
          ? data.ratingCategories.value
          : this.ratingCategories,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Template(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('supportsTimers: $supportsTimers, ')
          ..write('ingredientsJson: $ingredientsJson, ')
          ..write('measurementsJson: $measurementsJson, ')
          ..write('reviewTags: $reviewTags, ')
          ..write('ratingCategories: $ratingCategories')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    label,
    createdAt,
    updatedAt,
    completedAt,
    supportsTimers,
    ingredientsJson,
    measurementsJson,
    reviewTags,
    ratingCategories,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Template &&
          other.id == this.id &&
          other.label == this.label &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.completedAt == this.completedAt &&
          other.supportsTimers == this.supportsTimers &&
          other.ingredientsJson == this.ingredientsJson &&
          other.measurementsJson == this.measurementsJson &&
          other.reviewTags == this.reviewTags &&
          other.ratingCategories == this.ratingCategories);
}

class TemplatesCompanion extends UpdateCompanion<Template> {
  final Value<String> id;
  final Value<String> label;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime?> completedAt;
  final Value<bool> supportsTimers;
  final Value<Set<CommonIngredient>?> ingredientsJson;
  final Value<Set<MeasurementUnit>?> measurementsJson;
  final Value<String> reviewTags;
  final Value<String> ratingCategories;
  final Value<int> rowid;
  const TemplatesCompanion({
    this.id = const Value.absent(),
    this.label = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.supportsTimers = const Value.absent(),
    this.ingredientsJson = const Value.absent(),
    this.measurementsJson = const Value.absent(),
    this.reviewTags = const Value.absent(),
    this.ratingCategories = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TemplatesCompanion.insert({
    this.id = const Value.absent(),
    required String label,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    required bool supportsTimers,
    this.ingredientsJson = const Value.absent(),
    this.measurementsJson = const Value.absent(),
    this.reviewTags = const Value.absent(),
    this.ratingCategories = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : label = Value(label),
       supportsTimers = Value(supportsTimers);
  static Insertable<Template> custom({
    Expression<String>? id,
    Expression<String>? label,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? completedAt,
    Expression<bool>? supportsTimers,
    Expression<String>? ingredientsJson,
    Expression<String>? measurementsJson,
    Expression<String>? reviewTags,
    Expression<String>? ratingCategories,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (label != null) 'label': label,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (supportsTimers != null) 'supports_timers': supportsTimers,
      if (ingredientsJson != null) 'ingredients_json': ingredientsJson,
      if (measurementsJson != null) 'measurements_json': measurementsJson,
      if (reviewTags != null) 'review_tags': reviewTags,
      if (ratingCategories != null) 'rating_categories': ratingCategories,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TemplatesCompanion copyWith({
    Value<String>? id,
    Value<String>? label,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime?>? completedAt,
    Value<bool>? supportsTimers,
    Value<Set<CommonIngredient>?>? ingredientsJson,
    Value<Set<MeasurementUnit>?>? measurementsJson,
    Value<String>? reviewTags,
    Value<String>? ratingCategories,
    Value<int>? rowid,
  }) {
    return TemplatesCompanion(
      id: id ?? this.id,
      label: label ?? this.label,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      completedAt: completedAt ?? this.completedAt,
      supportsTimers: supportsTimers ?? this.supportsTimers,
      ingredientsJson: ingredientsJson ?? this.ingredientsJson,
      measurementsJson: measurementsJson ?? this.measurementsJson,
      reviewTags: reviewTags ?? this.reviewTags,
      ratingCategories: ratingCategories ?? this.ratingCategories,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (supportsTimers.present) {
      map['supports_timers'] = Variable<bool>(supportsTimers.value);
    }
    if (ingredientsJson.present) {
      map['ingredients_json'] = Variable<String>(
        $TemplatesTable.$converteringredientsJsonn.toSql(ingredientsJson.value),
      );
    }
    if (measurementsJson.present) {
      map['measurements_json'] = Variable<String>(
        $TemplatesTable.$convertermeasurementsJsonn.toSql(
          measurementsJson.value,
        ),
      );
    }
    if (reviewTags.present) {
      map['review_tags'] = Variable<String>(reviewTags.value);
    }
    if (ratingCategories.present) {
      map['rating_categories'] = Variable<String>(ratingCategories.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TemplatesCompanion(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('supportsTimers: $supportsTimers, ')
          ..write('ingredientsJson: $ingredientsJson, ')
          ..write('measurementsJson: $measurementsJson, ')
          ..write('reviewTags: $reviewTags, ')
          ..write('ratingCategories: $ratingCategories, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TemplateStagesTable extends TemplateStages
    with TableInfo<$TemplateStagesTable, TemplateStage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TemplateStagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Set<Duration>?, String>
  timerDurations =
      GeneratedColumn<String>(
        'timer_durations',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Set<Duration>?>(
        $TemplateStagesTable.$convertertimerDurationsn,
      );
  static const VerificationMeta _templateMeta = const VerificationMeta(
    'template',
  );
  @override
  late final GeneratedColumn<String> template = GeneratedColumn<String>(
    'template',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES templates (id)',
    ),
  );
  static const VerificationMeta _orderMeta = const VerificationMeta('order');
  @override
  late final GeneratedColumn<int> order = GeneratedColumn<int>(
    'order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    label,
    timerDurations,
    template,
    order,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'template_stages';
  @override
  VerificationContext validateIntegrity(
    Insertable<TemplateStage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('template')) {
      context.handle(
        _templateMeta,
        template.isAcceptableOrUnknown(data['template']!, _templateMeta),
      );
    } else if (isInserting) {
      context.missing(_templateMeta);
    }
    if (data.containsKey('order')) {
      context.handle(
        _orderMeta,
        order.isAcceptableOrUnknown(data['order']!, _orderMeta),
      );
    } else if (isInserting) {
      context.missing(_orderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TemplateStage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TemplateStage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      timerDurations: $TemplateStagesTable.$convertertimerDurationsn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}timer_durations'],
        ),
      ),
      template: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template'],
      )!,
      order: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order'],
      )!,
    );
  }

  @override
  $TemplateStagesTable createAlias(String alias) {
    return $TemplateStagesTable(attachedDatabase, alias);
  }

  static TypeConverter<Set<Duration>, String> $convertertimerDurations =
      const DurationSetConverter();
  static TypeConverter<Set<Duration>?, String?> $convertertimerDurationsn =
      NullAwareTypeConverter.wrap($convertertimerDurations);
}

class TemplateStage extends DataClass implements Insertable<TemplateStage> {
  final String id;
  final String label;
  final Set<Duration>? timerDurations;
  final String template;
  final int order;
  const TemplateStage({
    required this.id,
    required this.label,
    this.timerDurations,
    required this.template,
    required this.order,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['label'] = Variable<String>(label);
    if (!nullToAbsent || timerDurations != null) {
      map['timer_durations'] = Variable<String>(
        $TemplateStagesTable.$convertertimerDurationsn.toSql(timerDurations),
      );
    }
    map['template'] = Variable<String>(template);
    map['order'] = Variable<int>(order);
    return map;
  }

  TemplateStagesCompanion toCompanion(bool nullToAbsent) {
    return TemplateStagesCompanion(
      id: Value(id),
      label: Value(label),
      timerDurations: timerDurations == null && nullToAbsent
          ? const Value.absent()
          : Value(timerDurations),
      template: Value(template),
      order: Value(order),
    );
  }

  factory TemplateStage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TemplateStage(
      id: serializer.fromJson<String>(json['id']),
      label: serializer.fromJson<String>(json['label']),
      timerDurations: serializer.fromJson<Set<Duration>?>(
        json['timerDurations'],
      ),
      template: serializer.fromJson<String>(json['template']),
      order: serializer.fromJson<int>(json['order']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'label': serializer.toJson<String>(label),
      'timerDurations': serializer.toJson<Set<Duration>?>(timerDurations),
      'template': serializer.toJson<String>(template),
      'order': serializer.toJson<int>(order),
    };
  }

  TemplateStage copyWith({
    String? id,
    String? label,
    Value<Set<Duration>?> timerDurations = const Value.absent(),
    String? template,
    int? order,
  }) => TemplateStage(
    id: id ?? this.id,
    label: label ?? this.label,
    timerDurations: timerDurations.present
        ? timerDurations.value
        : this.timerDurations,
    template: template ?? this.template,
    order: order ?? this.order,
  );
  TemplateStage copyWithCompanion(TemplateStagesCompanion data) {
    return TemplateStage(
      id: data.id.present ? data.id.value : this.id,
      label: data.label.present ? data.label.value : this.label,
      timerDurations: data.timerDurations.present
          ? data.timerDurations.value
          : this.timerDurations,
      template: data.template.present ? data.template.value : this.template,
      order: data.order.present ? data.order.value : this.order,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TemplateStage(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('timerDurations: $timerDurations, ')
          ..write('template: $template, ')
          ..write('order: $order')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, label, timerDurations, template, order);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TemplateStage &&
          other.id == this.id &&
          other.label == this.label &&
          other.timerDurations == this.timerDurations &&
          other.template == this.template &&
          other.order == this.order);
}

class TemplateStagesCompanion extends UpdateCompanion<TemplateStage> {
  final Value<String> id;
  final Value<String> label;
  final Value<Set<Duration>?> timerDurations;
  final Value<String> template;
  final Value<int> order;
  final Value<int> rowid;
  const TemplateStagesCompanion({
    this.id = const Value.absent(),
    this.label = const Value.absent(),
    this.timerDurations = const Value.absent(),
    this.template = const Value.absent(),
    this.order = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TemplateStagesCompanion.insert({
    this.id = const Value.absent(),
    required String label,
    this.timerDurations = const Value.absent(),
    required String template,
    required int order,
    this.rowid = const Value.absent(),
  }) : label = Value(label),
       template = Value(template),
       order = Value(order);
  static Insertable<TemplateStage> custom({
    Expression<String>? id,
    Expression<String>? label,
    Expression<String>? timerDurations,
    Expression<String>? template,
    Expression<int>? order,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (label != null) 'label': label,
      if (timerDurations != null) 'timer_durations': timerDurations,
      if (template != null) 'template': template,
      if (order != null) 'order': order,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TemplateStagesCompanion copyWith({
    Value<String>? id,
    Value<String>? label,
    Value<Set<Duration>?>? timerDurations,
    Value<String>? template,
    Value<int>? order,
    Value<int>? rowid,
  }) {
    return TemplateStagesCompanion(
      id: id ?? this.id,
      label: label ?? this.label,
      timerDurations: timerDurations ?? this.timerDurations,
      template: template ?? this.template,
      order: order ?? this.order,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (timerDurations.present) {
      map['timer_durations'] = Variable<String>(
        $TemplateStagesTable.$convertertimerDurationsn.toSql(
          timerDurations.value,
        ),
      );
    }
    if (template.present) {
      map['template'] = Variable<String>(template.value);
    }
    if (order.present) {
      map['order'] = Variable<int>(order.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TemplateStagesCompanion(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('timerDurations: $timerDurations, ')
          ..write('template: $template, ')
          ..write('order: $order, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SessionsTable extends Sessions with TableInfo<$SessionsTable, Session> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _templateMeta = const VerificationMeta(
    'template',
  );
  @override
  late final GeneratedColumn<String> template = GeneratedColumn<String>(
    'template',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES templates (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    label,
    createdAt,
    updatedAt,
    completedAt,
    template,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Session> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('template')) {
      context.handle(
        _templateMeta,
        template.isAcceptableOrUnknown(data['template']!, _templateMeta),
      );
    } else if (isInserting) {
      context.missing(_templateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {id, template},
  ];
  @override
  Session map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Session(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      template: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template'],
      )!,
    );
  }

  @override
  $SessionsTable createAlias(String alias) {
    return $SessionsTable(attachedDatabase, alias);
  }
}

class Session extends DataClass implements Insertable<Session> {
  final String id;
  final String label;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? completedAt;
  final String template;
  const Session({
    required this.id,
    required this.label,
    required this.createdAt,
    this.updatedAt,
    this.completedAt,
    required this.template,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['label'] = Variable<String>(label);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['template'] = Variable<String>(template);
    return map;
  }

  SessionsCompanion toCompanion(bool nullToAbsent) {
    return SessionsCompanion(
      id: Value(id),
      label: Value(label),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      template: Value(template),
    );
  }

  factory Session.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Session(
      id: serializer.fromJson<String>(json['id']),
      label: serializer.fromJson<String>(json['label']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      template: serializer.fromJson<String>(json['template']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'label': serializer.toJson<String>(label),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'template': serializer.toJson<String>(template),
    };
  }

  Session copyWith({
    String? id,
    String? label,
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
    Value<DateTime?> completedAt = const Value.absent(),
    String? template,
  }) => Session(
    id: id ?? this.id,
    label: label ?? this.label,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    template: template ?? this.template,
  );
  Session copyWithCompanion(SessionsCompanion data) {
    return Session(
      id: data.id.present ? data.id.value : this.id,
      label: data.label.present ? data.label.value : this.label,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      template: data.template.present ? data.template.value : this.template,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Session(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('template: $template')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, label, createdAt, updatedAt, completedAt, template);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Session &&
          other.id == this.id &&
          other.label == this.label &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.completedAt == this.completedAt &&
          other.template == this.template);
}

class SessionsCompanion extends UpdateCompanion<Session> {
  final Value<String> id;
  final Value<String> label;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime?> completedAt;
  final Value<String> template;
  final Value<int> rowid;
  const SessionsCompanion({
    this.id = const Value.absent(),
    this.label = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.template = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessionsCompanion.insert({
    this.id = const Value.absent(),
    required String label,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    required String template,
    this.rowid = const Value.absent(),
  }) : label = Value(label),
       template = Value(template);
  static Insertable<Session> custom({
    Expression<String>? id,
    Expression<String>? label,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? completedAt,
    Expression<String>? template,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (label != null) 'label': label,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (template != null) 'template': template,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? label,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime?>? completedAt,
    Value<String>? template,
    Value<int>? rowid,
  }) {
    return SessionsCompanion(
      id: id ?? this.id,
      label: label ?? this.label,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      completedAt: completedAt ?? this.completedAt,
      template: template ?? this.template,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (template.present) {
      map['template'] = Variable<String>(template.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionsCompanion(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('template: $template, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SessionStagesTable extends SessionStages
    with TableInfo<$SessionStagesTable, SessionStage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionStagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sessionMeta = const VerificationMeta(
    'session',
  );
  @override
  late final GeneratedColumn<String> session = GeneratedColumn<String>(
    'session',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sessions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _templateStageMeta = const VerificationMeta(
    'templateStage',
  );
  @override
  late final GeneratedColumn<String> templateStage = GeneratedColumn<String>(
    'template_stage',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES template_stages (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _orderMeta = const VerificationMeta('order');
  @override
  late final GeneratedColumn<int> order = GeneratedColumn<int>(
    'order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    label,
    createdAt,
    updatedAt,
    completedAt,
    session,
    templateStage,
    order,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'session_stages';
  @override
  VerificationContext validateIntegrity(
    Insertable<SessionStage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('session')) {
      context.handle(
        _sessionMeta,
        session.isAcceptableOrUnknown(data['session']!, _sessionMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionMeta);
    }
    if (data.containsKey('template_stage')) {
      context.handle(
        _templateStageMeta,
        templateStage.isAcceptableOrUnknown(
          data['template_stage']!,
          _templateStageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_templateStageMeta);
    }
    if (data.containsKey('order')) {
      context.handle(
        _orderMeta,
        order.isAcceptableOrUnknown(data['order']!, _orderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {id, session},
    {id, templateStage},
  ];
  @override
  SessionStage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessionStage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      session: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session'],
      )!,
      templateStage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_stage'],
      )!,
      order: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}order'],
      )!,
    );
  }

  @override
  $SessionStagesTable createAlias(String alias) {
    return $SessionStagesTable(attachedDatabase, alias);
  }
}

class SessionStage extends DataClass implements Insertable<SessionStage> {
  final String id;
  final String label;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? completedAt;
  final String session;
  final String templateStage;
  final int order;
  const SessionStage({
    required this.id,
    required this.label,
    required this.createdAt,
    this.updatedAt,
    this.completedAt,
    required this.session,
    required this.templateStage,
    required this.order,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['label'] = Variable<String>(label);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['session'] = Variable<String>(session);
    map['template_stage'] = Variable<String>(templateStage);
    map['order'] = Variable<int>(order);
    return map;
  }

  SessionStagesCompanion toCompanion(bool nullToAbsent) {
    return SessionStagesCompanion(
      id: Value(id),
      label: Value(label),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      session: Value(session),
      templateStage: Value(templateStage),
      order: Value(order),
    );
  }

  factory SessionStage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessionStage(
      id: serializer.fromJson<String>(json['id']),
      label: serializer.fromJson<String>(json['label']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      session: serializer.fromJson<String>(json['session']),
      templateStage: serializer.fromJson<String>(json['templateStage']),
      order: serializer.fromJson<int>(json['order']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'label': serializer.toJson<String>(label),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'session': serializer.toJson<String>(session),
      'templateStage': serializer.toJson<String>(templateStage),
      'order': serializer.toJson<int>(order),
    };
  }

  SessionStage copyWith({
    String? id,
    String? label,
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
    Value<DateTime?> completedAt = const Value.absent(),
    String? session,
    String? templateStage,
    int? order,
  }) => SessionStage(
    id: id ?? this.id,
    label: label ?? this.label,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    session: session ?? this.session,
    templateStage: templateStage ?? this.templateStage,
    order: order ?? this.order,
  );
  SessionStage copyWithCompanion(SessionStagesCompanion data) {
    return SessionStage(
      id: data.id.present ? data.id.value : this.id,
      label: data.label.present ? data.label.value : this.label,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      session: data.session.present ? data.session.value : this.session,
      templateStage: data.templateStage.present
          ? data.templateStage.value
          : this.templateStage,
      order: data.order.present ? data.order.value : this.order,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessionStage(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('session: $session, ')
          ..write('templateStage: $templateStage, ')
          ..write('order: $order')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    label,
    createdAt,
    updatedAt,
    completedAt,
    session,
    templateStage,
    order,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionStage &&
          other.id == this.id &&
          other.label == this.label &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.completedAt == this.completedAt &&
          other.session == this.session &&
          other.templateStage == this.templateStage &&
          other.order == this.order);
}

class SessionStagesCompanion extends UpdateCompanion<SessionStage> {
  final Value<String> id;
  final Value<String> label;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime?> completedAt;
  final Value<String> session;
  final Value<String> templateStage;
  final Value<int> order;
  final Value<int> rowid;
  const SessionStagesCompanion({
    this.id = const Value.absent(),
    this.label = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.session = const Value.absent(),
    this.templateStage = const Value.absent(),
    this.order = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessionStagesCompanion.insert({
    this.id = const Value.absent(),
    required String label,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    required String session,
    required String templateStage,
    this.order = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : label = Value(label),
       session = Value(session),
       templateStage = Value(templateStage);
  static Insertable<SessionStage> custom({
    Expression<String>? id,
    Expression<String>? label,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? completedAt,
    Expression<String>? session,
    Expression<String>? templateStage,
    Expression<int>? order,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (label != null) 'label': label,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (session != null) 'session': session,
      if (templateStage != null) 'template_stage': templateStage,
      if (order != null) 'order': order,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessionStagesCompanion copyWith({
    Value<String>? id,
    Value<String>? label,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime?>? completedAt,
    Value<String>? session,
    Value<String>? templateStage,
    Value<int>? order,
    Value<int>? rowid,
  }) {
    return SessionStagesCompanion(
      id: id ?? this.id,
      label: label ?? this.label,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      completedAt: completedAt ?? this.completedAt,
      session: session ?? this.session,
      templateStage: templateStage ?? this.templateStage,
      order: order ?? this.order,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (session.present) {
      map['session'] = Variable<String>(session.value);
    }
    if (templateStage.present) {
      map['template_stage'] = Variable<String>(templateStage.value);
    }
    if (order.present) {
      map['order'] = Variable<int>(order.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionStagesCompanion(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('session: $session, ')
          ..write('templateStage: $templateStage, ')
          ..write('order: $order, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SegmentsTable extends Segments with TableInfo<$SegmentsTable, Segment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SegmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stageMeta = const VerificationMeta('stage');
  @override
  late final GeneratedColumn<String> stage = GeneratedColumn<String>(
    'stage',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES session_stages (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sortOrder,
    createdAt,
    updatedAt,
    completedAt,
    stage,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'segments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Segment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('stage')) {
      context.handle(
        _stageMeta,
        stage.isAcceptableOrUnknown(data['stage']!, _stageMeta),
      );
    } else if (isInserting) {
      context.missing(_stageMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Segment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Segment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      stage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stage'],
      )!,
    );
  }

  @override
  $SegmentsTable createAlias(String alias) {
    return $SegmentsTable(attachedDatabase, alias);
  }
}

class Segment extends DataClass implements Insertable<Segment> {
  final int id;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? completedAt;
  final String stage;
  const Segment({
    required this.id,
    required this.sortOrder,
    required this.createdAt,
    this.updatedAt,
    this.completedAt,
    required this.stage,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['stage'] = Variable<String>(stage);
    return map;
  }

  SegmentsCompanion toCompanion(bool nullToAbsent) {
    return SegmentsCompanion(
      id: Value(id),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      stage: Value(stage),
    );
  }

  factory Segment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Segment(
      id: serializer.fromJson<int>(json['id']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      stage: serializer.fromJson<String>(json['stage']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'stage': serializer.toJson<String>(stage),
    };
  }

  Segment copyWith({
    int? id,
    int? sortOrder,
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
    Value<DateTime?> completedAt = const Value.absent(),
    String? stage,
  }) => Segment(
    id: id ?? this.id,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    stage: stage ?? this.stage,
  );
  Segment copyWithCompanion(SegmentsCompanion data) {
    return Segment(
      id: data.id.present ? data.id.value : this.id,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      stage: data.stage.present ? data.stage.value : this.stage,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Segment(')
          ..write('id: $id, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('stage: $stage')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, sortOrder, createdAt, updatedAt, completedAt, stage);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Segment &&
          other.id == this.id &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.completedAt == this.completedAt &&
          other.stage == this.stage);
}

class SegmentsCompanion extends UpdateCompanion<Segment> {
  final Value<int> id;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime?> completedAt;
  final Value<String> stage;
  const SegmentsCompanion({
    this.id = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.stage = const Value.absent(),
  });
  SegmentsCompanion.insert({
    this.id = const Value.absent(),
    required int sortOrder,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    required String stage,
  }) : sortOrder = Value(sortOrder),
       stage = Value(stage);
  static Insertable<Segment> custom({
    Expression<int>? id,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? completedAt,
    Expression<String>? stage,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (stage != null) 'stage': stage,
    });
  }

  SegmentsCompanion copyWith({
    Value<int>? id,
    Value<int>? sortOrder,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime?>? completedAt,
    Value<String>? stage,
  }) {
    return SegmentsCompanion(
      id: id ?? this.id,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      completedAt: completedAt ?? this.completedAt,
      stage: stage ?? this.stage,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (stage.present) {
      map['stage'] = Variable<String>(stage.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SegmentsCompanion(')
          ..write('id: $id, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('stage: $stage')
          ..write(')'))
        .toString();
  }
}

class $MeasurementDetailsTable extends MeasurementDetails
    with TableInfo<$MeasurementDetailsTable, MeasurementDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MeasurementDetailsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CommonIngredient?, String>
  ingredientType =
      GeneratedColumn<String>(
        'ingredient_type',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<CommonIngredient?>(
        $MeasurementDetailsTable.$converteringredientTypen,
      );
  @override
  late final GeneratedColumnWithTypeConverter<MeasurementUnit, String>
  measurementType =
      GeneratedColumn<String>(
        'measurement_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<MeasurementUnit>(
        $MeasurementDetailsTable.$convertermeasurementType,
      );
  @override
  late final GeneratedColumnWithTypeConverter<SegmentType, String> segmentType =
      GeneratedColumn<String>(
        'segment_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        clientDefault: () => SegmentType.measurement.name,
      ).withConverter<SegmentType>(
        $MeasurementDetailsTable.$convertersegmentType,
      );
  static const VerificationMeta _segmentMeta = const VerificationMeta(
    'segment',
  );
  @override
  late final GeneratedColumn<int> segment = GeneratedColumn<int>(
    'segment',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES segments (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    value,
    label,
    ingredientType,
    measurementType,
    segmentType,
    segment,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'measurement_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<MeasurementDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('segment')) {
      context.handle(
        _segmentMeta,
        segment.isAcceptableOrUnknown(data['segment']!, _segmentMeta),
      );
    } else if (isInserting) {
      context.missing(_segmentMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MeasurementDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MeasurementDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      ingredientType: $MeasurementDetailsTable.$converteringredientTypen
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}ingredient_type'],
            ),
          ),
      measurementType: $MeasurementDetailsTable.$convertermeasurementType
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}measurement_type'],
            )!,
          ),
      segmentType: $MeasurementDetailsTable.$convertersegmentType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}segment_type'],
        )!,
      ),
      segment: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}segment'],
      )!,
    );
  }

  @override
  $MeasurementDetailsTable createAlias(String alias) {
    return $MeasurementDetailsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<CommonIngredient, String, String>
  $converteringredientType = const EnumNameConverter<CommonIngredient>(
    CommonIngredient.values,
  );
  static JsonTypeConverter2<CommonIngredient?, String?, String?>
  $converteringredientTypen = JsonTypeConverter2.asNullable(
    $converteringredientType,
  );
  static JsonTypeConverter2<MeasurementUnit, String, String>
  $convertermeasurementType = const EnumNameConverter<MeasurementUnit>(
    MeasurementUnit.values,
  );
  static JsonTypeConverter2<SegmentType, String, String> $convertersegmentType =
      const EnumNameConverter<SegmentType>(SegmentType.values);
}

class MeasurementDetail extends DataClass
    implements Insertable<MeasurementDetail> {
  final String id;
  final String value;
  final String label;
  final CommonIngredient? ingredientType;
  final MeasurementUnit measurementType;
  final SegmentType segmentType;
  final int segment;
  const MeasurementDetail({
    required this.id,
    required this.value,
    required this.label,
    this.ingredientType,
    required this.measurementType,
    required this.segmentType,
    required this.segment,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['value'] = Variable<String>(value);
    map['label'] = Variable<String>(label);
    if (!nullToAbsent || ingredientType != null) {
      map['ingredient_type'] = Variable<String>(
        $MeasurementDetailsTable.$converteringredientTypen.toSql(
          ingredientType,
        ),
      );
    }
    {
      map['measurement_type'] = Variable<String>(
        $MeasurementDetailsTable.$convertermeasurementType.toSql(
          measurementType,
        ),
      );
    }
    {
      map['segment_type'] = Variable<String>(
        $MeasurementDetailsTable.$convertersegmentType.toSql(segmentType),
      );
    }
    map['segment'] = Variable<int>(segment);
    return map;
  }

  MeasurementDetailsCompanion toCompanion(bool nullToAbsent) {
    return MeasurementDetailsCompanion(
      id: Value(id),
      value: Value(value),
      label: Value(label),
      ingredientType: ingredientType == null && nullToAbsent
          ? const Value.absent()
          : Value(ingredientType),
      measurementType: Value(measurementType),
      segmentType: Value(segmentType),
      segment: Value(segment),
    );
  }

  factory MeasurementDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MeasurementDetail(
      id: serializer.fromJson<String>(json['id']),
      value: serializer.fromJson<String>(json['value']),
      label: serializer.fromJson<String>(json['label']),
      ingredientType: $MeasurementDetailsTable.$converteringredientTypen
          .fromJson(serializer.fromJson<String?>(json['ingredientType'])),
      measurementType: $MeasurementDetailsTable.$convertermeasurementType
          .fromJson(serializer.fromJson<String>(json['measurementType'])),
      segmentType: $MeasurementDetailsTable.$convertersegmentType.fromJson(
        serializer.fromJson<String>(json['segmentType']),
      ),
      segment: serializer.fromJson<int>(json['segment']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'value': serializer.toJson<String>(value),
      'label': serializer.toJson<String>(label),
      'ingredientType': serializer.toJson<String?>(
        $MeasurementDetailsTable.$converteringredientTypen.toJson(
          ingredientType,
        ),
      ),
      'measurementType': serializer.toJson<String>(
        $MeasurementDetailsTable.$convertermeasurementType.toJson(
          measurementType,
        ),
      ),
      'segmentType': serializer.toJson<String>(
        $MeasurementDetailsTable.$convertersegmentType.toJson(segmentType),
      ),
      'segment': serializer.toJson<int>(segment),
    };
  }

  MeasurementDetail copyWith({
    String? id,
    String? value,
    String? label,
    Value<CommonIngredient?> ingredientType = const Value.absent(),
    MeasurementUnit? measurementType,
    SegmentType? segmentType,
    int? segment,
  }) => MeasurementDetail(
    id: id ?? this.id,
    value: value ?? this.value,
    label: label ?? this.label,
    ingredientType: ingredientType.present
        ? ingredientType.value
        : this.ingredientType,
    measurementType: measurementType ?? this.measurementType,
    segmentType: segmentType ?? this.segmentType,
    segment: segment ?? this.segment,
  );
  MeasurementDetail copyWithCompanion(MeasurementDetailsCompanion data) {
    return MeasurementDetail(
      id: data.id.present ? data.id.value : this.id,
      value: data.value.present ? data.value.value : this.value,
      label: data.label.present ? data.label.value : this.label,
      ingredientType: data.ingredientType.present
          ? data.ingredientType.value
          : this.ingredientType,
      measurementType: data.measurementType.present
          ? data.measurementType.value
          : this.measurementType,
      segmentType: data.segmentType.present
          ? data.segmentType.value
          : this.segmentType,
      segment: data.segment.present ? data.segment.value : this.segment,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MeasurementDetail(')
          ..write('id: $id, ')
          ..write('value: $value, ')
          ..write('label: $label, ')
          ..write('ingredientType: $ingredientType, ')
          ..write('measurementType: $measurementType, ')
          ..write('segmentType: $segmentType, ')
          ..write('segment: $segment')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    value,
    label,
    ingredientType,
    measurementType,
    segmentType,
    segment,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MeasurementDetail &&
          other.id == this.id &&
          other.value == this.value &&
          other.label == this.label &&
          other.ingredientType == this.ingredientType &&
          other.measurementType == this.measurementType &&
          other.segmentType == this.segmentType &&
          other.segment == this.segment);
}

class MeasurementDetailsCompanion extends UpdateCompanion<MeasurementDetail> {
  final Value<String> id;
  final Value<String> value;
  final Value<String> label;
  final Value<CommonIngredient?> ingredientType;
  final Value<MeasurementUnit> measurementType;
  final Value<SegmentType> segmentType;
  final Value<int> segment;
  final Value<int> rowid;
  const MeasurementDetailsCompanion({
    this.id = const Value.absent(),
    this.value = const Value.absent(),
    this.label = const Value.absent(),
    this.ingredientType = const Value.absent(),
    this.measurementType = const Value.absent(),
    this.segmentType = const Value.absent(),
    this.segment = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MeasurementDetailsCompanion.insert({
    this.id = const Value.absent(),
    required String value,
    required String label,
    this.ingredientType = const Value.absent(),
    required MeasurementUnit measurementType,
    this.segmentType = const Value.absent(),
    required int segment,
    this.rowid = const Value.absent(),
  }) : value = Value(value),
       label = Value(label),
       measurementType = Value(measurementType),
       segment = Value(segment);
  static Insertable<MeasurementDetail> custom({
    Expression<String>? id,
    Expression<String>? value,
    Expression<String>? label,
    Expression<String>? ingredientType,
    Expression<String>? measurementType,
    Expression<String>? segmentType,
    Expression<int>? segment,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (value != null) 'value': value,
      if (label != null) 'label': label,
      if (ingredientType != null) 'ingredient_type': ingredientType,
      if (measurementType != null) 'measurement_type': measurementType,
      if (segmentType != null) 'segment_type': segmentType,
      if (segment != null) 'segment': segment,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MeasurementDetailsCompanion copyWith({
    Value<String>? id,
    Value<String>? value,
    Value<String>? label,
    Value<CommonIngredient?>? ingredientType,
    Value<MeasurementUnit>? measurementType,
    Value<SegmentType>? segmentType,
    Value<int>? segment,
    Value<int>? rowid,
  }) {
    return MeasurementDetailsCompanion(
      id: id ?? this.id,
      value: value ?? this.value,
      label: label ?? this.label,
      ingredientType: ingredientType ?? this.ingredientType,
      measurementType: measurementType ?? this.measurementType,
      segmentType: segmentType ?? this.segmentType,
      segment: segment ?? this.segment,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (ingredientType.present) {
      map['ingredient_type'] = Variable<String>(
        $MeasurementDetailsTable.$converteringredientTypen.toSql(
          ingredientType.value,
        ),
      );
    }
    if (measurementType.present) {
      map['measurement_type'] = Variable<String>(
        $MeasurementDetailsTable.$convertermeasurementType.toSql(
          measurementType.value,
        ),
      );
    }
    if (segmentType.present) {
      map['segment_type'] = Variable<String>(
        $MeasurementDetailsTable.$convertersegmentType.toSql(segmentType.value),
      );
    }
    if (segment.present) {
      map['segment'] = Variable<int>(segment.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MeasurementDetailsCompanion(')
          ..write('id: $id, ')
          ..write('value: $value, ')
          ..write('label: $label, ')
          ..write('ingredientType: $ingredientType, ')
          ..write('measurementType: $measurementType, ')
          ..write('segmentType: $segmentType, ')
          ..write('segment: $segment, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TimerDetailsTable extends TimerDetails
    with TableInfo<$TimerDetailsTable, TimerDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TimerDetailsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SegmentType, String> segmentType =
      GeneratedColumn<String>(
        'segment_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        clientDefault: () => SegmentType.timer.name,
      ).withConverter<SegmentType>($TimerDetailsTable.$convertersegmentType);
  static const VerificationMeta _segmentMeta = const VerificationMeta(
    'segment',
  );
  @override
  late final GeneratedColumn<int> segment = GeneratedColumn<int>(
    'segment',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES segments (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    value,
    label,
    segmentType,
    segment,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'timer_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<TimerDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('segment')) {
      context.handle(
        _segmentMeta,
        segment.isAcceptableOrUnknown(data['segment']!, _segmentMeta),
      );
    } else if (isInserting) {
      context.missing(_segmentMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TimerDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TimerDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      segmentType: $TimerDetailsTable.$convertersegmentType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}segment_type'],
        )!,
      ),
      segment: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}segment'],
      )!,
    );
  }

  @override
  $TimerDetailsTable createAlias(String alias) {
    return $TimerDetailsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SegmentType, String, String> $convertersegmentType =
      const EnumNameConverter<SegmentType>(SegmentType.values);
}

class TimerDetail extends DataClass implements Insertable<TimerDetail> {
  final String id;
  final String value;
  final String label;
  final SegmentType segmentType;
  final int segment;
  const TimerDetail({
    required this.id,
    required this.value,
    required this.label,
    required this.segmentType,
    required this.segment,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['value'] = Variable<String>(value);
    map['label'] = Variable<String>(label);
    {
      map['segment_type'] = Variable<String>(
        $TimerDetailsTable.$convertersegmentType.toSql(segmentType),
      );
    }
    map['segment'] = Variable<int>(segment);
    return map;
  }

  TimerDetailsCompanion toCompanion(bool nullToAbsent) {
    return TimerDetailsCompanion(
      id: Value(id),
      value: Value(value),
      label: Value(label),
      segmentType: Value(segmentType),
      segment: Value(segment),
    );
  }

  factory TimerDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TimerDetail(
      id: serializer.fromJson<String>(json['id']),
      value: serializer.fromJson<String>(json['value']),
      label: serializer.fromJson<String>(json['label']),
      segmentType: $TimerDetailsTable.$convertersegmentType.fromJson(
        serializer.fromJson<String>(json['segmentType']),
      ),
      segment: serializer.fromJson<int>(json['segment']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'value': serializer.toJson<String>(value),
      'label': serializer.toJson<String>(label),
      'segmentType': serializer.toJson<String>(
        $TimerDetailsTable.$convertersegmentType.toJson(segmentType),
      ),
      'segment': serializer.toJson<int>(segment),
    };
  }

  TimerDetail copyWith({
    String? id,
    String? value,
    String? label,
    SegmentType? segmentType,
    int? segment,
  }) => TimerDetail(
    id: id ?? this.id,
    value: value ?? this.value,
    label: label ?? this.label,
    segmentType: segmentType ?? this.segmentType,
    segment: segment ?? this.segment,
  );
  TimerDetail copyWithCompanion(TimerDetailsCompanion data) {
    return TimerDetail(
      id: data.id.present ? data.id.value : this.id,
      value: data.value.present ? data.value.value : this.value,
      label: data.label.present ? data.label.value : this.label,
      segmentType: data.segmentType.present
          ? data.segmentType.value
          : this.segmentType,
      segment: data.segment.present ? data.segment.value : this.segment,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TimerDetail(')
          ..write('id: $id, ')
          ..write('value: $value, ')
          ..write('label: $label, ')
          ..write('segmentType: $segmentType, ')
          ..write('segment: $segment')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, value, label, segmentType, segment);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TimerDetail &&
          other.id == this.id &&
          other.value == this.value &&
          other.label == this.label &&
          other.segmentType == this.segmentType &&
          other.segment == this.segment);
}

class TimerDetailsCompanion extends UpdateCompanion<TimerDetail> {
  final Value<String> id;
  final Value<String> value;
  final Value<String> label;
  final Value<SegmentType> segmentType;
  final Value<int> segment;
  final Value<int> rowid;
  const TimerDetailsCompanion({
    this.id = const Value.absent(),
    this.value = const Value.absent(),
    this.label = const Value.absent(),
    this.segmentType = const Value.absent(),
    this.segment = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TimerDetailsCompanion.insert({
    this.id = const Value.absent(),
    required String value,
    required String label,
    this.segmentType = const Value.absent(),
    required int segment,
    this.rowid = const Value.absent(),
  }) : value = Value(value),
       label = Value(label),
       segment = Value(segment);
  static Insertable<TimerDetail> custom({
    Expression<String>? id,
    Expression<String>? value,
    Expression<String>? label,
    Expression<String>? segmentType,
    Expression<int>? segment,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (value != null) 'value': value,
      if (label != null) 'label': label,
      if (segmentType != null) 'segment_type': segmentType,
      if (segment != null) 'segment': segment,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TimerDetailsCompanion copyWith({
    Value<String>? id,
    Value<String>? value,
    Value<String>? label,
    Value<SegmentType>? segmentType,
    Value<int>? segment,
    Value<int>? rowid,
  }) {
    return TimerDetailsCompanion(
      id: id ?? this.id,
      value: value ?? this.value,
      label: label ?? this.label,
      segmentType: segmentType ?? this.segmentType,
      segment: segment ?? this.segment,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (segmentType.present) {
      map['segment_type'] = Variable<String>(
        $TimerDetailsTable.$convertersegmentType.toSql(segmentType.value),
      );
    }
    if (segment.present) {
      map['segment'] = Variable<int>(segment.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TimerDetailsCompanion(')
          ..write('id: $id, ')
          ..write('value: $value, ')
          ..write('label: $label, ')
          ..write('segmentType: $segmentType, ')
          ..write('segment: $segment, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NoteDetailsTable extends NoteDetails
    with TableInfo<$NoteDetailsTable, NoteDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NoteDetailsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SegmentType, String> segmentType =
      GeneratedColumn<String>(
        'segment_type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        clientDefault: () => SegmentType.note.name,
      ).withConverter<SegmentType>($NoteDetailsTable.$convertersegmentType);
  static const VerificationMeta _segmentMeta = const VerificationMeta(
    'segment',
  );
  @override
  late final GeneratedColumn<int> segment = GeneratedColumn<int>(
    'segment',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES segments (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    value,
    label,
    segmentType,
    segment,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'note_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<NoteDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('segment')) {
      context.handle(
        _segmentMeta,
        segment.isAcceptableOrUnknown(data['segment']!, _segmentMeta),
      );
    } else if (isInserting) {
      context.missing(_segmentMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NoteDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NoteDetail(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      segmentType: $NoteDetailsTable.$convertersegmentType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}segment_type'],
        )!,
      ),
      segment: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}segment'],
      )!,
    );
  }

  @override
  $NoteDetailsTable createAlias(String alias) {
    return $NoteDetailsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SegmentType, String, String> $convertersegmentType =
      const EnumNameConverter<SegmentType>(SegmentType.values);
}

class NoteDetail extends DataClass implements Insertable<NoteDetail> {
  final String id;
  final String value;
  final String label;
  final SegmentType segmentType;
  final int segment;
  const NoteDetail({
    required this.id,
    required this.value,
    required this.label,
    required this.segmentType,
    required this.segment,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['value'] = Variable<String>(value);
    map['label'] = Variable<String>(label);
    {
      map['segment_type'] = Variable<String>(
        $NoteDetailsTable.$convertersegmentType.toSql(segmentType),
      );
    }
    map['segment'] = Variable<int>(segment);
    return map;
  }

  NoteDetailsCompanion toCompanion(bool nullToAbsent) {
    return NoteDetailsCompanion(
      id: Value(id),
      value: Value(value),
      label: Value(label),
      segmentType: Value(segmentType),
      segment: Value(segment),
    );
  }

  factory NoteDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NoteDetail(
      id: serializer.fromJson<String>(json['id']),
      value: serializer.fromJson<String>(json['value']),
      label: serializer.fromJson<String>(json['label']),
      segmentType: $NoteDetailsTable.$convertersegmentType.fromJson(
        serializer.fromJson<String>(json['segmentType']),
      ),
      segment: serializer.fromJson<int>(json['segment']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'value': serializer.toJson<String>(value),
      'label': serializer.toJson<String>(label),
      'segmentType': serializer.toJson<String>(
        $NoteDetailsTable.$convertersegmentType.toJson(segmentType),
      ),
      'segment': serializer.toJson<int>(segment),
    };
  }

  NoteDetail copyWith({
    String? id,
    String? value,
    String? label,
    SegmentType? segmentType,
    int? segment,
  }) => NoteDetail(
    id: id ?? this.id,
    value: value ?? this.value,
    label: label ?? this.label,
    segmentType: segmentType ?? this.segmentType,
    segment: segment ?? this.segment,
  );
  NoteDetail copyWithCompanion(NoteDetailsCompanion data) {
    return NoteDetail(
      id: data.id.present ? data.id.value : this.id,
      value: data.value.present ? data.value.value : this.value,
      label: data.label.present ? data.label.value : this.label,
      segmentType: data.segmentType.present
          ? data.segmentType.value
          : this.segmentType,
      segment: data.segment.present ? data.segment.value : this.segment,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NoteDetail(')
          ..write('id: $id, ')
          ..write('value: $value, ')
          ..write('label: $label, ')
          ..write('segmentType: $segmentType, ')
          ..write('segment: $segment')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, value, label, segmentType, segment);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NoteDetail &&
          other.id == this.id &&
          other.value == this.value &&
          other.label == this.label &&
          other.segmentType == this.segmentType &&
          other.segment == this.segment);
}

class NoteDetailsCompanion extends UpdateCompanion<NoteDetail> {
  final Value<String> id;
  final Value<String> value;
  final Value<String> label;
  final Value<SegmentType> segmentType;
  final Value<int> segment;
  final Value<int> rowid;
  const NoteDetailsCompanion({
    this.id = const Value.absent(),
    this.value = const Value.absent(),
    this.label = const Value.absent(),
    this.segmentType = const Value.absent(),
    this.segment = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NoteDetailsCompanion.insert({
    this.id = const Value.absent(),
    required String value,
    required String label,
    this.segmentType = const Value.absent(),
    required int segment,
    this.rowid = const Value.absent(),
  }) : value = Value(value),
       label = Value(label),
       segment = Value(segment);
  static Insertable<NoteDetail> custom({
    Expression<String>? id,
    Expression<String>? value,
    Expression<String>? label,
    Expression<String>? segmentType,
    Expression<int>? segment,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (value != null) 'value': value,
      if (label != null) 'label': label,
      if (segmentType != null) 'segment_type': segmentType,
      if (segment != null) 'segment': segment,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NoteDetailsCompanion copyWith({
    Value<String>? id,
    Value<String>? value,
    Value<String>? label,
    Value<SegmentType>? segmentType,
    Value<int>? segment,
    Value<int>? rowid,
  }) {
    return NoteDetailsCompanion(
      id: id ?? this.id,
      value: value ?? this.value,
      label: label ?? this.label,
      segmentType: segmentType ?? this.segmentType,
      segment: segment ?? this.segment,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (segmentType.present) {
      map['segment_type'] = Variable<String>(
        $NoteDetailsTable.$convertersegmentType.toSql(segmentType.value),
      );
    }
    if (segment.present) {
      map['segment'] = Variable<int>(segment.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NoteDetailsCompanion(')
          ..write('id: $id, ')
          ..write('value: $value, ')
          ..write('label: $label, ')
          ..write('segmentType: $segmentType, ')
          ..write('segment: $segment, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SessionReviewsTable extends SessionReviews
    with TableInfo<$SessionReviewsTable, SessionReview> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionReviewsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _overallRatingMeta = const VerificationMeta(
    'overallRating',
  );
  @override
  late final GeneratedColumn<int> overallRating = GeneratedColumn<int>(
    'overall_rating',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aspectRatingMeta = const VerificationMeta(
    'aspectRating',
  );
  @override
  late final GeneratedColumn<String> aspectRating = GeneratedColumn<String>(
    'aspect_rating',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _tagsMeta = const VerificationMeta('tags');
  @override
  late final GeneratedColumn<String> tags = GeneratedColumn<String>(
    'tags',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sessionMeta = const VerificationMeta(
    'session',
  );
  @override
  late final GeneratedColumn<String> session = GeneratedColumn<String>(
    'session',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES sessions (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    label,
    createdAt,
    updatedAt,
    completedAt,
    overallRating,
    aspectRating,
    tags,
    notes,
    session,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'session_reviews';
  @override
  VerificationContext validateIntegrity(
    Insertable<SessionReview> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('overall_rating')) {
      context.handle(
        _overallRatingMeta,
        overallRating.isAcceptableOrUnknown(
          data['overall_rating']!,
          _overallRatingMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_overallRatingMeta);
    }
    if (data.containsKey('aspect_rating')) {
      context.handle(
        _aspectRatingMeta,
        aspectRating.isAcceptableOrUnknown(
          data['aspect_rating']!,
          _aspectRatingMeta,
        ),
      );
    }
    if (data.containsKey('tags')) {
      context.handle(
        _tagsMeta,
        tags.isAcceptableOrUnknown(data['tags']!, _tagsMeta),
      );
    } else if (isInserting) {
      context.missing(_tagsMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('session')) {
      context.handle(
        _sessionMeta,
        session.isAcceptableOrUnknown(data['session']!, _sessionMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SessionReview map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessionReview(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      overallRating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}overall_rating'],
      )!,
      aspectRating: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}aspect_rating'],
      )!,
      tags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      session: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session'],
      )!,
    );
  }

  @override
  $SessionReviewsTable createAlias(String alias) {
    return $SessionReviewsTable(attachedDatabase, alias);
  }
}

class SessionReview extends DataClass implements Insertable<SessionReview> {
  final String id;
  final String label;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? completedAt;
  final int overallRating;
  final String aspectRating;
  final String tags;
  final String? notes;
  final String session;
  const SessionReview({
    required this.id,
    required this.label,
    required this.createdAt,
    this.updatedAt,
    this.completedAt,
    required this.overallRating,
    required this.aspectRating,
    required this.tags,
    this.notes,
    required this.session,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['label'] = Variable<String>(label);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['overall_rating'] = Variable<int>(overallRating);
    map['aspect_rating'] = Variable<String>(aspectRating);
    map['tags'] = Variable<String>(tags);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['session'] = Variable<String>(session);
    return map;
  }

  SessionReviewsCompanion toCompanion(bool nullToAbsent) {
    return SessionReviewsCompanion(
      id: Value(id),
      label: Value(label),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      overallRating: Value(overallRating),
      aspectRating: Value(aspectRating),
      tags: Value(tags),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      session: Value(session),
    );
  }

  factory SessionReview.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessionReview(
      id: serializer.fromJson<String>(json['id']),
      label: serializer.fromJson<String>(json['label']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      overallRating: serializer.fromJson<int>(json['overallRating']),
      aspectRating: serializer.fromJson<String>(json['aspectRating']),
      tags: serializer.fromJson<String>(json['tags']),
      notes: serializer.fromJson<String?>(json['notes']),
      session: serializer.fromJson<String>(json['session']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'label': serializer.toJson<String>(label),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'overallRating': serializer.toJson<int>(overallRating),
      'aspectRating': serializer.toJson<String>(aspectRating),
      'tags': serializer.toJson<String>(tags),
      'notes': serializer.toJson<String?>(notes),
      'session': serializer.toJson<String>(session),
    };
  }

  SessionReview copyWith({
    String? id,
    String? label,
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
    Value<DateTime?> completedAt = const Value.absent(),
    int? overallRating,
    String? aspectRating,
    String? tags,
    Value<String?> notes = const Value.absent(),
    String? session,
  }) => SessionReview(
    id: id ?? this.id,
    label: label ?? this.label,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    overallRating: overallRating ?? this.overallRating,
    aspectRating: aspectRating ?? this.aspectRating,
    tags: tags ?? this.tags,
    notes: notes.present ? notes.value : this.notes,
    session: session ?? this.session,
  );
  SessionReview copyWithCompanion(SessionReviewsCompanion data) {
    return SessionReview(
      id: data.id.present ? data.id.value : this.id,
      label: data.label.present ? data.label.value : this.label,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      overallRating: data.overallRating.present
          ? data.overallRating.value
          : this.overallRating,
      aspectRating: data.aspectRating.present
          ? data.aspectRating.value
          : this.aspectRating,
      tags: data.tags.present ? data.tags.value : this.tags,
      notes: data.notes.present ? data.notes.value : this.notes,
      session: data.session.present ? data.session.value : this.session,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessionReview(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('overallRating: $overallRating, ')
          ..write('aspectRating: $aspectRating, ')
          ..write('tags: $tags, ')
          ..write('notes: $notes, ')
          ..write('session: $session')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    label,
    createdAt,
    updatedAt,
    completedAt,
    overallRating,
    aspectRating,
    tags,
    notes,
    session,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionReview &&
          other.id == this.id &&
          other.label == this.label &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.completedAt == this.completedAt &&
          other.overallRating == this.overallRating &&
          other.aspectRating == this.aspectRating &&
          other.tags == this.tags &&
          other.notes == this.notes &&
          other.session == this.session);
}

class SessionReviewsCompanion extends UpdateCompanion<SessionReview> {
  final Value<String> id;
  final Value<String> label;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime?> completedAt;
  final Value<int> overallRating;
  final Value<String> aspectRating;
  final Value<String> tags;
  final Value<String?> notes;
  final Value<String> session;
  final Value<int> rowid;
  const SessionReviewsCompanion({
    this.id = const Value.absent(),
    this.label = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.overallRating = const Value.absent(),
    this.aspectRating = const Value.absent(),
    this.tags = const Value.absent(),
    this.notes = const Value.absent(),
    this.session = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessionReviewsCompanion.insert({
    this.id = const Value.absent(),
    required String label,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    required int overallRating,
    this.aspectRating = const Value.absent(),
    required String tags,
    this.notes = const Value.absent(),
    required String session,
    this.rowid = const Value.absent(),
  }) : label = Value(label),
       overallRating = Value(overallRating),
       tags = Value(tags),
       session = Value(session);
  static Insertable<SessionReview> custom({
    Expression<String>? id,
    Expression<String>? label,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? completedAt,
    Expression<int>? overallRating,
    Expression<String>? aspectRating,
    Expression<String>? tags,
    Expression<String>? notes,
    Expression<String>? session,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (label != null) 'label': label,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (overallRating != null) 'overall_rating': overallRating,
      if (aspectRating != null) 'aspect_rating': aspectRating,
      if (tags != null) 'tags': tags,
      if (notes != null) 'notes': notes,
      if (session != null) 'session': session,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessionReviewsCompanion copyWith({
    Value<String>? id,
    Value<String>? label,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime?>? completedAt,
    Value<int>? overallRating,
    Value<String>? aspectRating,
    Value<String>? tags,
    Value<String?>? notes,
    Value<String>? session,
    Value<int>? rowid,
  }) {
    return SessionReviewsCompanion(
      id: id ?? this.id,
      label: label ?? this.label,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      completedAt: completedAt ?? this.completedAt,
      overallRating: overallRating ?? this.overallRating,
      aspectRating: aspectRating ?? this.aspectRating,
      tags: tags ?? this.tags,
      notes: notes ?? this.notes,
      session: session ?? this.session,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (overallRating.present) {
      map['overall_rating'] = Variable<int>(overallRating.value);
    }
    if (aspectRating.present) {
      map['aspect_rating'] = Variable<String>(aspectRating.value);
    }
    if (tags.present) {
      map['tags'] = Variable<String>(tags.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (session.present) {
      map['session'] = Variable<String>(session.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionReviewsCompanion(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('overallRating: $overallRating, ')
          ..write('aspectRating: $aspectRating, ')
          ..write('tags: $tags, ')
          ..write('notes: $notes, ')
          ..write('session: $session, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SessionEventsTable extends SessionEvents
    with TableInfo<$SessionEventsTable, SessionEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _sessionMeta = const VerificationMeta(
    'session',
  );
  @override
  late final GeneratedColumn<String> session = GeneratedColumn<String>(
    'session',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sessions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _stageIdMeta = const VerificationMeta(
    'stageId',
  );
  @override
  late final GeneratedColumn<String> stageId = GeneratedColumn<String>(
    'stage_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SessionEventType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<SessionEventType>($SessionEventsTable.$convertertype);
  static const VerificationMeta _metadataMeta = const VerificationMeta(
    'metadata',
  );
  @override
  late final GeneratedColumn<String> metadata = GeneratedColumn<String>(
    'metadata',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    session,
    stageId,
    timestamp,
    type,
    metadata,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'session_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<SessionEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session')) {
      context.handle(
        _sessionMeta,
        session.isAcceptableOrUnknown(data['session']!, _sessionMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionMeta);
    }
    if (data.containsKey('stage_id')) {
      context.handle(
        _stageIdMeta,
        stageId.isAcceptableOrUnknown(data['stage_id']!, _stageIdMeta),
      );
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    }
    if (data.containsKey('metadata')) {
      context.handle(
        _metadataMeta,
        metadata.isAcceptableOrUnknown(data['metadata']!, _metadataMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SessionEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessionEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      session: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session'],
      )!,
      stageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stage_id'],
      ),
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
      type: $SessionEventsTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
      metadata: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metadata'],
      )!,
    );
  }

  @override
  $SessionEventsTable createAlias(String alias) {
    return $SessionEventsTable(attachedDatabase, alias);
  }

  static TypeConverter<SessionEventType, String> $convertertype =
      const EnumConverter(SessionEventType.values);
}

class SessionEvent extends DataClass implements Insertable<SessionEvent> {
  final String id;
  final String session;
  final String? stageId;
  final DateTime timestamp;
  final SessionEventType type;
  final String metadata;
  const SessionEvent({
    required this.id,
    required this.session,
    this.stageId,
    required this.timestamp,
    required this.type,
    required this.metadata,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session'] = Variable<String>(session);
    if (!nullToAbsent || stageId != null) {
      map['stage_id'] = Variable<String>(stageId);
    }
    map['timestamp'] = Variable<DateTime>(timestamp);
    {
      map['type'] = Variable<String>(
        $SessionEventsTable.$convertertype.toSql(type),
      );
    }
    map['metadata'] = Variable<String>(metadata);
    return map;
  }

  SessionEventsCompanion toCompanion(bool nullToAbsent) {
    return SessionEventsCompanion(
      id: Value(id),
      session: Value(session),
      stageId: stageId == null && nullToAbsent
          ? const Value.absent()
          : Value(stageId),
      timestamp: Value(timestamp),
      type: Value(type),
      metadata: Value(metadata),
    );
  }

  factory SessionEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessionEvent(
      id: serializer.fromJson<String>(json['id']),
      session: serializer.fromJson<String>(json['session']),
      stageId: serializer.fromJson<String?>(json['stageId']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
      type: serializer.fromJson<SessionEventType>(json['type']),
      metadata: serializer.fromJson<String>(json['metadata']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'session': serializer.toJson<String>(session),
      'stageId': serializer.toJson<String?>(stageId),
      'timestamp': serializer.toJson<DateTime>(timestamp),
      'type': serializer.toJson<SessionEventType>(type),
      'metadata': serializer.toJson<String>(metadata),
    };
  }

  SessionEvent copyWith({
    String? id,
    String? session,
    Value<String?> stageId = const Value.absent(),
    DateTime? timestamp,
    SessionEventType? type,
    String? metadata,
  }) => SessionEvent(
    id: id ?? this.id,
    session: session ?? this.session,
    stageId: stageId.present ? stageId.value : this.stageId,
    timestamp: timestamp ?? this.timestamp,
    type: type ?? this.type,
    metadata: metadata ?? this.metadata,
  );
  SessionEvent copyWithCompanion(SessionEventsCompanion data) {
    return SessionEvent(
      id: data.id.present ? data.id.value : this.id,
      session: data.session.present ? data.session.value : this.session,
      stageId: data.stageId.present ? data.stageId.value : this.stageId,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
      type: data.type.present ? data.type.value : this.type,
      metadata: data.metadata.present ? data.metadata.value : this.metadata,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessionEvent(')
          ..write('id: $id, ')
          ..write('session: $session, ')
          ..write('stageId: $stageId, ')
          ..write('timestamp: $timestamp, ')
          ..write('type: $type, ')
          ..write('metadata: $metadata')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, session, stageId, timestamp, type, metadata);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionEvent &&
          other.id == this.id &&
          other.session == this.session &&
          other.stageId == this.stageId &&
          other.timestamp == this.timestamp &&
          other.type == this.type &&
          other.metadata == this.metadata);
}

class SessionEventsCompanion extends UpdateCompanion<SessionEvent> {
  final Value<String> id;
  final Value<String> session;
  final Value<String?> stageId;
  final Value<DateTime> timestamp;
  final Value<SessionEventType> type;
  final Value<String> metadata;
  final Value<int> rowid;
  const SessionEventsCompanion({
    this.id = const Value.absent(),
    this.session = const Value.absent(),
    this.stageId = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.type = const Value.absent(),
    this.metadata = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessionEventsCompanion.insert({
    this.id = const Value.absent(),
    required String session,
    this.stageId = const Value.absent(),
    this.timestamp = const Value.absent(),
    required SessionEventType type,
    this.metadata = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : session = Value(session),
       type = Value(type);
  static Insertable<SessionEvent> custom({
    Expression<String>? id,
    Expression<String>? session,
    Expression<String>? stageId,
    Expression<DateTime>? timestamp,
    Expression<String>? type,
    Expression<String>? metadata,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (session != null) 'session': session,
      if (stageId != null) 'stage_id': stageId,
      if (timestamp != null) 'timestamp': timestamp,
      if (type != null) 'type': type,
      if (metadata != null) 'metadata': metadata,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessionEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? session,
    Value<String?>? stageId,
    Value<DateTime>? timestamp,
    Value<SessionEventType>? type,
    Value<String>? metadata,
    Value<int>? rowid,
  }) {
    return SessionEventsCompanion(
      id: id ?? this.id,
      session: session ?? this.session,
      stageId: stageId ?? this.stageId,
      timestamp: timestamp ?? this.timestamp,
      type: type ?? this.type,
      metadata: metadata ?? this.metadata,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (session.present) {
      map['session'] = Variable<String>(session.value);
    }
    if (stageId.present) {
      map['stage_id'] = Variable<String>(stageId.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $SessionEventsTable.$convertertype.toSql(type.value),
      );
    }
    if (metadata.present) {
      map['metadata'] = Variable<String>(metadata.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionEventsCompanion(')
          ..write('id: $id, ')
          ..write('session: $session, ')
          ..write('stageId: $stageId, ')
          ..write('timestamp: $timestamp, ')
          ..write('type: $type, ')
          ..write('metadata: $metadata, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$Database extends GeneratedDatabase {
  _$Database(QueryExecutor e) : super(e);
  $DatabaseManager get managers => $DatabaseManager(this);
  late final $TemplatesTable templates = $TemplatesTable(this);
  late final $TemplateStagesTable templateStages = $TemplateStagesTable(this);
  late final $SessionsTable sessions = $SessionsTable(this);
  late final $SessionStagesTable sessionStages = $SessionStagesTable(this);
  late final $SegmentsTable segments = $SegmentsTable(this);
  late final $MeasurementDetailsTable measurementDetails =
      $MeasurementDetailsTable(this);
  late final $TimerDetailsTable timerDetails = $TimerDetailsTable(this);
  late final $NoteDetailsTable noteDetails = $NoteDetailsTable(this);
  late final $SessionReviewsTable sessionReviews = $SessionReviewsTable(this);
  late final $SessionEventsTable sessionEvents = $SessionEventsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    templates,
    templateStages,
    sessions,
    sessionStages,
    segments,
    measurementDetails,
    timerDetails,
    noteDetails,
    sessionReviews,
    sessionEvents,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('session_stages', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'template_stages',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('session_stages', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'session_stages',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('segments', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'segments',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('measurement_details', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'segments',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('timer_details', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'segments',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('note_details', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('session_reviews', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('session_events', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$TemplatesTableCreateCompanionBuilder =
    TemplatesCompanion Function({
      Value<String> id,
      required String label,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> completedAt,
      required bool supportsTimers,
      Value<Set<CommonIngredient>?> ingredientsJson,
      Value<Set<MeasurementUnit>?> measurementsJson,
      Value<String> reviewTags,
      Value<String> ratingCategories,
      Value<int> rowid,
    });
typedef $$TemplatesTableUpdateCompanionBuilder =
    TemplatesCompanion Function({
      Value<String> id,
      Value<String> label,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> completedAt,
      Value<bool> supportsTimers,
      Value<Set<CommonIngredient>?> ingredientsJson,
      Value<Set<MeasurementUnit>?> measurementsJson,
      Value<String> reviewTags,
      Value<String> ratingCategories,
      Value<int> rowid,
    });

final class $$TemplatesTableReferences
    extends BaseReferences<_$Database, $TemplatesTable, Template> {
  $$TemplatesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TemplateStagesTable, List<TemplateStage>>
  _templateStagesRefsTable(_$Database db) => MultiTypedResultKey.fromTable(
    db.templateStages,
    aliasName: $_aliasNameGenerator(
      db.templates.id,
      db.templateStages.template,
    ),
  );

  $$TemplateStagesTableProcessedTableManager get templateStagesRefs {
    final manager = $$TemplateStagesTableTableManager(
      $_db,
      $_db.templateStages,
    ).filter((f) => f.template.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_templateStagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SessionsTable, List<Session>> _sessionsRefsTable(
    _$Database db,
  ) => MultiTypedResultKey.fromTable(
    db.sessions,
    aliasName: $_aliasNameGenerator(db.templates.id, db.sessions.template),
  );

  $$SessionsTableProcessedTableManager get sessionsRefs {
    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.template.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TemplatesTableFilterComposer
    extends Composer<_$Database, $TemplatesTable> {
  $$TemplatesTableFilterComposer({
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

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get supportsTimers => $composableBuilder(
    column: $table.supportsTimers,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Set<CommonIngredient>?,
    Set<CommonIngredient>,
    String
  >
  get ingredientsJson => $composableBuilder(
    column: $table.ingredientsJson,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Set<MeasurementUnit>?,
    Set<MeasurementUnit>,
    String
  >
  get measurementsJson => $composableBuilder(
    column: $table.measurementsJson,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get reviewTags => $composableBuilder(
    column: $table.reviewTags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ratingCategories => $composableBuilder(
    column: $table.ratingCategories,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> templateStagesRefs(
    Expression<bool> Function($$TemplateStagesTableFilterComposer f) f,
  ) {
    final $$TemplateStagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.templateStages,
      getReferencedColumn: (t) => t.template,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplateStagesTableFilterComposer(
            $db: $db,
            $table: $db.templateStages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> sessionsRefs(
    Expression<bool> Function($$SessionsTableFilterComposer f) f,
  ) {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.template,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TemplatesTableOrderingComposer
    extends Composer<_$Database, $TemplatesTable> {
  $$TemplatesTableOrderingComposer({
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

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get supportsTimers => $composableBuilder(
    column: $table.supportsTimers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ingredientsJson => $composableBuilder(
    column: $table.ingredientsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get measurementsJson => $composableBuilder(
    column: $table.measurementsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reviewTags => $composableBuilder(
    column: $table.reviewTags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ratingCategories => $composableBuilder(
    column: $table.ratingCategories,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TemplatesTableAnnotationComposer
    extends Composer<_$Database, $TemplatesTable> {
  $$TemplatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get supportsTimers => $composableBuilder(
    column: $table.supportsTimers,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Set<CommonIngredient>?, String>
  get ingredientsJson => $composableBuilder(
    column: $table.ingredientsJson,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Set<MeasurementUnit>?, String>
  get measurementsJson => $composableBuilder(
    column: $table.measurementsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reviewTags => $composableBuilder(
    column: $table.reviewTags,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ratingCategories => $composableBuilder(
    column: $table.ratingCategories,
    builder: (column) => column,
  );

  Expression<T> templateStagesRefs<T extends Object>(
    Expression<T> Function($$TemplateStagesTableAnnotationComposer a) f,
  ) {
    final $$TemplateStagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.templateStages,
      getReferencedColumn: (t) => t.template,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplateStagesTableAnnotationComposer(
            $db: $db,
            $table: $db.templateStages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> sessionsRefs<T extends Object>(
    Expression<T> Function($$SessionsTableAnnotationComposer a) f,
  ) {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.template,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TemplatesTableTableManager
    extends
        RootTableManager<
          _$Database,
          $TemplatesTable,
          Template,
          $$TemplatesTableFilterComposer,
          $$TemplatesTableOrderingComposer,
          $$TemplatesTableAnnotationComposer,
          $$TemplatesTableCreateCompanionBuilder,
          $$TemplatesTableUpdateCompanionBuilder,
          (Template, $$TemplatesTableReferences),
          Template,
          PrefetchHooks Function({bool templateStagesRefs, bool sessionsRefs})
        > {
  $$TemplatesTableTableManager(_$Database db, $TemplatesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TemplatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TemplatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TemplatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<bool> supportsTimers = const Value.absent(),
                Value<Set<CommonIngredient>?> ingredientsJson =
                    const Value.absent(),
                Value<Set<MeasurementUnit>?> measurementsJson =
                    const Value.absent(),
                Value<String> reviewTags = const Value.absent(),
                Value<String> ratingCategories = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TemplatesCompanion(
                id: id,
                label: label,
                createdAt: createdAt,
                updatedAt: updatedAt,
                completedAt: completedAt,
                supportsTimers: supportsTimers,
                ingredientsJson: ingredientsJson,
                measurementsJson: measurementsJson,
                reviewTags: reviewTags,
                ratingCategories: ratingCategories,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String label,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                required bool supportsTimers,
                Value<Set<CommonIngredient>?> ingredientsJson =
                    const Value.absent(),
                Value<Set<MeasurementUnit>?> measurementsJson =
                    const Value.absent(),
                Value<String> reviewTags = const Value.absent(),
                Value<String> ratingCategories = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TemplatesCompanion.insert(
                id: id,
                label: label,
                createdAt: createdAt,
                updatedAt: updatedAt,
                completedAt: completedAt,
                supportsTimers: supportsTimers,
                ingredientsJson: ingredientsJson,
                measurementsJson: measurementsJson,
                reviewTags: reviewTags,
                ratingCategories: ratingCategories,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TemplatesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({templateStagesRefs = false, sessionsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (templateStagesRefs) db.templateStages,
                    if (sessionsRefs) db.sessions,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (templateStagesRefs)
                        await $_getPrefetchedData<
                          Template,
                          $TemplatesTable,
                          TemplateStage
                        >(
                          currentTable: table,
                          referencedTable: $$TemplatesTableReferences
                              ._templateStagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TemplatesTableReferences(
                                db,
                                table,
                                p0,
                              ).templateStagesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.template == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (sessionsRefs)
                        await $_getPrefetchedData<
                          Template,
                          $TemplatesTable,
                          Session
                        >(
                          currentTable: table,
                          referencedTable: $$TemplatesTableReferences
                              ._sessionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TemplatesTableReferences(
                                db,
                                table,
                                p0,
                              ).sessionsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.template == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TemplatesTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $TemplatesTable,
      Template,
      $$TemplatesTableFilterComposer,
      $$TemplatesTableOrderingComposer,
      $$TemplatesTableAnnotationComposer,
      $$TemplatesTableCreateCompanionBuilder,
      $$TemplatesTableUpdateCompanionBuilder,
      (Template, $$TemplatesTableReferences),
      Template,
      PrefetchHooks Function({bool templateStagesRefs, bool sessionsRefs})
    >;
typedef $$TemplateStagesTableCreateCompanionBuilder =
    TemplateStagesCompanion Function({
      Value<String> id,
      required String label,
      Value<Set<Duration>?> timerDurations,
      required String template,
      required int order,
      Value<int> rowid,
    });
typedef $$TemplateStagesTableUpdateCompanionBuilder =
    TemplateStagesCompanion Function({
      Value<String> id,
      Value<String> label,
      Value<Set<Duration>?> timerDurations,
      Value<String> template,
      Value<int> order,
      Value<int> rowid,
    });

final class $$TemplateStagesTableReferences
    extends BaseReferences<_$Database, $TemplateStagesTable, TemplateStage> {
  $$TemplateStagesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TemplatesTable _templateTable(_$Database db) =>
      db.templates.createAlias(
        $_aliasNameGenerator(db.templateStages.template, db.templates.id),
      );

  $$TemplatesTableProcessedTableManager get template {
    final $_column = $_itemColumn<String>('template')!;

    final manager = $$TemplatesTableTableManager(
      $_db,
      $_db.templates,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_templateTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SessionStagesTable, List<SessionStage>>
  _sessionStagesRefsTable(_$Database db) => MultiTypedResultKey.fromTable(
    db.sessionStages,
    aliasName: $_aliasNameGenerator(
      db.templateStages.id,
      db.sessionStages.templateStage,
    ),
  );

  $$SessionStagesTableProcessedTableManager get sessionStagesRefs {
    final manager = $$SessionStagesTableTableManager(
      $_db,
      $_db.sessionStages,
    ).filter((f) => f.templateStage.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessionStagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TemplateStagesTableFilterComposer
    extends Composer<_$Database, $TemplateStagesTable> {
  $$TemplateStagesTableFilterComposer({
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

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Set<Duration>?, Set<Duration>, String>
  get timerDurations => $composableBuilder(
    column: $table.timerDurations,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get order => $composableBuilder(
    column: $table.order,
    builder: (column) => ColumnFilters(column),
  );

  $$TemplatesTableFilterComposer get template {
    final $$TemplatesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.template,
      referencedTable: $db.templates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplatesTableFilterComposer(
            $db: $db,
            $table: $db.templates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> sessionStagesRefs(
    Expression<bool> Function($$SessionStagesTableFilterComposer f) f,
  ) {
    final $$SessionStagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessionStages,
      getReferencedColumn: (t) => t.templateStage,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionStagesTableFilterComposer(
            $db: $db,
            $table: $db.sessionStages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TemplateStagesTableOrderingComposer
    extends Composer<_$Database, $TemplateStagesTable> {
  $$TemplateStagesTableOrderingComposer({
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

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timerDurations => $composableBuilder(
    column: $table.timerDurations,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get order => $composableBuilder(
    column: $table.order,
    builder: (column) => ColumnOrderings(column),
  );

  $$TemplatesTableOrderingComposer get template {
    final $$TemplatesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.template,
      referencedTable: $db.templates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplatesTableOrderingComposer(
            $db: $db,
            $table: $db.templates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TemplateStagesTableAnnotationComposer
    extends Composer<_$Database, $TemplateStagesTable> {
  $$TemplateStagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Set<Duration>?, String> get timerDurations =>
      $composableBuilder(
        column: $table.timerDurations,
        builder: (column) => column,
      );

  GeneratedColumn<int> get order =>
      $composableBuilder(column: $table.order, builder: (column) => column);

  $$TemplatesTableAnnotationComposer get template {
    final $$TemplatesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.template,
      referencedTable: $db.templates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplatesTableAnnotationComposer(
            $db: $db,
            $table: $db.templates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> sessionStagesRefs<T extends Object>(
    Expression<T> Function($$SessionStagesTableAnnotationComposer a) f,
  ) {
    final $$SessionStagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessionStages,
      getReferencedColumn: (t) => t.templateStage,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionStagesTableAnnotationComposer(
            $db: $db,
            $table: $db.sessionStages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TemplateStagesTableTableManager
    extends
        RootTableManager<
          _$Database,
          $TemplateStagesTable,
          TemplateStage,
          $$TemplateStagesTableFilterComposer,
          $$TemplateStagesTableOrderingComposer,
          $$TemplateStagesTableAnnotationComposer,
          $$TemplateStagesTableCreateCompanionBuilder,
          $$TemplateStagesTableUpdateCompanionBuilder,
          (TemplateStage, $$TemplateStagesTableReferences),
          TemplateStage,
          PrefetchHooks Function({bool template, bool sessionStagesRefs})
        > {
  $$TemplateStagesTableTableManager(_$Database db, $TemplateStagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TemplateStagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TemplateStagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TemplateStagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<Set<Duration>?> timerDurations = const Value.absent(),
                Value<String> template = const Value.absent(),
                Value<int> order = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TemplateStagesCompanion(
                id: id,
                label: label,
                timerDurations: timerDurations,
                template: template,
                order: order,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String label,
                Value<Set<Duration>?> timerDurations = const Value.absent(),
                required String template,
                required int order,
                Value<int> rowid = const Value.absent(),
              }) => TemplateStagesCompanion.insert(
                id: id,
                label: label,
                timerDurations: timerDurations,
                template: template,
                order: order,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TemplateStagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({template = false, sessionStagesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (sessionStagesRefs) db.sessionStages,
                  ],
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
                        if (template) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.template,
                                    referencedTable:
                                        $$TemplateStagesTableReferences
                                            ._templateTable(db),
                                    referencedColumn:
                                        $$TemplateStagesTableReferences
                                            ._templateTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (sessionStagesRefs)
                        await $_getPrefetchedData<
                          TemplateStage,
                          $TemplateStagesTable,
                          SessionStage
                        >(
                          currentTable: table,
                          referencedTable: $$TemplateStagesTableReferences
                              ._sessionStagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TemplateStagesTableReferences(
                                db,
                                table,
                                p0,
                              ).sessionStagesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.templateStage == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TemplateStagesTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $TemplateStagesTable,
      TemplateStage,
      $$TemplateStagesTableFilterComposer,
      $$TemplateStagesTableOrderingComposer,
      $$TemplateStagesTableAnnotationComposer,
      $$TemplateStagesTableCreateCompanionBuilder,
      $$TemplateStagesTableUpdateCompanionBuilder,
      (TemplateStage, $$TemplateStagesTableReferences),
      TemplateStage,
      PrefetchHooks Function({bool template, bool sessionStagesRefs})
    >;
typedef $$SessionsTableCreateCompanionBuilder =
    SessionsCompanion Function({
      Value<String> id,
      required String label,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> completedAt,
      required String template,
      Value<int> rowid,
    });
typedef $$SessionsTableUpdateCompanionBuilder =
    SessionsCompanion Function({
      Value<String> id,
      Value<String> label,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> completedAt,
      Value<String> template,
      Value<int> rowid,
    });

final class $$SessionsTableReferences
    extends BaseReferences<_$Database, $SessionsTable, Session> {
  $$SessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TemplatesTable _templateTable(_$Database db) => db.templates
      .createAlias($_aliasNameGenerator(db.sessions.template, db.templates.id));

  $$TemplatesTableProcessedTableManager get template {
    final $_column = $_itemColumn<String>('template')!;

    final manager = $$TemplatesTableTableManager(
      $_db,
      $_db.templates,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_templateTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SessionStagesTable, List<SessionStage>>
  _sessionStagesRefsTable(_$Database db) => MultiTypedResultKey.fromTable(
    db.sessionStages,
    aliasName: $_aliasNameGenerator(db.sessions.id, db.sessionStages.session),
  );

  $$SessionStagesTableProcessedTableManager get sessionStagesRefs {
    final manager = $$SessionStagesTableTableManager(
      $_db,
      $_db.sessionStages,
    ).filter((f) => f.session.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessionStagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SessionReviewsTable, List<SessionReview>>
  _sessionReviewsRefsTable(_$Database db) => MultiTypedResultKey.fromTable(
    db.sessionReviews,
    aliasName: $_aliasNameGenerator(db.sessions.id, db.sessionReviews.session),
  );

  $$SessionReviewsTableProcessedTableManager get sessionReviewsRefs {
    final manager = $$SessionReviewsTableTableManager(
      $_db,
      $_db.sessionReviews,
    ).filter((f) => f.session.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessionReviewsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SessionEventsTable, List<SessionEvent>>
  _sessionEventsRefsTable(_$Database db) => MultiTypedResultKey.fromTable(
    db.sessionEvents,
    aliasName: $_aliasNameGenerator(db.sessions.id, db.sessionEvents.session),
  );

  $$SessionEventsTableProcessedTableManager get sessionEventsRefs {
    final manager = $$SessionEventsTableTableManager(
      $_db,
      $_db.sessionEvents,
    ).filter((f) => f.session.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sessionEventsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SessionsTableFilterComposer
    extends Composer<_$Database, $SessionsTable> {
  $$SessionsTableFilterComposer({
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

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$TemplatesTableFilterComposer get template {
    final $$TemplatesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.template,
      referencedTable: $db.templates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplatesTableFilterComposer(
            $db: $db,
            $table: $db.templates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> sessionStagesRefs(
    Expression<bool> Function($$SessionStagesTableFilterComposer f) f,
  ) {
    final $$SessionStagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessionStages,
      getReferencedColumn: (t) => t.session,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionStagesTableFilterComposer(
            $db: $db,
            $table: $db.sessionStages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> sessionReviewsRefs(
    Expression<bool> Function($$SessionReviewsTableFilterComposer f) f,
  ) {
    final $$SessionReviewsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessionReviews,
      getReferencedColumn: (t) => t.session,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionReviewsTableFilterComposer(
            $db: $db,
            $table: $db.sessionReviews,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> sessionEventsRefs(
    Expression<bool> Function($$SessionEventsTableFilterComposer f) f,
  ) {
    final $$SessionEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessionEvents,
      getReferencedColumn: (t) => t.session,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionEventsTableFilterComposer(
            $db: $db,
            $table: $db.sessionEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionsTableOrderingComposer
    extends Composer<_$Database, $SessionsTable> {
  $$SessionsTableOrderingComposer({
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

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TemplatesTableOrderingComposer get template {
    final $$TemplatesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.template,
      referencedTable: $db.templates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplatesTableOrderingComposer(
            $db: $db,
            $table: $db.templates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessionsTableAnnotationComposer
    extends Composer<_$Database, $SessionsTable> {
  $$SessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  $$TemplatesTableAnnotationComposer get template {
    final $$TemplatesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.template,
      referencedTable: $db.templates,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplatesTableAnnotationComposer(
            $db: $db,
            $table: $db.templates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> sessionStagesRefs<T extends Object>(
    Expression<T> Function($$SessionStagesTableAnnotationComposer a) f,
  ) {
    final $$SessionStagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessionStages,
      getReferencedColumn: (t) => t.session,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionStagesTableAnnotationComposer(
            $db: $db,
            $table: $db.sessionStages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> sessionReviewsRefs<T extends Object>(
    Expression<T> Function($$SessionReviewsTableAnnotationComposer a) f,
  ) {
    final $$SessionReviewsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessionReviews,
      getReferencedColumn: (t) => t.session,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionReviewsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessionReviews,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> sessionEventsRefs<T extends Object>(
    Expression<T> Function($$SessionEventsTableAnnotationComposer a) f,
  ) {
    final $$SessionEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sessionEvents,
      getReferencedColumn: (t) => t.session,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessionEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionsTableTableManager
    extends
        RootTableManager<
          _$Database,
          $SessionsTable,
          Session,
          $$SessionsTableFilterComposer,
          $$SessionsTableOrderingComposer,
          $$SessionsTableAnnotationComposer,
          $$SessionsTableCreateCompanionBuilder,
          $$SessionsTableUpdateCompanionBuilder,
          (Session, $$SessionsTableReferences),
          Session,
          PrefetchHooks Function({
            bool template,
            bool sessionStagesRefs,
            bool sessionReviewsRefs,
            bool sessionEventsRefs,
          })
        > {
  $$SessionsTableTableManager(_$Database db, $SessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<String> template = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion(
                id: id,
                label: label,
                createdAt: createdAt,
                updatedAt: updatedAt,
                completedAt: completedAt,
                template: template,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String label,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                required String template,
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion.insert(
                id: id,
                label: label,
                createdAt: createdAt,
                updatedAt: updatedAt,
                completedAt: completedAt,
                template: template,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                template = false,
                sessionStagesRefs = false,
                sessionReviewsRefs = false,
                sessionEventsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (sessionStagesRefs) db.sessionStages,
                    if (sessionReviewsRefs) db.sessionReviews,
                    if (sessionEventsRefs) db.sessionEvents,
                  ],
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
                        if (template) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.template,
                                    referencedTable: $$SessionsTableReferences
                                        ._templateTable(db),
                                    referencedColumn: $$SessionsTableReferences
                                        ._templateTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (sessionStagesRefs)
                        await $_getPrefetchedData<
                          Session,
                          $SessionsTable,
                          SessionStage
                        >(
                          currentTable: table,
                          referencedTable: $$SessionsTableReferences
                              ._sessionStagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).sessionStagesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.session == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (sessionReviewsRefs)
                        await $_getPrefetchedData<
                          Session,
                          $SessionsTable,
                          SessionReview
                        >(
                          currentTable: table,
                          referencedTable: $$SessionsTableReferences
                              ._sessionReviewsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).sessionReviewsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.session == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (sessionEventsRefs)
                        await $_getPrefetchedData<
                          Session,
                          $SessionsTable,
                          SessionEvent
                        >(
                          currentTable: table,
                          referencedTable: $$SessionsTableReferences
                              ._sessionEventsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SessionsTableReferences(
                                db,
                                table,
                                p0,
                              ).sessionEventsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.session == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $SessionsTable,
      Session,
      $$SessionsTableFilterComposer,
      $$SessionsTableOrderingComposer,
      $$SessionsTableAnnotationComposer,
      $$SessionsTableCreateCompanionBuilder,
      $$SessionsTableUpdateCompanionBuilder,
      (Session, $$SessionsTableReferences),
      Session,
      PrefetchHooks Function({
        bool template,
        bool sessionStagesRefs,
        bool sessionReviewsRefs,
        bool sessionEventsRefs,
      })
    >;
typedef $$SessionStagesTableCreateCompanionBuilder =
    SessionStagesCompanion Function({
      Value<String> id,
      required String label,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> completedAt,
      required String session,
      required String templateStage,
      Value<int> order,
      Value<int> rowid,
    });
typedef $$SessionStagesTableUpdateCompanionBuilder =
    SessionStagesCompanion Function({
      Value<String> id,
      Value<String> label,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> completedAt,
      Value<String> session,
      Value<String> templateStage,
      Value<int> order,
      Value<int> rowid,
    });

final class $$SessionStagesTableReferences
    extends BaseReferences<_$Database, $SessionStagesTable, SessionStage> {
  $$SessionStagesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SessionsTable _sessionTable(_$Database db) => db.sessions.createAlias(
    $_aliasNameGenerator(db.sessionStages.session, db.sessions.id),
  );

  $$SessionsTableProcessedTableManager get session {
    final $_column = $_itemColumn<String>('session')!;

    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TemplateStagesTable _templateStageTable(_$Database db) =>
      db.templateStages.createAlias(
        $_aliasNameGenerator(
          db.sessionStages.templateStage,
          db.templateStages.id,
        ),
      );

  $$TemplateStagesTableProcessedTableManager get templateStage {
    final $_column = $_itemColumn<String>('template_stage')!;

    final manager = $$TemplateStagesTableTableManager(
      $_db,
      $_db.templateStages,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_templateStageTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SegmentsTable, List<Segment>> _segmentsRefsTable(
    _$Database db,
  ) => MultiTypedResultKey.fromTable(
    db.segments,
    aliasName: $_aliasNameGenerator(db.sessionStages.id, db.segments.stage),
  );

  $$SegmentsTableProcessedTableManager get segmentsRefs {
    final manager = $$SegmentsTableTableManager(
      $_db,
      $_db.segments,
    ).filter((f) => f.stage.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_segmentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SessionStagesTableFilterComposer
    extends Composer<_$Database, $SessionStagesTable> {
  $$SessionStagesTableFilterComposer({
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

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get order => $composableBuilder(
    column: $table.order,
    builder: (column) => ColumnFilters(column),
  );

  $$SessionsTableFilterComposer get session {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.session,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TemplateStagesTableFilterComposer get templateStage {
    final $$TemplateStagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateStage,
      referencedTable: $db.templateStages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplateStagesTableFilterComposer(
            $db: $db,
            $table: $db.templateStages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> segmentsRefs(
    Expression<bool> Function($$SegmentsTableFilterComposer f) f,
  ) {
    final $$SegmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.stage,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableFilterComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionStagesTableOrderingComposer
    extends Composer<_$Database, $SessionStagesTable> {
  $$SessionStagesTableOrderingComposer({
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

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get order => $composableBuilder(
    column: $table.order,
    builder: (column) => ColumnOrderings(column),
  );

  $$SessionsTableOrderingComposer get session {
    final $$SessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.session,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableOrderingComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TemplateStagesTableOrderingComposer get templateStage {
    final $$TemplateStagesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateStage,
      referencedTable: $db.templateStages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplateStagesTableOrderingComposer(
            $db: $db,
            $table: $db.templateStages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessionStagesTableAnnotationComposer
    extends Composer<_$Database, $SessionStagesTable> {
  $$SessionStagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get order =>
      $composableBuilder(column: $table.order, builder: (column) => column);

  $$SessionsTableAnnotationComposer get session {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.session,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TemplateStagesTableAnnotationComposer get templateStage {
    final $$TemplateStagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.templateStage,
      referencedTable: $db.templateStages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TemplateStagesTableAnnotationComposer(
            $db: $db,
            $table: $db.templateStages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> segmentsRefs<T extends Object>(
    Expression<T> Function($$SegmentsTableAnnotationComposer a) f,
  ) {
    final $$SegmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.stage,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionStagesTableTableManager
    extends
        RootTableManager<
          _$Database,
          $SessionStagesTable,
          SessionStage,
          $$SessionStagesTableFilterComposer,
          $$SessionStagesTableOrderingComposer,
          $$SessionStagesTableAnnotationComposer,
          $$SessionStagesTableCreateCompanionBuilder,
          $$SessionStagesTableUpdateCompanionBuilder,
          (SessionStage, $$SessionStagesTableReferences),
          SessionStage,
          PrefetchHooks Function({
            bool session,
            bool templateStage,
            bool segmentsRefs,
          })
        > {
  $$SessionStagesTableTableManager(_$Database db, $SessionStagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionStagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionStagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionStagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<String> session = const Value.absent(),
                Value<String> templateStage = const Value.absent(),
                Value<int> order = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionStagesCompanion(
                id: id,
                label: label,
                createdAt: createdAt,
                updatedAt: updatedAt,
                completedAt: completedAt,
                session: session,
                templateStage: templateStage,
                order: order,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String label,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                required String session,
                required String templateStage,
                Value<int> order = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionStagesCompanion.insert(
                id: id,
                label: label,
                createdAt: createdAt,
                updatedAt: updatedAt,
                completedAt: completedAt,
                session: session,
                templateStage: templateStage,
                order: order,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SessionStagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({session = false, templateStage = false, segmentsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [if (segmentsRefs) db.segments],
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
                        if (session) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.session,
                                    referencedTable:
                                        $$SessionStagesTableReferences
                                            ._sessionTable(db),
                                    referencedColumn:
                                        $$SessionStagesTableReferences
                                            ._sessionTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (templateStage) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.templateStage,
                                    referencedTable:
                                        $$SessionStagesTableReferences
                                            ._templateStageTable(db),
                                    referencedColumn:
                                        $$SessionStagesTableReferences
                                            ._templateStageTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (segmentsRefs)
                        await $_getPrefetchedData<
                          SessionStage,
                          $SessionStagesTable,
                          Segment
                        >(
                          currentTable: table,
                          referencedTable: $$SessionStagesTableReferences
                              ._segmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SessionStagesTableReferences(
                                db,
                                table,
                                p0,
                              ).segmentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.stage == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SessionStagesTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $SessionStagesTable,
      SessionStage,
      $$SessionStagesTableFilterComposer,
      $$SessionStagesTableOrderingComposer,
      $$SessionStagesTableAnnotationComposer,
      $$SessionStagesTableCreateCompanionBuilder,
      $$SessionStagesTableUpdateCompanionBuilder,
      (SessionStage, $$SessionStagesTableReferences),
      SessionStage,
      PrefetchHooks Function({
        bool session,
        bool templateStage,
        bool segmentsRefs,
      })
    >;
typedef $$SegmentsTableCreateCompanionBuilder =
    SegmentsCompanion Function({
      Value<int> id,
      required int sortOrder,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> completedAt,
      required String stage,
    });
typedef $$SegmentsTableUpdateCompanionBuilder =
    SegmentsCompanion Function({
      Value<int> id,
      Value<int> sortOrder,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> completedAt,
      Value<String> stage,
    });

final class $$SegmentsTableReferences
    extends BaseReferences<_$Database, $SegmentsTable, Segment> {
  $$SegmentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SessionStagesTable _stageTable(_$Database db) =>
      db.sessionStages.createAlias(
        $_aliasNameGenerator(db.segments.stage, db.sessionStages.id),
      );

  $$SessionStagesTableProcessedTableManager get stage {
    final $_column = $_itemColumn<String>('stage')!;

    final manager = $$SessionStagesTableTableManager(
      $_db,
      $_db.sessionStages,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_stageTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MeasurementDetailsTable, List<MeasurementDetail>>
  _measurementDetailsRefsTable(_$Database db) => MultiTypedResultKey.fromTable(
    db.measurementDetails,
    aliasName: $_aliasNameGenerator(
      db.segments.id,
      db.measurementDetails.segment,
    ),
  );

  $$MeasurementDetailsTableProcessedTableManager get measurementDetailsRefs {
    final manager = $$MeasurementDetailsTableTableManager(
      $_db,
      $_db.measurementDetails,
    ).filter((f) => f.segment.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _measurementDetailsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TimerDetailsTable, List<TimerDetail>>
  _timerDetailsRefsTable(_$Database db) => MultiTypedResultKey.fromTable(
    db.timerDetails,
    aliasName: $_aliasNameGenerator(db.segments.id, db.timerDetails.segment),
  );

  $$TimerDetailsTableProcessedTableManager get timerDetailsRefs {
    final manager = $$TimerDetailsTableTableManager(
      $_db,
      $_db.timerDetails,
    ).filter((f) => f.segment.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_timerDetailsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$NoteDetailsTable, List<NoteDetail>>
  _noteDetailsRefsTable(_$Database db) => MultiTypedResultKey.fromTable(
    db.noteDetails,
    aliasName: $_aliasNameGenerator(db.segments.id, db.noteDetails.segment),
  );

  $$NoteDetailsTableProcessedTableManager get noteDetailsRefs {
    final manager = $$NoteDetailsTableTableManager(
      $_db,
      $_db.noteDetails,
    ).filter((f) => f.segment.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_noteDetailsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SegmentsTableFilterComposer
    extends Composer<_$Database, $SegmentsTable> {
  $$SegmentsTableFilterComposer({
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

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SessionStagesTableFilterComposer get stage {
    final $$SessionStagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.stage,
      referencedTable: $db.sessionStages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionStagesTableFilterComposer(
            $db: $db,
            $table: $db.sessionStages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> measurementDetailsRefs(
    Expression<bool> Function($$MeasurementDetailsTableFilterComposer f) f,
  ) {
    final $$MeasurementDetailsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.measurementDetails,
      getReferencedColumn: (t) => t.segment,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MeasurementDetailsTableFilterComposer(
            $db: $db,
            $table: $db.measurementDetails,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> timerDetailsRefs(
    Expression<bool> Function($$TimerDetailsTableFilterComposer f) f,
  ) {
    final $$TimerDetailsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.timerDetails,
      getReferencedColumn: (t) => t.segment,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TimerDetailsTableFilterComposer(
            $db: $db,
            $table: $db.timerDetails,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> noteDetailsRefs(
    Expression<bool> Function($$NoteDetailsTableFilterComposer f) f,
  ) {
    final $$NoteDetailsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.noteDetails,
      getReferencedColumn: (t) => t.segment,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NoteDetailsTableFilterComposer(
            $db: $db,
            $table: $db.noteDetails,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SegmentsTableOrderingComposer
    extends Composer<_$Database, $SegmentsTable> {
  $$SegmentsTableOrderingComposer({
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

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SessionStagesTableOrderingComposer get stage {
    final $$SessionStagesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.stage,
      referencedTable: $db.sessionStages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionStagesTableOrderingComposer(
            $db: $db,
            $table: $db.sessionStages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SegmentsTableAnnotationComposer
    extends Composer<_$Database, $SegmentsTable> {
  $$SegmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  $$SessionStagesTableAnnotationComposer get stage {
    final $$SessionStagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.stage,
      referencedTable: $db.sessionStages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionStagesTableAnnotationComposer(
            $db: $db,
            $table: $db.sessionStages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> measurementDetailsRefs<T extends Object>(
    Expression<T> Function($$MeasurementDetailsTableAnnotationComposer a) f,
  ) {
    final $$MeasurementDetailsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.measurementDetails,
          getReferencedColumn: (t) => t.segment,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MeasurementDetailsTableAnnotationComposer(
                $db: $db,
                $table: $db.measurementDetails,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> timerDetailsRefs<T extends Object>(
    Expression<T> Function($$TimerDetailsTableAnnotationComposer a) f,
  ) {
    final $$TimerDetailsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.timerDetails,
      getReferencedColumn: (t) => t.segment,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TimerDetailsTableAnnotationComposer(
            $db: $db,
            $table: $db.timerDetails,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> noteDetailsRefs<T extends Object>(
    Expression<T> Function($$NoteDetailsTableAnnotationComposer a) f,
  ) {
    final $$NoteDetailsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.noteDetails,
      getReferencedColumn: (t) => t.segment,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NoteDetailsTableAnnotationComposer(
            $db: $db,
            $table: $db.noteDetails,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SegmentsTableTableManager
    extends
        RootTableManager<
          _$Database,
          $SegmentsTable,
          Segment,
          $$SegmentsTableFilterComposer,
          $$SegmentsTableOrderingComposer,
          $$SegmentsTableAnnotationComposer,
          $$SegmentsTableCreateCompanionBuilder,
          $$SegmentsTableUpdateCompanionBuilder,
          (Segment, $$SegmentsTableReferences),
          Segment,
          PrefetchHooks Function({
            bool stage,
            bool measurementDetailsRefs,
            bool timerDetailsRefs,
            bool noteDetailsRefs,
          })
        > {
  $$SegmentsTableTableManager(_$Database db, $SegmentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SegmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SegmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SegmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<String> stage = const Value.absent(),
              }) => SegmentsCompanion(
                id: id,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                completedAt: completedAt,
                stage: stage,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int sortOrder,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                required String stage,
              }) => SegmentsCompanion.insert(
                id: id,
                sortOrder: sortOrder,
                createdAt: createdAt,
                updatedAt: updatedAt,
                completedAt: completedAt,
                stage: stage,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SegmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                stage = false,
                measurementDetailsRefs = false,
                timerDetailsRefs = false,
                noteDetailsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (measurementDetailsRefs) db.measurementDetails,
                    if (timerDetailsRefs) db.timerDetails,
                    if (noteDetailsRefs) db.noteDetails,
                  ],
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
                        if (stage) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.stage,
                                    referencedTable: $$SegmentsTableReferences
                                        ._stageTable(db),
                                    referencedColumn: $$SegmentsTableReferences
                                        ._stageTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (measurementDetailsRefs)
                        await $_getPrefetchedData<
                          Segment,
                          $SegmentsTable,
                          MeasurementDetail
                        >(
                          currentTable: table,
                          referencedTable: $$SegmentsTableReferences
                              ._measurementDetailsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SegmentsTableReferences(
                                db,
                                table,
                                p0,
                              ).measurementDetailsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.segment == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (timerDetailsRefs)
                        await $_getPrefetchedData<
                          Segment,
                          $SegmentsTable,
                          TimerDetail
                        >(
                          currentTable: table,
                          referencedTable: $$SegmentsTableReferences
                              ._timerDetailsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SegmentsTableReferences(
                                db,
                                table,
                                p0,
                              ).timerDetailsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.segment == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (noteDetailsRefs)
                        await $_getPrefetchedData<
                          Segment,
                          $SegmentsTable,
                          NoteDetail
                        >(
                          currentTable: table,
                          referencedTable: $$SegmentsTableReferences
                              ._noteDetailsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SegmentsTableReferences(
                                db,
                                table,
                                p0,
                              ).noteDetailsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.segment == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SegmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $SegmentsTable,
      Segment,
      $$SegmentsTableFilterComposer,
      $$SegmentsTableOrderingComposer,
      $$SegmentsTableAnnotationComposer,
      $$SegmentsTableCreateCompanionBuilder,
      $$SegmentsTableUpdateCompanionBuilder,
      (Segment, $$SegmentsTableReferences),
      Segment,
      PrefetchHooks Function({
        bool stage,
        bool measurementDetailsRefs,
        bool timerDetailsRefs,
        bool noteDetailsRefs,
      })
    >;
typedef $$MeasurementDetailsTableCreateCompanionBuilder =
    MeasurementDetailsCompanion Function({
      Value<String> id,
      required String value,
      required String label,
      Value<CommonIngredient?> ingredientType,
      required MeasurementUnit measurementType,
      Value<SegmentType> segmentType,
      required int segment,
      Value<int> rowid,
    });
typedef $$MeasurementDetailsTableUpdateCompanionBuilder =
    MeasurementDetailsCompanion Function({
      Value<String> id,
      Value<String> value,
      Value<String> label,
      Value<CommonIngredient?> ingredientType,
      Value<MeasurementUnit> measurementType,
      Value<SegmentType> segmentType,
      Value<int> segment,
      Value<int> rowid,
    });

final class $$MeasurementDetailsTableReferences
    extends
        BaseReferences<
          _$Database,
          $MeasurementDetailsTable,
          MeasurementDetail
        > {
  $$MeasurementDetailsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SegmentsTable _segmentTable(_$Database db) => db.segments.createAlias(
    $_aliasNameGenerator(db.measurementDetails.segment, db.segments.id),
  );

  $$SegmentsTableProcessedTableManager get segment {
    final $_column = $_itemColumn<int>('segment')!;

    final manager = $$SegmentsTableTableManager(
      $_db,
      $_db.segments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_segmentTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MeasurementDetailsTableFilterComposer
    extends Composer<_$Database, $MeasurementDetailsTable> {
  $$MeasurementDetailsTableFilterComposer({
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

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CommonIngredient?, CommonIngredient, String>
  get ingredientType => $composableBuilder(
    column: $table.ingredientType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<MeasurementUnit, MeasurementUnit, String>
  get measurementType => $composableBuilder(
    column: $table.measurementType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<SegmentType, SegmentType, String>
  get segmentType => $composableBuilder(
    column: $table.segmentType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  $$SegmentsTableFilterComposer get segment {
    final $$SegmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segment,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableFilterComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MeasurementDetailsTableOrderingComposer
    extends Composer<_$Database, $MeasurementDetailsTable> {
  $$MeasurementDetailsTableOrderingComposer({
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

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ingredientType => $composableBuilder(
    column: $table.ingredientType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get measurementType => $composableBuilder(
    column: $table.measurementType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get segmentType => $composableBuilder(
    column: $table.segmentType,
    builder: (column) => ColumnOrderings(column),
  );

  $$SegmentsTableOrderingComposer get segment {
    final $$SegmentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segment,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableOrderingComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MeasurementDetailsTableAnnotationComposer
    extends Composer<_$Database, $MeasurementDetailsTable> {
  $$MeasurementDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumnWithTypeConverter<CommonIngredient?, String>
  get ingredientType => $composableBuilder(
    column: $table.ingredientType,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<MeasurementUnit, String>
  get measurementType => $composableBuilder(
    column: $table.measurementType,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<SegmentType, String> get segmentType =>
      $composableBuilder(
        column: $table.segmentType,
        builder: (column) => column,
      );

  $$SegmentsTableAnnotationComposer get segment {
    final $$SegmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segment,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MeasurementDetailsTableTableManager
    extends
        RootTableManager<
          _$Database,
          $MeasurementDetailsTable,
          MeasurementDetail,
          $$MeasurementDetailsTableFilterComposer,
          $$MeasurementDetailsTableOrderingComposer,
          $$MeasurementDetailsTableAnnotationComposer,
          $$MeasurementDetailsTableCreateCompanionBuilder,
          $$MeasurementDetailsTableUpdateCompanionBuilder,
          (MeasurementDetail, $$MeasurementDetailsTableReferences),
          MeasurementDetail,
          PrefetchHooks Function({bool segment})
        > {
  $$MeasurementDetailsTableTableManager(
    _$Database db,
    $MeasurementDetailsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MeasurementDetailsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MeasurementDetailsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MeasurementDetailsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<CommonIngredient?> ingredientType = const Value.absent(),
                Value<MeasurementUnit> measurementType = const Value.absent(),
                Value<SegmentType> segmentType = const Value.absent(),
                Value<int> segment = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MeasurementDetailsCompanion(
                id: id,
                value: value,
                label: label,
                ingredientType: ingredientType,
                measurementType: measurementType,
                segmentType: segmentType,
                segment: segment,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String value,
                required String label,
                Value<CommonIngredient?> ingredientType = const Value.absent(),
                required MeasurementUnit measurementType,
                Value<SegmentType> segmentType = const Value.absent(),
                required int segment,
                Value<int> rowid = const Value.absent(),
              }) => MeasurementDetailsCompanion.insert(
                id: id,
                value: value,
                label: label,
                ingredientType: ingredientType,
                measurementType: measurementType,
                segmentType: segmentType,
                segment: segment,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MeasurementDetailsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({segment = false}) {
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
                    if (segment) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.segment,
                                referencedTable:
                                    $$MeasurementDetailsTableReferences
                                        ._segmentTable(db),
                                referencedColumn:
                                    $$MeasurementDetailsTableReferences
                                        ._segmentTable(db)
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

typedef $$MeasurementDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $MeasurementDetailsTable,
      MeasurementDetail,
      $$MeasurementDetailsTableFilterComposer,
      $$MeasurementDetailsTableOrderingComposer,
      $$MeasurementDetailsTableAnnotationComposer,
      $$MeasurementDetailsTableCreateCompanionBuilder,
      $$MeasurementDetailsTableUpdateCompanionBuilder,
      (MeasurementDetail, $$MeasurementDetailsTableReferences),
      MeasurementDetail,
      PrefetchHooks Function({bool segment})
    >;
typedef $$TimerDetailsTableCreateCompanionBuilder =
    TimerDetailsCompanion Function({
      Value<String> id,
      required String value,
      required String label,
      Value<SegmentType> segmentType,
      required int segment,
      Value<int> rowid,
    });
typedef $$TimerDetailsTableUpdateCompanionBuilder =
    TimerDetailsCompanion Function({
      Value<String> id,
      Value<String> value,
      Value<String> label,
      Value<SegmentType> segmentType,
      Value<int> segment,
      Value<int> rowid,
    });

final class $$TimerDetailsTableReferences
    extends BaseReferences<_$Database, $TimerDetailsTable, TimerDetail> {
  $$TimerDetailsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SegmentsTable _segmentTable(_$Database db) => db.segments.createAlias(
    $_aliasNameGenerator(db.timerDetails.segment, db.segments.id),
  );

  $$SegmentsTableProcessedTableManager get segment {
    final $_column = $_itemColumn<int>('segment')!;

    final manager = $$SegmentsTableTableManager(
      $_db,
      $_db.segments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_segmentTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TimerDetailsTableFilterComposer
    extends Composer<_$Database, $TimerDetailsTable> {
  $$TimerDetailsTableFilterComposer({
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

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SegmentType, SegmentType, String>
  get segmentType => $composableBuilder(
    column: $table.segmentType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  $$SegmentsTableFilterComposer get segment {
    final $$SegmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segment,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableFilterComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TimerDetailsTableOrderingComposer
    extends Composer<_$Database, $TimerDetailsTable> {
  $$TimerDetailsTableOrderingComposer({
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

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get segmentType => $composableBuilder(
    column: $table.segmentType,
    builder: (column) => ColumnOrderings(column),
  );

  $$SegmentsTableOrderingComposer get segment {
    final $$SegmentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segment,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableOrderingComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TimerDetailsTableAnnotationComposer
    extends Composer<_$Database, $TimerDetailsTable> {
  $$TimerDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SegmentType, String> get segmentType =>
      $composableBuilder(
        column: $table.segmentType,
        builder: (column) => column,
      );

  $$SegmentsTableAnnotationComposer get segment {
    final $$SegmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segment,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TimerDetailsTableTableManager
    extends
        RootTableManager<
          _$Database,
          $TimerDetailsTable,
          TimerDetail,
          $$TimerDetailsTableFilterComposer,
          $$TimerDetailsTableOrderingComposer,
          $$TimerDetailsTableAnnotationComposer,
          $$TimerDetailsTableCreateCompanionBuilder,
          $$TimerDetailsTableUpdateCompanionBuilder,
          (TimerDetail, $$TimerDetailsTableReferences),
          TimerDetail,
          PrefetchHooks Function({bool segment})
        > {
  $$TimerDetailsTableTableManager(_$Database db, $TimerDetailsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TimerDetailsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TimerDetailsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TimerDetailsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<SegmentType> segmentType = const Value.absent(),
                Value<int> segment = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TimerDetailsCompanion(
                id: id,
                value: value,
                label: label,
                segmentType: segmentType,
                segment: segment,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String value,
                required String label,
                Value<SegmentType> segmentType = const Value.absent(),
                required int segment,
                Value<int> rowid = const Value.absent(),
              }) => TimerDetailsCompanion.insert(
                id: id,
                value: value,
                label: label,
                segmentType: segmentType,
                segment: segment,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TimerDetailsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({segment = false}) {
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
                    if (segment) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.segment,
                                referencedTable: $$TimerDetailsTableReferences
                                    ._segmentTable(db),
                                referencedColumn: $$TimerDetailsTableReferences
                                    ._segmentTable(db)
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

typedef $$TimerDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $TimerDetailsTable,
      TimerDetail,
      $$TimerDetailsTableFilterComposer,
      $$TimerDetailsTableOrderingComposer,
      $$TimerDetailsTableAnnotationComposer,
      $$TimerDetailsTableCreateCompanionBuilder,
      $$TimerDetailsTableUpdateCompanionBuilder,
      (TimerDetail, $$TimerDetailsTableReferences),
      TimerDetail,
      PrefetchHooks Function({bool segment})
    >;
typedef $$NoteDetailsTableCreateCompanionBuilder =
    NoteDetailsCompanion Function({
      Value<String> id,
      required String value,
      required String label,
      Value<SegmentType> segmentType,
      required int segment,
      Value<int> rowid,
    });
typedef $$NoteDetailsTableUpdateCompanionBuilder =
    NoteDetailsCompanion Function({
      Value<String> id,
      Value<String> value,
      Value<String> label,
      Value<SegmentType> segmentType,
      Value<int> segment,
      Value<int> rowid,
    });

final class $$NoteDetailsTableReferences
    extends BaseReferences<_$Database, $NoteDetailsTable, NoteDetail> {
  $$NoteDetailsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SegmentsTable _segmentTable(_$Database db) => db.segments.createAlias(
    $_aliasNameGenerator(db.noteDetails.segment, db.segments.id),
  );

  $$SegmentsTableProcessedTableManager get segment {
    final $_column = $_itemColumn<int>('segment')!;

    final manager = $$SegmentsTableTableManager(
      $_db,
      $_db.segments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_segmentTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$NoteDetailsTableFilterComposer
    extends Composer<_$Database, $NoteDetailsTable> {
  $$NoteDetailsTableFilterComposer({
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

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SegmentType, SegmentType, String>
  get segmentType => $composableBuilder(
    column: $table.segmentType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  $$SegmentsTableFilterComposer get segment {
    final $$SegmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segment,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableFilterComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NoteDetailsTableOrderingComposer
    extends Composer<_$Database, $NoteDetailsTable> {
  $$NoteDetailsTableOrderingComposer({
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

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get segmentType => $composableBuilder(
    column: $table.segmentType,
    builder: (column) => ColumnOrderings(column),
  );

  $$SegmentsTableOrderingComposer get segment {
    final $$SegmentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segment,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableOrderingComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NoteDetailsTableAnnotationComposer
    extends Composer<_$Database, $NoteDetailsTable> {
  $$NoteDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SegmentType, String> get segmentType =>
      $composableBuilder(
        column: $table.segmentType,
        builder: (column) => column,
      );

  $$SegmentsTableAnnotationComposer get segment {
    final $$SegmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.segment,
      referencedTable: $db.segments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SegmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.segments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$NoteDetailsTableTableManager
    extends
        RootTableManager<
          _$Database,
          $NoteDetailsTable,
          NoteDetail,
          $$NoteDetailsTableFilterComposer,
          $$NoteDetailsTableOrderingComposer,
          $$NoteDetailsTableAnnotationComposer,
          $$NoteDetailsTableCreateCompanionBuilder,
          $$NoteDetailsTableUpdateCompanionBuilder,
          (NoteDetail, $$NoteDetailsTableReferences),
          NoteDetail,
          PrefetchHooks Function({bool segment})
        > {
  $$NoteDetailsTableTableManager(_$Database db, $NoteDetailsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NoteDetailsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NoteDetailsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NoteDetailsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<SegmentType> segmentType = const Value.absent(),
                Value<int> segment = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NoteDetailsCompanion(
                id: id,
                value: value,
                label: label,
                segmentType: segmentType,
                segment: segment,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String value,
                required String label,
                Value<SegmentType> segmentType = const Value.absent(),
                required int segment,
                Value<int> rowid = const Value.absent(),
              }) => NoteDetailsCompanion.insert(
                id: id,
                value: value,
                label: label,
                segmentType: segmentType,
                segment: segment,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$NoteDetailsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({segment = false}) {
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
                    if (segment) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.segment,
                                referencedTable: $$NoteDetailsTableReferences
                                    ._segmentTable(db),
                                referencedColumn: $$NoteDetailsTableReferences
                                    ._segmentTable(db)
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

typedef $$NoteDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $NoteDetailsTable,
      NoteDetail,
      $$NoteDetailsTableFilterComposer,
      $$NoteDetailsTableOrderingComposer,
      $$NoteDetailsTableAnnotationComposer,
      $$NoteDetailsTableCreateCompanionBuilder,
      $$NoteDetailsTableUpdateCompanionBuilder,
      (NoteDetail, $$NoteDetailsTableReferences),
      NoteDetail,
      PrefetchHooks Function({bool segment})
    >;
typedef $$SessionReviewsTableCreateCompanionBuilder =
    SessionReviewsCompanion Function({
      Value<String> id,
      required String label,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> completedAt,
      required int overallRating,
      Value<String> aspectRating,
      required String tags,
      Value<String?> notes,
      required String session,
      Value<int> rowid,
    });
typedef $$SessionReviewsTableUpdateCompanionBuilder =
    SessionReviewsCompanion Function({
      Value<String> id,
      Value<String> label,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> completedAt,
      Value<int> overallRating,
      Value<String> aspectRating,
      Value<String> tags,
      Value<String?> notes,
      Value<String> session,
      Value<int> rowid,
    });

final class $$SessionReviewsTableReferences
    extends BaseReferences<_$Database, $SessionReviewsTable, SessionReview> {
  $$SessionReviewsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SessionsTable _sessionTable(_$Database db) => db.sessions.createAlias(
    $_aliasNameGenerator(db.sessionReviews.session, db.sessions.id),
  );

  $$SessionsTableProcessedTableManager get session {
    final $_column = $_itemColumn<String>('session')!;

    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SessionReviewsTableFilterComposer
    extends Composer<_$Database, $SessionReviewsTable> {
  $$SessionReviewsTableFilterComposer({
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

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get overallRating => $composableBuilder(
    column: $table.overallRating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aspectRating => $composableBuilder(
    column: $table.aspectRating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$SessionsTableFilterComposer get session {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.session,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessionReviewsTableOrderingComposer
    extends Composer<_$Database, $SessionReviewsTable> {
  $$SessionReviewsTableOrderingComposer({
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

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get overallRating => $composableBuilder(
    column: $table.overallRating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aspectRating => $composableBuilder(
    column: $table.aspectRating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$SessionsTableOrderingComposer get session {
    final $$SessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.session,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableOrderingComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessionReviewsTableAnnotationComposer
    extends Composer<_$Database, $SessionReviewsTable> {
  $$SessionReviewsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get overallRating => $composableBuilder(
    column: $table.overallRating,
    builder: (column) => column,
  );

  GeneratedColumn<String> get aspectRating => $composableBuilder(
    column: $table.aspectRating,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tags =>
      $composableBuilder(column: $table.tags, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$SessionsTableAnnotationComposer get session {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.session,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessionReviewsTableTableManager
    extends
        RootTableManager<
          _$Database,
          $SessionReviewsTable,
          SessionReview,
          $$SessionReviewsTableFilterComposer,
          $$SessionReviewsTableOrderingComposer,
          $$SessionReviewsTableAnnotationComposer,
          $$SessionReviewsTableCreateCompanionBuilder,
          $$SessionReviewsTableUpdateCompanionBuilder,
          (SessionReview, $$SessionReviewsTableReferences),
          SessionReview,
          PrefetchHooks Function({bool session})
        > {
  $$SessionReviewsTableTableManager(_$Database db, $SessionReviewsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionReviewsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionReviewsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionReviewsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int> overallRating = const Value.absent(),
                Value<String> aspectRating = const Value.absent(),
                Value<String> tags = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String> session = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionReviewsCompanion(
                id: id,
                label: label,
                createdAt: createdAt,
                updatedAt: updatedAt,
                completedAt: completedAt,
                overallRating: overallRating,
                aspectRating: aspectRating,
                tags: tags,
                notes: notes,
                session: session,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String label,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                required int overallRating,
                Value<String> aspectRating = const Value.absent(),
                required String tags,
                Value<String?> notes = const Value.absent(),
                required String session,
                Value<int> rowid = const Value.absent(),
              }) => SessionReviewsCompanion.insert(
                id: id,
                label: label,
                createdAt: createdAt,
                updatedAt: updatedAt,
                completedAt: completedAt,
                overallRating: overallRating,
                aspectRating: aspectRating,
                tags: tags,
                notes: notes,
                session: session,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SessionReviewsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({session = false}) {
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
                    if (session) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.session,
                                referencedTable: $$SessionReviewsTableReferences
                                    ._sessionTable(db),
                                referencedColumn:
                                    $$SessionReviewsTableReferences
                                        ._sessionTable(db)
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

typedef $$SessionReviewsTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $SessionReviewsTable,
      SessionReview,
      $$SessionReviewsTableFilterComposer,
      $$SessionReviewsTableOrderingComposer,
      $$SessionReviewsTableAnnotationComposer,
      $$SessionReviewsTableCreateCompanionBuilder,
      $$SessionReviewsTableUpdateCompanionBuilder,
      (SessionReview, $$SessionReviewsTableReferences),
      SessionReview,
      PrefetchHooks Function({bool session})
    >;
typedef $$SessionEventsTableCreateCompanionBuilder =
    SessionEventsCompanion Function({
      Value<String> id,
      required String session,
      Value<String?> stageId,
      Value<DateTime> timestamp,
      required SessionEventType type,
      Value<String> metadata,
      Value<int> rowid,
    });
typedef $$SessionEventsTableUpdateCompanionBuilder =
    SessionEventsCompanion Function({
      Value<String> id,
      Value<String> session,
      Value<String?> stageId,
      Value<DateTime> timestamp,
      Value<SessionEventType> type,
      Value<String> metadata,
      Value<int> rowid,
    });

final class $$SessionEventsTableReferences
    extends BaseReferences<_$Database, $SessionEventsTable, SessionEvent> {
  $$SessionEventsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SessionsTable _sessionTable(_$Database db) => db.sessions.createAlias(
    $_aliasNameGenerator(db.sessionEvents.session, db.sessions.id),
  );

  $$SessionsTableProcessedTableManager get session {
    final $_column = $_itemColumn<String>('session')!;

    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SessionEventsTableFilterComposer
    extends Composer<_$Database, $SessionEventsTable> {
  $$SessionEventsTableFilterComposer({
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

  ColumnFilters<String> get stageId => $composableBuilder(
    column: $table.stageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SessionEventType, SessionEventType, String>
  get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get metadata => $composableBuilder(
    column: $table.metadata,
    builder: (column) => ColumnFilters(column),
  );

  $$SessionsTableFilterComposer get session {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.session,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessionEventsTableOrderingComposer
    extends Composer<_$Database, $SessionEventsTable> {
  $$SessionEventsTableOrderingComposer({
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

  ColumnOrderings<String> get stageId => $composableBuilder(
    column: $table.stageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metadata => $composableBuilder(
    column: $table.metadata,
    builder: (column) => ColumnOrderings(column),
  );

  $$SessionsTableOrderingComposer get session {
    final $$SessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.session,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableOrderingComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessionEventsTableAnnotationComposer
    extends Composer<_$Database, $SessionEventsTable> {
  $$SessionEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get stageId =>
      $composableBuilder(column: $table.stageId, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SessionEventType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get metadata =>
      $composableBuilder(column: $table.metadata, builder: (column) => column);

  $$SessionsTableAnnotationComposer get session {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.session,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SessionEventsTableTableManager
    extends
        RootTableManager<
          _$Database,
          $SessionEventsTable,
          SessionEvent,
          $$SessionEventsTableFilterComposer,
          $$SessionEventsTableOrderingComposer,
          $$SessionEventsTableAnnotationComposer,
          $$SessionEventsTableCreateCompanionBuilder,
          $$SessionEventsTableUpdateCompanionBuilder,
          (SessionEvent, $$SessionEventsTableReferences),
          SessionEvent,
          PrefetchHooks Function({bool session})
        > {
  $$SessionEventsTableTableManager(_$Database db, $SessionEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> session = const Value.absent(),
                Value<String?> stageId = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<SessionEventType> type = const Value.absent(),
                Value<String> metadata = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionEventsCompanion(
                id: id,
                session: session,
                stageId: stageId,
                timestamp: timestamp,
                type: type,
                metadata: metadata,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String session,
                Value<String?> stageId = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                required SessionEventType type,
                Value<String> metadata = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionEventsCompanion.insert(
                id: id,
                session: session,
                stageId: stageId,
                timestamp: timestamp,
                type: type,
                metadata: metadata,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SessionEventsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({session = false}) {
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
                    if (session) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.session,
                                referencedTable: $$SessionEventsTableReferences
                                    ._sessionTable(db),
                                referencedColumn: $$SessionEventsTableReferences
                                    ._sessionTable(db)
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

typedef $$SessionEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$Database,
      $SessionEventsTable,
      SessionEvent,
      $$SessionEventsTableFilterComposer,
      $$SessionEventsTableOrderingComposer,
      $$SessionEventsTableAnnotationComposer,
      $$SessionEventsTableCreateCompanionBuilder,
      $$SessionEventsTableUpdateCompanionBuilder,
      (SessionEvent, $$SessionEventsTableReferences),
      SessionEvent,
      PrefetchHooks Function({bool session})
    >;

class $DatabaseManager {
  final _$Database _db;
  $DatabaseManager(this._db);
  $$TemplatesTableTableManager get templates =>
      $$TemplatesTableTableManager(_db, _db.templates);
  $$TemplateStagesTableTableManager get templateStages =>
      $$TemplateStagesTableTableManager(_db, _db.templateStages);
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db, _db.sessions);
  $$SessionStagesTableTableManager get sessionStages =>
      $$SessionStagesTableTableManager(_db, _db.sessionStages);
  $$SegmentsTableTableManager get segments =>
      $$SegmentsTableTableManager(_db, _db.segments);
  $$MeasurementDetailsTableTableManager get measurementDetails =>
      $$MeasurementDetailsTableTableManager(_db, _db.measurementDetails);
  $$TimerDetailsTableTableManager get timerDetails =>
      $$TimerDetailsTableTableManager(_db, _db.timerDetails);
  $$NoteDetailsTableTableManager get noteDetails =>
      $$NoteDetailsTableTableManager(_db, _db.noteDetails);
  $$SessionReviewsTableTableManager get sessionReviews =>
      $$SessionReviewsTableTableManager(_db, _db.sessionReviews);
  $$SessionEventsTableTableManager get sessionEvents =>
      $$SessionEventsTableTableManager(_db, _db.sessionEvents);
}

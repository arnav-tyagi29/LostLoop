/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:my_app_server/src/generated/reports/contact_card.dart'
    as _ienbj6nk;
import 'package:my_app_server/src/generated/reports/contact_message_card.dart'
    as _imk4b53k;
import 'package:my_app_server/src/generated/reports/match_suggestion.dart'
    as _i1zbi6y2;
import 'package:my_app_server/src/generated/reports/ownership_timeline_entry.dart'
    as _iwya2hja;
import 'package:my_app_server/src/generated/reports/ownership_view.dart'
    as _itpr5qd9;
import 'package:my_app_server/src/generated/reports/report_card.dart'
    as _io1yqlcf;
import 'package:my_app_server/src/generated/reports/verification_question.dart'
    as _i05ymb2w;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'reports/ai_report_draft.dart' as _itoeezoy;
import 'reports/contact_card.dart' as _i6fgqimh;
import 'reports/contact_message.dart' as _iuncpec1;
import 'reports/contact_message_card.dart' as _ij36xv8n;
import 'reports/contact_request.dart' as _ig7l4kzb;
import 'reports/contact_status.dart' as _in52iebb;
import 'reports/item_report.dart' as _im21b726;
import 'reports/match_suggestion.dart' as _iuzgn2jl;
import 'reports/ownership_claim.dart' as _ietkmqpa;
import 'reports/ownership_event.dart' as _iye7am7t;
import 'reports/ownership_status.dart' as _i7eukt34;
import 'reports/ownership_timeline_entry.dart' as _ie9z77zd;
import 'reports/ownership_view.dart' as _ildhsopi;
import 'reports/report_card.dart' as _im4h5yez;
import 'reports/report_kind.dart' as _i05h2kcj;
import 'reports/report_status.dart' as _ie09c4o9;
import 'reports/report_upload_target.dart' as _irpzm3li;
import 'reports/verification_question.dart' as _ivl601n9;
export 'greetings/greeting.dart';
export 'reports/ai_report_draft.dart';
export 'reports/contact_card.dart';
export 'reports/contact_message.dart';
export 'reports/contact_message_card.dart';
export 'reports/contact_request.dart';
export 'reports/contact_status.dart';
export 'reports/item_report.dart';
export 'reports/match_suggestion.dart';
export 'reports/ownership_claim.dart';
export 'reports/ownership_event.dart';
export 'reports/ownership_status.dart';
export 'reports/ownership_timeline_entry.dart';
export 'reports/ownership_view.dart';
export 'reports/report_card.dart';
export 'reports/report_kind.dart';
export 'reports/report_status.dart';
export 'reports/report_upload_target.dart';
export 'reports/verification_question.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_itoeezoy.AiReportDraft>,
          _is.getType<_i6fgqimh.ContactCard>,
          _is.getType<_iuncpec1.ContactMessage>,
          _is.getType<_ij36xv8n.ContactMessageCard>,
          _is.getType<_ig7l4kzb.ContactRequest>,
          _is.getType<_in52iebb.ContactStatus>,
          _is.getType<_im21b726.ItemReport>,
          _is.getType<_iuzgn2jl.MatchSuggestion>,
          _is.getType<_ietkmqpa.OwnershipClaim>,
          _is.getType<_iye7am7t.OwnershipEvent>,
          _is.getType<_i7eukt34.OwnershipStatus>,
          _is.getType<_ie9z77zd.OwnershipTimelineEntry>,
          _is.getType<_ildhsopi.OwnershipView>,
          _is.getType<_im4h5yez.ReportCard>,
          _is.getType<_i05h2kcj.ReportKind>,
          _is.getType<_ie09c4o9.ReportStatus>,
          _is.getType<_irpzm3li.ReportUploadTarget>,
          _is.getType<_ivl601n9.VerificationQuestion>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_itoeezoy.AiReportDraft?>,
          _is.getType<_i6fgqimh.ContactCard?>,
          _is.getType<_iuncpec1.ContactMessage?>,
          _is.getType<_ij36xv8n.ContactMessageCard?>,
          _is.getType<_ig7l4kzb.ContactRequest?>,
          _is.getType<_in52iebb.ContactStatus?>,
          _is.getType<_im21b726.ItemReport?>,
          _is.getType<_iuzgn2jl.MatchSuggestion?>,
          _is.getType<_ietkmqpa.OwnershipClaim?>,
          _is.getType<_iye7am7t.OwnershipEvent?>,
          _is.getType<_i7eukt34.OwnershipStatus?>,
          _is.getType<_ie9z77zd.OwnershipTimelineEntry?>,
          _is.getType<_ildhsopi.OwnershipView?>,
          _is.getType<_im4h5yez.ReportCard?>,
          _is.getType<_i05h2kcj.ReportKind?>,
          _is.getType<_ie09c4o9.ReportStatus?>,
          _is.getType<_irpzm3li.ReportUploadTarget?>,
          _is.getType<_ivl601n9.VerificationQuestion?>,
          _is.getType<Map<String, String>>,
          _is.getType<Map<String, String>?>,
          _is.getType<List<double>>,
          _is.getType<List<double>?>,
          _is.getType<List<_ivl601n9.VerificationQuestion>>,
          _is.getType<List<String>>,
          _is.getType<List<_ienbj6nk.ContactCard>>,
          _is.getType<List<_imk4b53k.ContactMessageCard>>,
          _is.getType<List<_i1zbi6y2.MatchSuggestion>>,
          _is.getType<List<_i05ymb2w.VerificationQuestion>>,
          _is.getType<List<String>>,
          _is.getType<List<_itpr5qd9.OwnershipView>>,
          _is.getType<List<_iwya2hja.OwnershipTimelineEntry>>,
          _is.getType<Map<String, String>>,
          _is.getType<Map<String, String>?>,
          _is.getType<List<_i05ymb2w.VerificationQuestion>?>,
          _is.getType<List<_io1yqlcf.ReportCard>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'Greeting',
          'AiReportDraft',
          'ContactCard',
          'ContactMessage',
          'ContactMessageCard',
          'ContactRequest',
          'ContactStatus',
          'ItemReport',
          'MatchSuggestion',
          'OwnershipClaim',
          'OwnershipEvent',
          'OwnershipStatus',
          'OwnershipTimelineEntry',
          'OwnershipView',
          'ReportCard',
          'ReportKind',
          'ReportStatus',
          'ReportUploadTarget',
          'VerificationQuestion',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'contact_message',
      dartName: 'ContactMessage',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'requestId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'senderId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'message',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'contact_message_request_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'requestId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'contact_request',
      dartName: 'ContactRequest',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'reportId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'requesterId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'recipientId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'message',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'reply',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ContactStatus',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'item_report',
      dartName: 'ItemReport',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ReportKind',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'color',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'locationLabel',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'occurredAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'photoPath',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'proofDetail',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'verificationData',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'reservedClaimId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'isDemo',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ReportStatus',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'aiAttributes',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'Map<String,String>?',
        ),
        _isp.ColumnDefinition(
          name: 'embedding',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'List<double>?',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ownership_claim',
      dartName: 'OwnershipClaim',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'reportId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'claimantId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'relatedLostReportId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'answers',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'explanation',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'evidence',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:OwnershipStatus',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedCharacteristics',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedEvidence',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'flagged',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'reviewNotes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'requestMessage',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ownership_report_claimant_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'reportId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'claimantId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ownership_event',
      dartName: 'OwnershipEvent',
      schema: 'public',
      module: 'my_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'claimId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'reportId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'actorId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'action',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _itoeezoy.AiReportDraft) {
      return _itoeezoy.AiReportDraft.fromJson(data) as T;
    }
    if (t == _i6fgqimh.ContactCard) {
      return _i6fgqimh.ContactCard.fromJson(data) as T;
    }
    if (t == _iuncpec1.ContactMessage) {
      return _iuncpec1.ContactMessage.fromJson(data) as T;
    }
    if (t == _ij36xv8n.ContactMessageCard) {
      return _ij36xv8n.ContactMessageCard.fromJson(data) as T;
    }
    if (t == _ig7l4kzb.ContactRequest) {
      return _ig7l4kzb.ContactRequest.fromJson(data) as T;
    }
    if (t == _in52iebb.ContactStatus) {
      return _in52iebb.ContactStatus.fromJson(data) as T;
    }
    if (t == _im21b726.ItemReport) {
      return _im21b726.ItemReport.fromJson(data) as T;
    }
    if (t == _iuzgn2jl.MatchSuggestion) {
      return _iuzgn2jl.MatchSuggestion.fromJson(data) as T;
    }
    if (t == _ietkmqpa.OwnershipClaim) {
      return _ietkmqpa.OwnershipClaim.fromJson(data) as T;
    }
    if (t == _iye7am7t.OwnershipEvent) {
      return _iye7am7t.OwnershipEvent.fromJson(data) as T;
    }
    if (t == _i7eukt34.OwnershipStatus) {
      return _i7eukt34.OwnershipStatus.fromJson(data) as T;
    }
    if (t == _ie9z77zd.OwnershipTimelineEntry) {
      return _ie9z77zd.OwnershipTimelineEntry.fromJson(data) as T;
    }
    if (t == _ildhsopi.OwnershipView) {
      return _ildhsopi.OwnershipView.fromJson(data) as T;
    }
    if (t == _im4h5yez.ReportCard) {
      return _im4h5yez.ReportCard.fromJson(data) as T;
    }
    if (t == _i05h2kcj.ReportKind) {
      return _i05h2kcj.ReportKind.fromJson(data) as T;
    }
    if (t == _ie09c4o9.ReportStatus) {
      return _ie09c4o9.ReportStatus.fromJson(data) as T;
    }
    if (t == _irpzm3li.ReportUploadTarget) {
      return _irpzm3li.ReportUploadTarget.fromJson(data) as T;
    }
    if (t == _ivl601n9.VerificationQuestion) {
      return _ivl601n9.VerificationQuestion.fromJson(data) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_itoeezoy.AiReportDraft?>()) {
      return (data != null ? _itoeezoy.AiReportDraft.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i6fgqimh.ContactCard?>()) {
      return (data != null ? _i6fgqimh.ContactCard.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iuncpec1.ContactMessage?>()) {
      return (data != null ? _iuncpec1.ContactMessage.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ij36xv8n.ContactMessageCard?>()) {
      return (data != null ? _ij36xv8n.ContactMessageCard.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ig7l4kzb.ContactRequest?>()) {
      return (data != null ? _ig7l4kzb.ContactRequest.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_in52iebb.ContactStatus?>()) {
      return (data != null ? _in52iebb.ContactStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_im21b726.ItemReport?>()) {
      return (data != null ? _im21b726.ItemReport.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iuzgn2jl.MatchSuggestion?>()) {
      return (data != null ? _iuzgn2jl.MatchSuggestion.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ietkmqpa.OwnershipClaim?>()) {
      return (data != null ? _ietkmqpa.OwnershipClaim.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iye7am7t.OwnershipEvent?>()) {
      return (data != null ? _iye7am7t.OwnershipEvent.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i7eukt34.OwnershipStatus?>()) {
      return (data != null ? _i7eukt34.OwnershipStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ie9z77zd.OwnershipTimelineEntry?>()) {
      return (data != null
              ? _ie9z77zd.OwnershipTimelineEntry.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ildhsopi.OwnershipView?>()) {
      return (data != null ? _ildhsopi.OwnershipView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_im4h5yez.ReportCard?>()) {
      return (data != null ? _im4h5yez.ReportCard.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i05h2kcj.ReportKind?>()) {
      return (data != null ? _i05h2kcj.ReportKind.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ie09c4o9.ReportStatus?>()) {
      return (data != null ? _ie09c4o9.ReportStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_irpzm3li.ReportUploadTarget?>()) {
      return (data != null ? _irpzm3li.ReportUploadTarget.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ivl601n9.VerificationQuestion?>()) {
      return (data != null
              ? _ivl601n9.VerificationQuestion.fromJson(data)
              : null)
          as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == _is.getType<Map<String, String>?>()) {
      return (data != null
              ? (data as Map).map(
                  (k, v) =>
                      MapEntry(deserialize<String>(k), deserialize<String>(v)),
                )
              : null)
          as T;
    }
    if (t == List<double>) {
      return (data as List).map((e) => deserialize<double>(e)).toList() as T;
    }
    if (t == _is.getType<List<double>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<double>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_ivl601n9.VerificationQuestion>) {
      return (data as List)
              .map((e) => deserialize<_ivl601n9.VerificationQuestion>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ienbj6nk.ContactCard>) {
      return (data as List)
              .map((e) => deserialize<_ienbj6nk.ContactCard>(e))
              .toList()
          as T;
    }
    if (t == List<_imk4b53k.ContactMessageCard>) {
      return (data as List)
              .map((e) => deserialize<_imk4b53k.ContactMessageCard>(e))
              .toList()
          as T;
    }
    if (t == List<_i1zbi6y2.MatchSuggestion>) {
      return (data as List)
              .map((e) => deserialize<_i1zbi6y2.MatchSuggestion>(e))
              .toList()
          as T;
    }
    if (t == List<_i05ymb2w.VerificationQuestion>) {
      return (data as List)
              .map((e) => deserialize<_i05ymb2w.VerificationQuestion>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_itpr5qd9.OwnershipView>) {
      return (data as List)
              .map((e) => deserialize<_itpr5qd9.OwnershipView>(e))
              .toList()
          as T;
    }
    if (t == List<_iwya2hja.OwnershipTimelineEntry>) {
      return (data as List)
              .map((e) => deserialize<_iwya2hja.OwnershipTimelineEntry>(e))
              .toList()
          as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == _is.getType<Map<String, String>?>()) {
      return (data != null
              ? (data as Map).map(
                  (k, v) =>
                      MapEntry(deserialize<String>(k), deserialize<String>(v)),
                )
              : null)
          as T;
    }
    if (t == _is.getType<List<_i05ymb2w.VerificationQuestion>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i05ymb2w.VerificationQuestion>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_io1yqlcf.ReportCard>) {
      return (data as List)
              .map((e) => deserialize<_io1yqlcf.ReportCard>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _izw8z7ou.Greeting => 'Greeting',
      _itoeezoy.AiReportDraft => 'AiReportDraft',
      _i6fgqimh.ContactCard => 'ContactCard',
      _iuncpec1.ContactMessage => 'ContactMessage',
      _ij36xv8n.ContactMessageCard => 'ContactMessageCard',
      _ig7l4kzb.ContactRequest => 'ContactRequest',
      _in52iebb.ContactStatus => 'ContactStatus',
      _im21b726.ItemReport => 'ItemReport',
      _iuzgn2jl.MatchSuggestion => 'MatchSuggestion',
      _ietkmqpa.OwnershipClaim => 'OwnershipClaim',
      _iye7am7t.OwnershipEvent => 'OwnershipEvent',
      _i7eukt34.OwnershipStatus => 'OwnershipStatus',
      _ie9z77zd.OwnershipTimelineEntry => 'OwnershipTimelineEntry',
      _ildhsopi.OwnershipView => 'OwnershipView',
      _im4h5yez.ReportCard => 'ReportCard',
      _i05h2kcj.ReportKind => 'ReportKind',
      _ie09c4o9.ReportStatus => 'ReportStatus',
      _irpzm3li.ReportUploadTarget => 'ReportUploadTarget',
      _ivl601n9.VerificationQuestion => 'VerificationQuestion',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('my_app.', '');
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _itoeezoy.AiReportDraft():
        return 'AiReportDraft';
      case _i6fgqimh.ContactCard():
        return 'ContactCard';
      case _iuncpec1.ContactMessage():
        return 'ContactMessage';
      case _ij36xv8n.ContactMessageCard():
        return 'ContactMessageCard';
      case _ig7l4kzb.ContactRequest():
        return 'ContactRequest';
      case _in52iebb.ContactStatus():
        return 'ContactStatus';
      case _im21b726.ItemReport():
        return 'ItemReport';
      case _iuzgn2jl.MatchSuggestion():
        return 'MatchSuggestion';
      case _ietkmqpa.OwnershipClaim():
        return 'OwnershipClaim';
      case _iye7am7t.OwnershipEvent():
        return 'OwnershipEvent';
      case _i7eukt34.OwnershipStatus():
        return 'OwnershipStatus';
      case _ie9z77zd.OwnershipTimelineEntry():
        return 'OwnershipTimelineEntry';
      case _ildhsopi.OwnershipView():
        return 'OwnershipView';
      case _im4h5yez.ReportCard():
        return 'ReportCard';
      case _i05h2kcj.ReportKind():
        return 'ReportKind';
      case _ie09c4o9.ReportStatus():
        return 'ReportStatus';
      case _irpzm3li.ReportUploadTarget():
        return 'ReportUploadTarget';
      case _ivl601n9.VerificationQuestion():
        return 'VerificationQuestion';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'AiReportDraft') {
      return deserialize<_itoeezoy.AiReportDraft>(data['data']);
    }
    if (dataClassName == 'ContactCard') {
      return deserialize<_i6fgqimh.ContactCard>(data['data']);
    }
    if (dataClassName == 'ContactMessage') {
      return deserialize<_iuncpec1.ContactMessage>(data['data']);
    }
    if (dataClassName == 'ContactMessageCard') {
      return deserialize<_ij36xv8n.ContactMessageCard>(data['data']);
    }
    if (dataClassName == 'ContactRequest') {
      return deserialize<_ig7l4kzb.ContactRequest>(data['data']);
    }
    if (dataClassName == 'ContactStatus') {
      return deserialize<_in52iebb.ContactStatus>(data['data']);
    }
    if (dataClassName == 'ItemReport') {
      return deserialize<_im21b726.ItemReport>(data['data']);
    }
    if (dataClassName == 'MatchSuggestion') {
      return deserialize<_iuzgn2jl.MatchSuggestion>(data['data']);
    }
    if (dataClassName == 'OwnershipClaim') {
      return deserialize<_ietkmqpa.OwnershipClaim>(data['data']);
    }
    if (dataClassName == 'OwnershipEvent') {
      return deserialize<_iye7am7t.OwnershipEvent>(data['data']);
    }
    if (dataClassName == 'OwnershipStatus') {
      return deserialize<_i7eukt34.OwnershipStatus>(data['data']);
    }
    if (dataClassName == 'OwnershipTimelineEntry') {
      return deserialize<_ie9z77zd.OwnershipTimelineEntry>(data['data']);
    }
    if (dataClassName == 'OwnershipView') {
      return deserialize<_ildhsopi.OwnershipView>(data['data']);
    }
    if (dataClassName == 'ReportCard') {
      return deserialize<_im4h5yez.ReportCard>(data['data']);
    }
    if (dataClassName == 'ReportKind') {
      return deserialize<_i05h2kcj.ReportKind>(data['data']);
    }
    if (dataClassName == 'ReportStatus') {
      return deserialize<_ie09c4o9.ReportStatus>(data['data']);
    }
    if (dataClassName == 'ReportUploadTarget') {
      return deserialize<_irpzm3li.ReportUploadTarget>(data['data']);
    }
    if (dataClassName == 'VerificationQuestion') {
      return deserialize<_ivl601n9.VerificationQuestion>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('my_app', this);
    _iacs.Protocol().registerHostProtocol('my_app', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iuncpec1.ContactMessage:
        return _iuncpec1.ContactMessage.t;
      case _ig7l4kzb.ContactRequest:
        return _ig7l4kzb.ContactRequest.t;
      case _im21b726.ItemReport:
        return _im21b726.ItemReport.t;
      case _ietkmqpa.OwnershipClaim:
        return _ietkmqpa.OwnershipClaim.t;
      case _iye7am7t.OwnershipEvent:
        return _iye7am7t.OwnershipEvent.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'my_app';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}

/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:my_app_client/src/protocol/greetings/greeting.dart'
    as _i7zoypt3;
import 'package:my_app_client/src/protocol/reports/ai_report_draft.dart'
    as _iyas326k;
import 'package:my_app_client/src/protocol/reports/contact_card.dart'
    as _ieyzzu0f;
import 'package:my_app_client/src/protocol/reports/contact_message_card.dart'
    as _idz5ygfa;
import 'package:my_app_client/src/protocol/reports/match_suggestion.dart'
    as _iejja9ok;
import 'package:my_app_client/src/protocol/reports/ownership_timeline_entry.dart'
    as _ixzaivej;
import 'package:my_app_client/src/protocol/reports/ownership_view.dart'
    as _i8u5fbwn;
import 'package:my_app_client/src/protocol/reports/report_card.dart'
    as _idbya93x;
import 'package:my_app_client/src/protocol/reports/report_kind.dart'
    as _iegrh7sg;
import 'package:my_app_client/src/protocol/reports/report_status.dart'
    as _ikhu3men;
import 'package:my_app_client/src/protocol/reports/report_upload_target.dart'
    as _iyituu7x;
import 'package:my_app_client/src/protocol/reports/verification_question.dart'
    as _ig1xxd83;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_i7zoypt3.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i7zoypt3.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// {@category Endpoint}
class EndpointContact extends _isc.EndpointRef {
  EndpointContact(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'contact';

  _ida.Future<_ieyzzu0f.ContactCard> send({
    required int reportId,
    required String message,
  }) => caller.callServerEndpoint<_ieyzzu0f.ContactCard>(
    'contact',
    'send',
    {
      'reportId': reportId,
      'message': message,
    },
  );

  _ida.Future<List<_ieyzzu0f.ContactCard>> listMine() =>
      caller.callServerEndpoint<List<_ieyzzu0f.ContactCard>>(
        'contact',
        'listMine',
        {},
      );

  _ida.Future<_ieyzzu0f.ContactCard> respond({
    required int requestId,
    required bool accept,
    required String reply,
  }) => caller.callServerEndpoint<_ieyzzu0f.ContactCard>(
    'contact',
    'respond',
    {
      'requestId': requestId,
      'accept': accept,
      'reply': reply,
    },
  );

  _ida.Future<List<_idz5ygfa.ContactMessageCard>> listMessages(int requestId) =>
      caller.callServerEndpoint<List<_idz5ygfa.ContactMessageCard>>(
        'contact',
        'listMessages',
        {'requestId': requestId},
      );

  _ida.Future<_idz5ygfa.ContactMessageCard> sendMessage({
    required int requestId,
    required String message,
  }) => caller.callServerEndpoint<_idz5ygfa.ContactMessageCard>(
    'contact',
    'sendMessage',
    {
      'requestId': requestId,
      'message': message,
    },
  );
}

/// {@category Endpoint}
class EndpointMatch extends _isc.EndpointRef {
  EndpointMatch(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'match';

  _ida.Future<List<_iejja9ok.MatchSuggestion>> suggestions(
    int reportId, {
    required bool forceRefresh,
  }) => caller.callServerEndpoint<List<_iejja9ok.MatchSuggestion>>(
    'match',
    'suggestions',
    {
      'reportId': reportId,
      'forceRefresh': forceRefresh,
    },
  );
}

/// {@category Endpoint}
class EndpointOwnership extends _isc.EndpointRef {
  EndpointOwnership(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ownership';

  _ida.Future<int> seedDemo() => caller.callServerEndpoint<int>(
    'ownership',
    'seedDemo',
    {},
  );

  _ida.Future<List<_ig1xxd83.VerificationQuestion>> questions(int reportId) =>
      caller.callServerEndpoint<List<_ig1xxd83.VerificationQuestion>>(
        'ownership',
        'questions',
        {'reportId': reportId},
      );

  _ida.Future<_i8u5fbwn.OwnershipView> submit({
    required int reportId,
    required List<String> answers,
    int? relatedLostReportId,
    String? explanation,
    String? evidence,
  }) => caller.callServerEndpoint<_i8u5fbwn.OwnershipView>(
    'ownership',
    'submit',
    {
      'reportId': reportId,
      'answers': answers,
      'relatedLostReportId': relatedLostReportId,
      'explanation': explanation,
      'evidence': evidence,
    },
  );

  _ida.Future<List<_i8u5fbwn.OwnershipView>> mine() =>
      caller.callServerEndpoint<List<_i8u5fbwn.OwnershipView>>(
        'ownership',
        'mine',
        {},
      );

  _ida.Future<List<_i8u5fbwn.OwnershipView>> forFinder(int reportId) =>
      caller.callServerEndpoint<List<_i8u5fbwn.OwnershipView>>(
        'ownership',
        'forFinder',
        {'reportId': reportId},
      );

  _ida.Future<List<_ixzaivej.OwnershipTimelineEntry>> timeline(int claimId) =>
      caller.callServerEndpoint<List<_ixzaivej.OwnershipTimelineEntry>>(
        'ownership',
        'timeline',
        {'claimId': claimId},
      );

  _ida.Future<List<_ixzaivej.OwnershipTimelineEntry>> notifications() =>
      caller.callServerEndpoint<List<_ixzaivej.OwnershipTimelineEntry>>(
        'ownership',
        'notifications',
        {},
      );

  _ida.Future<_i8u5fbwn.OwnershipView> review({
    required int claimId,
    required String action,
    String? notes,
    String? requestMessage,
    bool? verifiedCharacteristics,
    bool? verifiedEvidence,
  }) => caller.callServerEndpoint<_i8u5fbwn.OwnershipView>(
    'ownership',
    'review',
    {
      'claimId': claimId,
      'action': action,
      'notes': notes,
      'requestMessage': requestMessage,
      'verifiedCharacteristics': verifiedCharacteristics,
      'verifiedEvidence': verifiedEvidence,
    },
  );

  _ida.Future<_i8u5fbwn.OwnershipView> respond({
    required int claimId,
    required List<String> answers,
    String? explanation,
    String? evidence,
  }) => caller.callServerEndpoint<_i8u5fbwn.OwnershipView>(
    'ownership',
    'respond',
    {
      'claimId': claimId,
      'answers': answers,
      'explanation': explanation,
      'evidence': evidence,
    },
  );

  _ida.Future<_i8u5fbwn.OwnershipView> dispute(int claimId) =>
      caller.callServerEndpoint<_i8u5fbwn.OwnershipView>(
        'ownership',
        'dispute',
        {'claimId': claimId},
      );
}

/// {@category Endpoint}
class EndpointReport extends _isc.EndpointRef {
  EndpointReport(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'report';

  _ida.Future<_iyituu7x.ReportUploadTarget> getUploadTarget(
    String fileExtension,
  ) => caller.callServerEndpoint<_iyituu7x.ReportUploadTarget>(
    'report',
    'getUploadTarget',
    {'fileExtension': fileExtension},
  );

  _ida.Future<_iyas326k.AiReportDraft> analyzeUploadedPhoto({
    required _iegrh7sg.ReportKind kind,
    required String photoPath,
    String? hint,
  }) => caller.callServerEndpoint<_iyas326k.AiReportDraft>(
    'report',
    'analyzeUploadedPhoto',
    {
      'kind': kind,
      'photoPath': photoPath,
      'hint': hint,
    },
  );

  _ida.Future<_iyas326k.AiReportDraft> assistDraft({
    required _iegrh7sg.ReportKind kind,
    String? title,
    String? description,
    String? category,
    String? color,
    String? locationLabel,
  }) => caller.callServerEndpoint<_iyas326k.AiReportDraft>(
    'report',
    'assistDraft',
    {
      'kind': kind,
      'title': title,
      'description': description,
      'category': category,
      'color': color,
      'locationLabel': locationLabel,
    },
  );

  _ida.Future<_idbya93x.ReportCard> create({
    required _iegrh7sg.ReportKind kind,
    required String title,
    required String description,
    required String category,
    String? color,
    String? locationLabel,
    DateTime? occurredAt,
    String? photoPath,
    String? proofDetail,
    Map<String, String>? aiAttributes,
    List<_ig1xxd83.VerificationQuestion>? verificationQuestions,
  }) => caller.callServerEndpoint<_idbya93x.ReportCard>(
    'report',
    'create',
    {
      'kind': kind,
      'title': title,
      'description': description,
      'category': category,
      'color': color,
      'locationLabel': locationLabel,
      'occurredAt': occurredAt,
      'photoPath': photoPath,
      'proofDetail': proofDetail,
      'aiAttributes': aiAttributes,
      'verificationQuestions': verificationQuestions,
    },
  );

  _ida.Future<List<_idbya93x.ReportCard>> browse({
    _iegrh7sg.ReportKind? kind,
    String? query,
    String? category,
  }) => caller.callServerEndpoint<List<_idbya93x.ReportCard>>(
    'report',
    'browse',
    {
      'kind': kind,
      'query': query,
      'category': category,
    },
  );

  _ida.Future<List<_idbya93x.ReportCard>> mine() =>
      caller.callServerEndpoint<List<_idbya93x.ReportCard>>(
        'report',
        'mine',
        {},
      );

  _ida.Future<String?> getProofDetail(int reportId) =>
      caller.callServerEndpoint<String?>(
        'report',
        'getProofDetail',
        {'reportId': reportId},
      );

  _ida.Future<_idbya93x.ReportCard?> updateStatus(
    int reportId,
    _ikhu3men.ReportStatus status,
  ) => caller.callServerEndpoint<_idbya93x.ReportCard?>(
    'report',
    'updateStatus',
    {
      'reportId': reportId,
      'status': status,
    },
  );

  _ida.Future<bool> close(int reportId) => caller.callServerEndpoint<bool>(
    'report',
    'close',
    {'reportId': reportId},
  );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final EndpointContact contact = EndpointContact(this);

  late final EndpointMatch match = EndpointMatch(this);

  late final EndpointOwnership ownership = EndpointOwnership(this);

  late final EndpointReport report = EndpointReport(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'greeting': greeting,
    'contact': contact,
    'match': match,
    'ownership': ownership,
    'report': report,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}

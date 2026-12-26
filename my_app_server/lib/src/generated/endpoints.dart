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
import 'package:my_app_server/src/generated/reports/report_kind.dart'
    as _ipo5dci3;
import 'package:my_app_server/src/generated/reports/report_status.dart'
    as _ii5u6f5o;
import 'package:my_app_server/src/generated/reports/verification_question.dart'
    as _i05ymb2w;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../reports/contact_endpoint.dart' as _i7j4hl2d;
import '../reports/match_endpoint.dart' as _iutx8a66;
import '../reports/ownership_endpoint.dart' as _is9raky2;
import '../reports/report_endpoint.dart' as _iqte9uvc;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'contact': _i7j4hl2d.ContactEndpoint()
        ..initialize(
          server,
          'contact',
          null,
        ),
      'match': _iutx8a66.MatchEndpoint()
        ..initialize(
          server,
          'match',
          null,
        ),
      'ownership': _is9raky2.OwnershipEndpoint()
        ..initialize(
          server,
          'ownership',
          null,
        ),
      'report': _iqte9uvc.ReportEndpoint()
        ..initialize(
          server,
          'report',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['contact'] = _is.EndpointConnector(
      name: 'contact',
      endpoint: endpoints['contact']!,
      methodConnectors: {
        'send': _is.MethodConnector(
          name: 'send',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'message': _is.ParameterDescription(
              name: 'message',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['contact'] as _i7j4hl2d.ContactEndpoint).send(
                    session,
                    reportId: params['reportId'],
                    message: params['message'],
                  ),
        ),
        'listMine': _is.MethodConnector(
          name: 'listMine',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['contact'] as _i7j4hl2d.ContactEndpoint)
                  .listMine(session),
        ),
        'respond': _is.MethodConnector(
          name: 'respond',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'accept': _is.ParameterDescription(
              name: 'accept',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'reply': _is.ParameterDescription(
              name: 'reply',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['contact'] as _i7j4hl2d.ContactEndpoint).respond(
                    session,
                    requestId: params['requestId'],
                    accept: params['accept'],
                    reply: params['reply'],
                  ),
        ),
        'listMessages': _is.MethodConnector(
          name: 'listMessages',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['contact'] as _i7j4hl2d.ContactEndpoint)
                  .listMessages(
                    session,
                    params['requestId'],
                  ),
        ),
        'sendMessage': _is.MethodConnector(
          name: 'sendMessage',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'message': _is.ParameterDescription(
              name: 'message',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['contact'] as _i7j4hl2d.ContactEndpoint)
                  .sendMessage(
                    session,
                    requestId: params['requestId'],
                    message: params['message'],
                  ),
        ),
      },
    );
    connectors['match'] = _is.EndpointConnector(
      name: 'match',
      endpoint: endpoints['match']!,
      methodConnectors: {
        'suggestions': _is.MethodConnector(
          name: 'suggestions',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'forceRefresh': _is.ParameterDescription(
              name: 'forceRefresh',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['match'] as _iutx8a66.MatchEndpoint).suggestions(
                    session,
                    params['reportId'],
                    forceRefresh: params['forceRefresh'],
                  ),
        ),
      },
    );
    connectors['ownership'] = _is.EndpointConnector(
      name: 'ownership',
      endpoint: endpoints['ownership']!,
      methodConnectors: {
        'seedDemo': _is.MethodConnector(
          name: 'seedDemo',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ownership'] as _is9raky2.OwnershipEndpoint)
                  .seedDemo(session),
        ),
        'questions': _is.MethodConnector(
          name: 'questions',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ownership'] as _is9raky2.OwnershipEndpoint)
                  .questions(
                    session,
                    params['reportId'],
                  ),
        ),
        'submit': _is.MethodConnector(
          name: 'submit',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'answers': _is.ParameterDescription(
              name: 'answers',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
            'relatedLostReportId': _is.ParameterDescription(
              name: 'relatedLostReportId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'explanation': _is.ParameterDescription(
              name: 'explanation',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'evidence': _is.ParameterDescription(
              name: 'evidence',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ownership'] as _is9raky2.OwnershipEndpoint)
                  .submit(
                    session,
                    reportId: params['reportId'],
                    answers: params['answers'],
                    relatedLostReportId: params['relatedLostReportId'],
                    explanation: params['explanation'],
                    evidence: params['evidence'],
                  ),
        ),
        'mine': _is.MethodConnector(
          name: 'mine',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ownership'] as _is9raky2.OwnershipEndpoint)
                  .mine(session),
        ),
        'forFinder': _is.MethodConnector(
          name: 'forFinder',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ownership'] as _is9raky2.OwnershipEndpoint)
                  .forFinder(
                    session,
                    params['reportId'],
                  ),
        ),
        'timeline': _is.MethodConnector(
          name: 'timeline',
          params: {
            'claimId': _is.ParameterDescription(
              name: 'claimId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ownership'] as _is9raky2.OwnershipEndpoint)
                  .timeline(
                    session,
                    params['claimId'],
                  ),
        ),
        'notifications': _is.MethodConnector(
          name: 'notifications',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ownership'] as _is9raky2.OwnershipEndpoint)
                  .notifications(session),
        ),
        'review': _is.MethodConnector(
          name: 'review',
          params: {
            'claimId': _is.ParameterDescription(
              name: 'claimId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'action': _is.ParameterDescription(
              name: 'action',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'requestMessage': _is.ParameterDescription(
              name: 'requestMessage',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'verifiedCharacteristics': _is.ParameterDescription(
              name: 'verifiedCharacteristics',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'verifiedEvidence': _is.ParameterDescription(
              name: 'verifiedEvidence',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ownership'] as _is9raky2.OwnershipEndpoint)
                  .review(
                    session,
                    claimId: params['claimId'],
                    action: params['action'],
                    notes: params['notes'],
                    requestMessage: params['requestMessage'],
                    verifiedCharacteristics: params['verifiedCharacteristics'],
                    verifiedEvidence: params['verifiedEvidence'],
                  ),
        ),
        'respond': _is.MethodConnector(
          name: 'respond',
          params: {
            'claimId': _is.ParameterDescription(
              name: 'claimId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'answers': _is.ParameterDescription(
              name: 'answers',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
            'explanation': _is.ParameterDescription(
              name: 'explanation',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'evidence': _is.ParameterDescription(
              name: 'evidence',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ownership'] as _is9raky2.OwnershipEndpoint)
                  .respond(
                    session,
                    claimId: params['claimId'],
                    answers: params['answers'],
                    explanation: params['explanation'],
                    evidence: params['evidence'],
                  ),
        ),
        'dispute': _is.MethodConnector(
          name: 'dispute',
          params: {
            'claimId': _is.ParameterDescription(
              name: 'claimId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ownership'] as _is9raky2.OwnershipEndpoint)
                  .dispute(
                    session,
                    params['claimId'],
                  ),
        ),
      },
    );
    connectors['report'] = _is.EndpointConnector(
      name: 'report',
      endpoint: endpoints['report']!,
      methodConnectors: {
        'getUploadTarget': _is.MethodConnector(
          name: 'getUploadTarget',
          params: {
            'fileExtension': _is.ParameterDescription(
              name: 'fileExtension',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _iqte9uvc.ReportEndpoint)
                  .getUploadTarget(
                    session,
                    params['fileExtension'],
                  ),
        ),
        'analyzeUploadedPhoto': _is.MethodConnector(
          name: 'analyzeUploadedPhoto',
          params: {
            'kind': _is.ParameterDescription(
              name: 'kind',
              type: _is.getType<_ipo5dci3.ReportKind>(),
              nullable: false,
            ),
            'photoPath': _is.ParameterDescription(
              name: 'photoPath',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'hint': _is.ParameterDescription(
              name: 'hint',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _iqte9uvc.ReportEndpoint)
                  .analyzeUploadedPhoto(
                    session,
                    kind: params['kind'],
                    photoPath: params['photoPath'],
                    hint: params['hint'],
                  ),
        ),
        'assistDraft': _is.MethodConnector(
          name: 'assistDraft',
          params: {
            'kind': _is.ParameterDescription(
              name: 'kind',
              type: _is.getType<_ipo5dci3.ReportKind>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'color': _is.ParameterDescription(
              name: 'color',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'locationLabel': _is.ParameterDescription(
              name: 'locationLabel',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['report'] as _iqte9uvc.ReportEndpoint).assistDraft(
                    session,
                    kind: params['kind'],
                    title: params['title'],
                    description: params['description'],
                    category: params['category'],
                    color: params['color'],
                    locationLabel: params['locationLabel'],
                  ),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'kind': _is.ParameterDescription(
              name: 'kind',
              type: _is.getType<_ipo5dci3.ReportKind>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'color': _is.ParameterDescription(
              name: 'color',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'locationLabel': _is.ParameterDescription(
              name: 'locationLabel',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'occurredAt': _is.ParameterDescription(
              name: 'occurredAt',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'photoPath': _is.ParameterDescription(
              name: 'photoPath',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'proofDetail': _is.ParameterDescription(
              name: 'proofDetail',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'aiAttributes': _is.ParameterDescription(
              name: 'aiAttributes',
              type: _is.getType<Map<String, String>?>(),
              nullable: true,
            ),
            'verificationQuestions': _is.ParameterDescription(
              name: 'verificationQuestions',
              type: _is.getType<List<_i05ymb2w.VerificationQuestion>?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['report'] as _iqte9uvc.ReportEndpoint).create(
                    session,
                    kind: params['kind'],
                    title: params['title'],
                    description: params['description'],
                    category: params['category'],
                    color: params['color'],
                    locationLabel: params['locationLabel'],
                    occurredAt: params['occurredAt'],
                    photoPath: params['photoPath'],
                    proofDetail: params['proofDetail'],
                    aiAttributes: params['aiAttributes'],
                    verificationQuestions: params['verificationQuestions'],
                  ),
        ),
        'browse': _is.MethodConnector(
          name: 'browse',
          params: {
            'kind': _is.ParameterDescription(
              name: 'kind',
              type: _is.getType<_ipo5dci3.ReportKind?>(),
              nullable: true,
            ),
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['report'] as _iqte9uvc.ReportEndpoint).browse(
                    session,
                    kind: params['kind'],
                    query: params['query'],
                    category: params['category'],
                  ),
        ),
        'mine': _is.MethodConnector(
          name: 'mine',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _iqte9uvc.ReportEndpoint).mine(
                session,
              ),
        ),
        'getProofDetail': _is.MethodConnector(
          name: 'getProofDetail',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _iqte9uvc.ReportEndpoint)
                  .getProofDetail(
                    session,
                    params['reportId'],
                  ),
        ),
        'updateStatus': _is.MethodConnector(
          name: 'updateStatus',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_ii5u6f5o.ReportStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _iqte9uvc.ReportEndpoint)
                  .updateStatus(
                    session,
                    params['reportId'],
                    params['status'],
                  ),
        ),
        'close': _is.MethodConnector(
          name: 'close',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['report'] as _iqte9uvc.ReportEndpoint).close(
                    session,
                    params['reportId'],
                  ),
        ),
      },
    );
  }
}

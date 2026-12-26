// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../cognito/aws_cognito_user_pool.dart' show AwsCognitoUserPool;
import '../cognito/aws_cognito_user_pool_client.dart'
    show AwsCognitoUserPoolClient;

/// Sensitive field paths for `aws_cognito_risk_configuration`.
const Set<String> _awsCognitoRiskConfigurationSensitive = <String>{};

/// Typed helper for the `account_takeover_risk_configuration` block of
/// `aws_cognito_risk_configuration` (derived from provider schema).
@immutable
final class CognitoRiskConfigurationAccountTakeoverRiskConfiguration {
  const CognitoRiskConfigurationAccountTakeoverRiskConfiguration({
    required this.actions,
    this.notifyConfiguration,
  });

  final CognitoRiskConfigurationAccountTakeoverRiskConfigurationActions actions;

  final CognitoRiskConfigurationNotifyConfiguration? notifyConfiguration;

  @internal
  Map<String, Object?> encode() => {
    'actions': actions.encode(),
    'notify_configuration': ?notifyConfiguration?.encode(),
  };
}

/// Typed helper for the `account_takeover_risk_configuration.actions` block of
/// `aws_cognito_risk_configuration` (derived from provider schema).
@immutable
final class CognitoRiskConfigurationAccountTakeoverRiskConfigurationActions {
  const CognitoRiskConfigurationAccountTakeoverRiskConfigurationActions({
    this.highAction,
    this.lowAction,
    this.mediumAction,
  });

  final CognitoRiskConfigurationHighAction? highAction;

  final CognitoRiskConfigurationLowAction? lowAction;

  final CognitoRiskConfigurationMediumAction? mediumAction;

  @internal
  Map<String, Object?> encode() => {
    'high_action': ?highAction?.encode(),
    'low_action': ?lowAction?.encode(),
    'medium_action': ?mediumAction?.encode(),
  };
}

/// Typed helper for the `account_takeover_risk_configuration.actions.high_action` block of
/// `aws_cognito_risk_configuration` (derived from provider schema).
@immutable
final class CognitoRiskConfigurationHighAction {
  const CognitoRiskConfigurationHighAction({
    required this.eventAction,
    required this.notify,
  });

  final CognitoRiskConfigurationHighActionEventAction eventAction;

  final TfArg<bool> notify;

  @internal
  Map<String, Object?> encode() => {
    'event_action': eventAction.toTfJson(),
    'notify': notify.toTfJson(),
  };
}

/// `event_action` — derived from the provider schema description.
extension type const CognitoRiskConfigurationHighActionEventAction._(
  TfArg<String> _
)
    implements TfArg<String> {
  CognitoRiskConfigurationHighActionEventAction.variable(String name)
    : this._(TfArg.variable(name));
  CognitoRiskConfigurationHighActionEventAction.expression(String template)
    : this._(TfArg.expression(template));
  const CognitoRiskConfigurationHighActionEventAction.arg(TfArg<String> arg)
    : this._(arg);

  static const block = CognitoRiskConfigurationHighActionEventAction._(
    TfArgLiteral('BLOCK'),
  );
  static const mfaIfConfigured =
      CognitoRiskConfigurationHighActionEventAction._(
        TfArgLiteral('MFA_IF_CONFIGURED'),
      );
  static const mfaRequired = CognitoRiskConfigurationHighActionEventAction._(
    TfArgLiteral('MFA_REQUIRED'),
  );
  static const noAction = CognitoRiskConfigurationHighActionEventAction._(
    TfArgLiteral('NO_ACTION'),
  );

  static const List<CognitoRiskConfigurationHighActionEventAction> values = [
    block,
    mfaIfConfigured,
    mfaRequired,
    noAction,
  ];
}

/// Typed helper for the `account_takeover_risk_configuration.actions.low_action` block of
/// `aws_cognito_risk_configuration` (derived from provider schema).
@immutable
final class CognitoRiskConfigurationLowAction {
  const CognitoRiskConfigurationLowAction({
    required this.eventAction,
    required this.notify,
  });

  final CognitoRiskConfigurationHighActionEventAction eventAction;

  final TfArg<bool> notify;

  @internal
  Map<String, Object?> encode() => {
    'event_action': eventAction.toTfJson(),
    'notify': notify.toTfJson(),
  };
}

/// Typed helper for the `account_takeover_risk_configuration.actions.medium_action` block of
/// `aws_cognito_risk_configuration` (derived from provider schema).
@immutable
final class CognitoRiskConfigurationMediumAction {
  const CognitoRiskConfigurationMediumAction({
    required this.eventAction,
    required this.notify,
  });

  final CognitoRiskConfigurationHighActionEventAction eventAction;

  final TfArg<bool> notify;

  @internal
  Map<String, Object?> encode() => {
    'event_action': eventAction.toTfJson(),
    'notify': notify.toTfJson(),
  };
}

/// Typed helper for the `account_takeover_risk_configuration.notify_configuration` block of
/// `aws_cognito_risk_configuration` (derived from provider schema).
@immutable
final class CognitoRiskConfigurationNotifyConfiguration {
  const CognitoRiskConfigurationNotifyConfiguration({
    this.from,
    this.replyTo,
    required this.sourceArn,
    this.blockEmail,
    this.mfaEmail,
    this.noActionEmail,
  });

  final TfArg<String>? from;

  final TfArg<String>? replyTo;

  final TfArg<String> sourceArn;

  final CognitoRiskConfigurationBlockEmail? blockEmail;

  final CognitoRiskConfigurationMfaEmail? mfaEmail;

  final CognitoRiskConfigurationNoActionEmail? noActionEmail;

  @internal
  Map<String, Object?> encode() => {
    'from': ?from?.toTfJson(),
    'reply_to': ?replyTo?.toTfJson(),
    'source_arn': sourceArn.toTfJson(),
    'block_email': ?blockEmail?.encode(),
    'mfa_email': ?mfaEmail?.encode(),
    'no_action_email': ?noActionEmail?.encode(),
  };
}

/// Typed helper for the `account_takeover_risk_configuration.notify_configuration.block_email` block of
/// `aws_cognito_risk_configuration` (derived from provider schema).
@immutable
final class CognitoRiskConfigurationBlockEmail {
  const CognitoRiskConfigurationBlockEmail({
    required this.htmlBody,
    required this.subject,
    required this.textBody,
  });

  final TfArg<String> htmlBody;

  final TfArg<String> subject;

  final TfArg<String> textBody;

  @internal
  Map<String, Object?> encode() => {
    'html_body': htmlBody.toTfJson(),
    'subject': subject.toTfJson(),
    'text_body': textBody.toTfJson(),
  };
}

/// Typed helper for the `account_takeover_risk_configuration.notify_configuration.mfa_email` block of
/// `aws_cognito_risk_configuration` (derived from provider schema).
@immutable
final class CognitoRiskConfigurationMfaEmail {
  const CognitoRiskConfigurationMfaEmail({
    required this.htmlBody,
    required this.subject,
    required this.textBody,
  });

  final TfArg<String> htmlBody;

  final TfArg<String> subject;

  final TfArg<String> textBody;

  @internal
  Map<String, Object?> encode() => {
    'html_body': htmlBody.toTfJson(),
    'subject': subject.toTfJson(),
    'text_body': textBody.toTfJson(),
  };
}

/// Typed helper for the `account_takeover_risk_configuration.notify_configuration.no_action_email` block of
/// `aws_cognito_risk_configuration` (derived from provider schema).
@immutable
final class CognitoRiskConfigurationNoActionEmail {
  const CognitoRiskConfigurationNoActionEmail({
    required this.htmlBody,
    required this.subject,
    required this.textBody,
  });

  final TfArg<String> htmlBody;

  final TfArg<String> subject;

  final TfArg<String> textBody;

  @internal
  Map<String, Object?> encode() => {
    'html_body': htmlBody.toTfJson(),
    'subject': subject.toTfJson(),
    'text_body': textBody.toTfJson(),
  };
}

/// Typed helper for the `compromised_credentials_risk_configuration` block of
/// `aws_cognito_risk_configuration` (derived from provider schema).
@immutable
final class CognitoRiskConfigurationCompromisedCredentialsRiskConfiguration {
  const CognitoRiskConfigurationCompromisedCredentialsRiskConfiguration({
    this.eventFilter,
    required this.actions,
  });

  final List<CognitoRiskConfigurationEventFilter>? eventFilter;

  final CognitoRiskConfigurationCompromisedCredentialsRiskConfigurationActions
  actions;

  @internal
  Map<String, Object?> encode() => {
    'event_filter': ?eventFilter?.toTfJson(),
    'actions': actions.encode(),
  };
}

/// `event_filter` — derived from the provider schema description.
extension type const CognitoRiskConfigurationEventFilter._(TfArg<String> _)
    implements TfArg<String> {
  CognitoRiskConfigurationEventFilter.variable(String name)
    : this._(TfArg.variable(name));
  CognitoRiskConfigurationEventFilter.expression(String template)
    : this._(TfArg.expression(template));
  const CognitoRiskConfigurationEventFilter.arg(TfArg<String> arg)
    : this._(arg);
  CognitoRiskConfigurationEventFilter.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const signIn = CognitoRiskConfigurationEventFilter._(
    TfArgLiteral('SIGN_IN'),
  );
  static const passwordChange = CognitoRiskConfigurationEventFilter._(
    TfArgLiteral('PASSWORD_CHANGE'),
  );
  static const signUp = CognitoRiskConfigurationEventFilter._(
    TfArgLiteral('SIGN_UP'),
  );

  static const List<CognitoRiskConfigurationEventFilter> values = [
    signIn,
    passwordChange,
    signUp,
  ];
}

/// Typed helper for the `compromised_credentials_risk_configuration.actions` block of
/// `aws_cognito_risk_configuration` (derived from provider schema).
@immutable
final class CognitoRiskConfigurationCompromisedCredentialsRiskConfigurationActions {
  const CognitoRiskConfigurationCompromisedCredentialsRiskConfigurationActions({
    required this.eventAction,
  });

  final CognitoRiskConfigurationEventAction eventAction;

  @internal
  Map<String, Object?> encode() => {'event_action': eventAction.toTfJson()};
}

/// `event_action` — derived from the provider schema description.
extension type const CognitoRiskConfigurationEventAction._(TfArg<String> _)
    implements TfArg<String> {
  CognitoRiskConfigurationEventAction.variable(String name)
    : this._(TfArg.variable(name));
  CognitoRiskConfigurationEventAction.expression(String template)
    : this._(TfArg.expression(template));
  const CognitoRiskConfigurationEventAction.arg(TfArg<String> arg)
    : this._(arg);

  static const block = CognitoRiskConfigurationEventAction._(
    TfArgLiteral('BLOCK'),
  );
  static const noAction = CognitoRiskConfigurationEventAction._(
    TfArgLiteral('NO_ACTION'),
  );

  static const List<CognitoRiskConfigurationEventAction> values = [
    block,
    noAction,
  ];
}

/// Typed helper for the `risk_exception_configuration` block of
/// `aws_cognito_risk_configuration` (derived from provider schema).
@immutable
final class CognitoRiskConfigurationRiskExceptionConfiguration {
  const CognitoRiskConfigurationRiskExceptionConfiguration({
    this.blockedIpRangeList,
    this.skippedIpRangeList,
  });

  final TfArg<List<String>>? blockedIpRangeList;

  final TfArg<List<String>>? skippedIpRangeList;

  @internal
  Map<String, Object?> encode() => {
    'blocked_ip_range_list': ?blockedIpRangeList?.toTfJson(),
    'skipped_ip_range_list': ?skippedIpRangeList?.toTfJson(),
  };
}

/// Factory wrapper for `aws_cognito_risk_configuration`.
final class AwsCognitoRiskConfiguration extends Resource {
  AwsCognitoRiskConfiguration(
    super.localName, {
    RefTo<AwsCognitoUserPoolClient>? clientId,
    TfArg<String>? region,
    required RefTo<AwsCognitoUserPool> userPoolId,
    CognitoRiskConfigurationAccountTakeoverRiskConfiguration?
    accountTakeoverRiskConfiguration,
    CognitoRiskConfigurationCompromisedCredentialsRiskConfiguration?
    compromisedCredentialsRiskConfiguration,
    CognitoRiskConfigurationRiskExceptionConfiguration?
    riskExceptionConfiguration,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'client_id': ?clientId?.encodeAs('id'),
           'region': ?region,
           'user_pool_id': userPoolId.encodeAs('id'),
           if (accountTakeoverRiskConfiguration != null)
             'account_takeover_risk_configuration': TfArg.literal(
               accountTakeoverRiskConfiguration.encode(),
             ),
           if (compromisedCredentialsRiskConfiguration != null)
             'compromised_credentials_risk_configuration': TfArg.literal(
               compromisedCredentialsRiskConfiguration.encode(),
             ),
           if (riskExceptionConfiguration != null)
             'risk_exception_configuration': TfArg.literal(
               riskExceptionConfiguration.encode(),
             ),
         },
       );

  static const String tfType = 'aws_cognito_risk_configuration';

  @override
  Set<String> get sensitiveFields => _awsCognitoRiskConfigurationSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsCognitoRiskConfiguration>`.
  RefTo<AwsCognitoRiskConfiguration> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `client_id` attribute.
  TfRef<String> get clientId => TfRef.attribute<String>(this, 'client_id');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `user_pool_id` attribute.
  TfRef<String> get userPoolId => TfRef.attribute<String>(this, 'user_pool_id');
}

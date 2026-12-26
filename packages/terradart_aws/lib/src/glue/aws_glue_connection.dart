// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../ec2/aws_security_group.dart' show AwsSecurityGroup;
import '../ec2/aws_subnet.dart' show AwsSubnet;
import '../kms/aws_kms_key.dart' show AwsKmsKey;
import '../secretsmanager/aws_secretsmanager_secret.dart'
    show AwsSecretsmanagerSecret;

/// Sensitive field paths for `aws_glue_connection`.
const Set<String> _awsGlueConnectionSensitive = <String>{
  'athena_properties',
  'authentication_configuration.basic_authentication_credentials.password',
  'authentication_configuration.custom_authentication_credentials',
  'authentication_configuration.oauth2_properties.authorization_code_properties.authorization_code',
  'authentication_configuration.oauth2_properties.oauth2_credentials.access_token',
  'authentication_configuration.oauth2_properties.oauth2_credentials.jwt_token',
  'authentication_configuration.oauth2_properties.oauth2_credentials.refresh_token',
  'authentication_configuration.oauth2_properties.oauth2_credentials.user_managed_client_application_client_secret',
  'authentication_configuration.oauth2_properties.token_url_parameters_map',
  'connection_properties',
};

/// Glue Connection enum for `connection_type`.
extension type const GlueConnectionType._(TfArg<String> _)
    implements TfArg<String> {
  GlueConnectionType.variable(String name) : this._(TfArg.variable(name));
  GlueConnectionType.expression(String template)
    : this._(TfArg.expression(template));
  const GlueConnectionType.arg(TfArg<String> arg) : this._(arg);

  static const jdbc = GlueConnectionType._(TfArgLiteral('JDBC'));
  static const sftp = GlueConnectionType._(TfArgLiteral('SFTP'));
  static const mongodb = GlueConnectionType._(TfArgLiteral('MONGODB'));
  static const kafka = GlueConnectionType._(TfArgLiteral('KAFKA'));
  static const network = GlueConnectionType._(TfArgLiteral('NETWORK'));
  static const marketplace = GlueConnectionType._(TfArgLiteral('MARKETPLACE'));
  static const custom = GlueConnectionType._(TfArgLiteral('CUSTOM'));
  static const salesforce = GlueConnectionType._(TfArgLiteral('SALESFORCE'));
  static const viewValidationRedshift = GlueConnectionType._(
    TfArgLiteral('VIEW_VALIDATION_REDSHIFT'),
  );
  static const viewValidationAthena = GlueConnectionType._(
    TfArgLiteral('VIEW_VALIDATION_ATHENA'),
  );
  static const googleads = GlueConnectionType._(TfArgLiteral('GOOGLEADS'));
  static const googlesheets = GlueConnectionType._(
    TfArgLiteral('GOOGLESHEETS'),
  );
  static const googleanalytics4 = GlueConnectionType._(
    TfArgLiteral('GOOGLEANALYTICS4'),
  );
  static const servicenow = GlueConnectionType._(TfArgLiteral('SERVICENOW'));
  static const marketo = GlueConnectionType._(TfArgLiteral('MARKETO'));
  static const sapodata = GlueConnectionType._(TfArgLiteral('SAPODATA'));
  static const zendesk = GlueConnectionType._(TfArgLiteral('ZENDESK'));
  static const jiracloud = GlueConnectionType._(TfArgLiteral('JIRACLOUD'));
  static const netsuiteerp = GlueConnectionType._(TfArgLiteral('NETSUITEERP'));
  static const hubspot = GlueConnectionType._(TfArgLiteral('HUBSPOT'));
  static const facebookads = GlueConnectionType._(TfArgLiteral('FACEBOOKADS'));
  static const instagramads = GlueConnectionType._(
    TfArgLiteral('INSTAGRAMADS'),
  );
  static const zohocrm = GlueConnectionType._(TfArgLiteral('ZOHOCRM'));
  static const salesforcepardot = GlueConnectionType._(
    TfArgLiteral('SALESFORCEPARDOT'),
  );
  static const salesforcemarketingcloud = GlueConnectionType._(
    TfArgLiteral('SALESFORCEMARKETINGCLOUD'),
  );
  static const adobeanalytics = GlueConnectionType._(
    TfArgLiteral('ADOBEANALYTICS'),
  );
  static const slack = GlueConnectionType._(TfArgLiteral('SLACK'));
  static const linkedin = GlueConnectionType._(TfArgLiteral('LINKEDIN'));
  static const mixpanel = GlueConnectionType._(TfArgLiteral('MIXPANEL'));
  static const asana = GlueConnectionType._(TfArgLiteral('ASANA'));
  static const stripe = GlueConnectionType._(TfArgLiteral('STRIPE'));
  static const smartsheet = GlueConnectionType._(TfArgLiteral('SMARTSHEET'));
  static const datadog = GlueConnectionType._(TfArgLiteral('DATADOG'));
  static const woocommerce = GlueConnectionType._(TfArgLiteral('WOOCOMMERCE'));
  static const intercom = GlueConnectionType._(TfArgLiteral('INTERCOM'));
  static const snapchatads = GlueConnectionType._(TfArgLiteral('SNAPCHATADS'));
  static const paypal = GlueConnectionType._(TfArgLiteral('PAYPAL'));
  static const quickbooks = GlueConnectionType._(TfArgLiteral('QUICKBOOKS'));
  static const facebookpageinsights = GlueConnectionType._(
    TfArgLiteral('FACEBOOKPAGEINSIGHTS'),
  );
  static const freshdesk = GlueConnectionType._(TfArgLiteral('FRESHDESK'));
  static const twilio = GlueConnectionType._(TfArgLiteral('TWILIO'));
  static const docusignmonitor = GlueConnectionType._(
    TfArgLiteral('DOCUSIGNMONITOR'),
  );
  static const freshsales = GlueConnectionType._(TfArgLiteral('FRESHSALES'));
  static const zoom = GlueConnectionType._(TfArgLiteral('ZOOM'));
  static const googlesearchconsole = GlueConnectionType._(
    TfArgLiteral('GOOGLESEARCHCONSOLE'),
  );
  static const salesforcecommercecloud = GlueConnectionType._(
    TfArgLiteral('SALESFORCECOMMERCECLOUD'),
  );
  static const sapconcur = GlueConnectionType._(TfArgLiteral('SAPCONCUR'));
  static const dynatrace = GlueConnectionType._(TfArgLiteral('DYNATRACE'));
  static const microsoftdynamic365financeandops = GlueConnectionType._(
    TfArgLiteral('MICROSOFTDYNAMIC365FINANCEANDOPS'),
  );
  static const microsoftteams = GlueConnectionType._(
    TfArgLiteral('MICROSOFTTEAMS'),
  );
  static const blackbaudraiseredgenxt = GlueConnectionType._(
    TfArgLiteral('BLACKBAUDRAISEREDGENXT'),
  );
  static const mailchimp = GlueConnectionType._(TfArgLiteral('MAILCHIMP'));
  static const gitlab = GlueConnectionType._(TfArgLiteral('GITLAB'));
  static const pendo = GlueConnectionType._(TfArgLiteral('PENDO'));
  static const productboard = GlueConnectionType._(
    TfArgLiteral('PRODUCTBOARD'),
  );
  static const circleci = GlueConnectionType._(TfArgLiteral('CIRCLECI'));
  static const pipedive = GlueConnectionType._(TfArgLiteral('PIPEDIVE'));
  static const sendgrid = GlueConnectionType._(TfArgLiteral('SENDGRID'));
  static const azurecosmos = GlueConnectionType._(TfArgLiteral('AZURECOSMOS'));
  static const azuresql = GlueConnectionType._(TfArgLiteral('AZURESQL'));
  static const bigquery = GlueConnectionType._(TfArgLiteral('BIGQUERY'));
  static const blackbaud = GlueConnectionType._(TfArgLiteral('BLACKBAUD'));
  static const clouderahive = GlueConnectionType._(
    TfArgLiteral('CLOUDERAHIVE'),
  );
  static const clouderaimpala = GlueConnectionType._(
    TfArgLiteral('CLOUDERAIMPALA'),
  );
  static const cloudwatch = GlueConnectionType._(TfArgLiteral('CLOUDWATCH'));
  static const cloudwatchmetrics = GlueConnectionType._(
    TfArgLiteral('CLOUDWATCHMETRICS'),
  );
  static const cmdb = GlueConnectionType._(TfArgLiteral('CMDB'));
  static const datalakegen2 = GlueConnectionType._(
    TfArgLiteral('DATALAKEGEN2'),
  );
  static const db2 = GlueConnectionType._(TfArgLiteral('DB2'));
  static const db2as400 = GlueConnectionType._(TfArgLiteral('DB2AS400'));
  static const documentdb = GlueConnectionType._(TfArgLiteral('DOCUMENTDB'));
  static const domo = GlueConnectionType._(TfArgLiteral('DOMO'));
  static const dynamodb = GlueConnectionType._(TfArgLiteral('DYNAMODB'));
  static const googlecloudstorage = GlueConnectionType._(
    TfArgLiteral('GOOGLECLOUDSTORAGE'),
  );
  static const hbase = GlueConnectionType._(TfArgLiteral('HBASE'));
  static const kustomer = GlueConnectionType._(TfArgLiteral('KUSTOMER'));
  static const microsoftdynamics365crm = GlueConnectionType._(
    TfArgLiteral('MICROSOFTDYNAMICS365CRM'),
  );
  static const monday = GlueConnectionType._(TfArgLiteral('MONDAY'));
  static const mysql = GlueConnectionType._(TfArgLiteral('MYSQL'));
  static const okta = GlueConnectionType._(TfArgLiteral('OKTA'));
  static const opensearch = GlueConnectionType._(TfArgLiteral('OPENSEARCH'));
  static const oracle = GlueConnectionType._(TfArgLiteral('ORACLE'));
  static const pipedrive = GlueConnectionType._(TfArgLiteral('PIPEDRIVE'));
  static const postgresql = GlueConnectionType._(TfArgLiteral('POSTGRESQL'));
  static const saphana = GlueConnectionType._(TfArgLiteral('SAPHANA'));
  static const sqlserver = GlueConnectionType._(TfArgLiteral('SQLSERVER'));
  static const synapse = GlueConnectionType._(TfArgLiteral('SYNAPSE'));
  static const teradata = GlueConnectionType._(TfArgLiteral('TERADATA'));
  static const teradatanos = GlueConnectionType._(TfArgLiteral('TERADATANOS'));
  static const timestream = GlueConnectionType._(TfArgLiteral('TIMESTREAM'));
  static const tpcds = GlueConnectionType._(TfArgLiteral('TPCDS'));
  static const vertica = GlueConnectionType._(TfArgLiteral('VERTICA'));
  static const snowflake = GlueConnectionType._(TfArgLiteral('SNOWFLAKE'));

  static const List<GlueConnectionType> values = [
    jdbc,
    sftp,
    mongodb,
    kafka,
    network,
    marketplace,
    custom,
    salesforce,
    viewValidationRedshift,
    viewValidationAthena,
    googleads,
    googlesheets,
    googleanalytics4,
    servicenow,
    marketo,
    sapodata,
    zendesk,
    jiracloud,
    netsuiteerp,
    hubspot,
    facebookads,
    instagramads,
    zohocrm,
    salesforcepardot,
    salesforcemarketingcloud,
    adobeanalytics,
    slack,
    linkedin,
    mixpanel,
    asana,
    stripe,
    smartsheet,
    datadog,
    woocommerce,
    intercom,
    snapchatads,
    paypal,
    quickbooks,
    facebookpageinsights,
    freshdesk,
    twilio,
    docusignmonitor,
    freshsales,
    zoom,
    googlesearchconsole,
    salesforcecommercecloud,
    sapconcur,
    dynatrace,
    microsoftdynamic365financeandops,
    microsoftteams,
    blackbaudraiseredgenxt,
    mailchimp,
    gitlab,
    pendo,
    productboard,
    circleci,
    pipedive,
    sendgrid,
    azurecosmos,
    azuresql,
    bigquery,
    blackbaud,
    clouderahive,
    clouderaimpala,
    cloudwatch,
    cloudwatchmetrics,
    cmdb,
    datalakegen2,
    db2,
    db2as400,
    documentdb,
    domo,
    dynamodb,
    googlecloudstorage,
    hbase,
    kustomer,
    microsoftdynamics365crm,
    monday,
    mysql,
    okta,
    opensearch,
    oracle,
    pipedrive,
    postgresql,
    saphana,
    sqlserver,
    synapse,
    teradata,
    teradatanos,
    timestream,
    tpcds,
    vertica,
    snowflake,
  ];
}

/// Typed helper for the `authentication_configuration` block of
/// `aws_glue_connection` (derived from provider schema).
@immutable
final class GlueConnectionAuthenticationConfiguration {
  const GlueConnectionAuthenticationConfiguration({
    required this.authenticationType,
    this.customAuthenticationCredentials,
    this.kmsKeyArn,
    this.secretArn,
    this.basicAuthenticationCredentials,
    this.oauth2Properties,
  });

  final TfArg<String> authenticationType;

  final Sensitive<Map<String, String>>? customAuthenticationCredentials;

  final RefTo<AwsKmsKey>? kmsKeyArn;

  final RefTo<AwsSecretsmanagerSecret>? secretArn;

  final GlueConnectionBasicAuthenticationCredentials?
  basicAuthenticationCredentials;

  final GlueConnectionOauth2Properties? oauth2Properties;

  @internal
  Map<String, Object?> encode() => {
    'authentication_type': authenticationType.toTfJson(),
    'custom_authentication_credentials': ?customAuthenticationCredentials
        ?.toTfJson(),
    'kms_key_arn': ?kmsKeyArn?.encodeAs('arn').toTfJson(),
    'secret_arn': ?secretArn?.encodeAs('arn').toTfJson(),
    'basic_authentication_credentials': ?basicAuthenticationCredentials
        ?.encode(),
    'oauth2_properties': ?oauth2Properties?.encode(),
  };
}

/// Typed helper for the `authentication_configuration.basic_authentication_credentials` block of
/// `aws_glue_connection` (derived from provider schema).
@immutable
final class GlueConnectionBasicAuthenticationCredentials {
  const GlueConnectionBasicAuthenticationCredentials({
    required this.password,
    required this.username,
  });

  final Sensitive<String> password;

  final TfArg<String> username;

  @internal
  Map<String, Object?> encode() => {
    'password': password.toTfJson(),
    'username': username.toTfJson(),
  };
}

/// Typed helper for the `authentication_configuration.oauth2_properties` block of
/// `aws_glue_connection` (derived from provider schema).
@immutable
final class GlueConnectionOauth2Properties {
  const GlueConnectionOauth2Properties({
    this.oauth2GrantType,
    this.tokenUrl,
    this.tokenUrlParametersMap,
    this.authorizationCodeProperties,
    this.oauth2ClientApplication,
    this.oauth2Credentials,
  });

  final TfArg<String>? oauth2GrantType;

  final TfArg<String>? tokenUrl;

  final Sensitive<Map<String, String>>? tokenUrlParametersMap;

  final GlueConnectionAuthorizationCodeProperties? authorizationCodeProperties;

  final GlueConnectionOauth2ClientApplication? oauth2ClientApplication;

  final GlueConnectionOauth2Credentials? oauth2Credentials;

  @internal
  Map<String, Object?> encode() => {
    'oauth2_grant_type': ?oauth2GrantType?.toTfJson(),
    'token_url': ?tokenUrl?.toTfJson(),
    'token_url_parameters_map': ?tokenUrlParametersMap?.toTfJson(),
    'authorization_code_properties': ?authorizationCodeProperties?.encode(),
    'oauth2_client_application': ?oauth2ClientApplication?.encode(),
    'oauth2_credentials': ?oauth2Credentials?.encode(),
  };
}

/// Typed helper for the `authentication_configuration.oauth2_properties.authorization_code_properties` block of
/// `aws_glue_connection` (derived from provider schema).
@immutable
final class GlueConnectionAuthorizationCodeProperties {
  const GlueConnectionAuthorizationCodeProperties({
    required this.authorizationCode,
    required this.redirectUri,
  });

  final Sensitive<String> authorizationCode;

  final TfArg<String> redirectUri;

  @internal
  Map<String, Object?> encode() => {
    'authorization_code': authorizationCode.toTfJson(),
    'redirect_uri': redirectUri.toTfJson(),
  };
}

/// Typed helper for the `authentication_configuration.oauth2_properties.oauth2_client_application` block of
/// `aws_glue_connection` (derived from provider schema).
@immutable
final class GlueConnectionOauth2ClientApplication {
  const GlueConnectionOauth2ClientApplication({
    this.awsManagedClientApplicationReference,
    this.userManagedClientApplicationClientId,
  });

  final TfArg<String>? awsManagedClientApplicationReference;

  final TfArg<String>? userManagedClientApplicationClientId;

  @internal
  Map<String, Object?> encode() => {
    'aws_managed_client_application_reference':
        ?awsManagedClientApplicationReference?.toTfJson(),
    'user_managed_client_application_client_id':
        ?userManagedClientApplicationClientId?.toTfJson(),
  };
}

/// Typed helper for the `authentication_configuration.oauth2_properties.oauth2_credentials` block of
/// `aws_glue_connection` (derived from provider schema).
@immutable
final class GlueConnectionOauth2Credentials {
  const GlueConnectionOauth2Credentials({
    this.accessToken,
    this.jwtToken,
    this.refreshToken,
    this.userManagedClientApplicationClientSecret,
  });

  final Sensitive<String>? accessToken;

  final Sensitive<String>? jwtToken;

  final Sensitive<String>? refreshToken;

  final Sensitive<String>? userManagedClientApplicationClientSecret;

  @internal
  Map<String, Object?> encode() => {
    'access_token': ?accessToken?.toTfJson(),
    'jwt_token': ?jwtToken?.toTfJson(),
    'refresh_token': ?refreshToken?.toTfJson(),
    'user_managed_client_application_client_secret':
        ?userManagedClientApplicationClientSecret?.toTfJson(),
  };
}

/// Typed helper for the `physical_connection_requirements` block of
/// `aws_glue_connection` (derived from provider schema).
@immutable
final class GlueConnectionPhysicalConnectionRequirements {
  const GlueConnectionPhysicalConnectionRequirements({
    this.availabilityZone,
    this.securityGroupIdList,
    this.subnetId,
  });

  final TfArg<String>? availabilityZone;

  final TfArg<List<RefTo<AwsSecurityGroup>>>? securityGroupIdList;

  final RefTo<AwsSubnet>? subnetId;

  @internal
  Map<String, Object?> encode() => {
    'availability_zone': ?availabilityZone?.toTfJson(),
    'security_group_id_list': ?securityGroupIdList?.encodeAs('id').toTfJson(),
    'subnet_id': ?subnetId?.encodeAs('id').toTfJson(),
  };
}

/// Factory wrapper for `aws_glue_connection`.
final class AwsGlueConnection extends Resource {
  AwsGlueConnection(
    super.localName, {
    Sensitive<Map<String, String>>? athenaProperties,
    TfArg<String>? catalogId,
    Sensitive<Map<String, String>>? connectionProperties,
    GlueConnectionType? connectionType,
    TfArg<String>? description,
    TfArg<List<String>>? matchCriteria,
    required TfArg<String> name,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    GlueConnectionAuthenticationConfiguration? authenticationConfiguration,
    GlueConnectionPhysicalConnectionRequirements?
    physicalConnectionRequirements,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'athena_properties': ?athenaProperties,
           'catalog_id': ?catalogId,
           'connection_properties': ?connectionProperties,
           'connection_type': ?connectionType,
           'description': ?description,
           'match_criteria': ?matchCriteria,
           'name': name,
           'region': ?region,
           'tags': ?tags,
           if (authenticationConfiguration != null)
             'authentication_configuration': TfArg.literal(
               authenticationConfiguration.encode(),
             ),
           if (physicalConnectionRequirements != null)
             'physical_connection_requirements': TfArg.literal(
               physicalConnectionRequirements.encode(),
             ),
         },
       );

  static const String tfType = 'aws_glue_connection';

  @override
  Set<String> get sensitiveFields => _awsGlueConnectionSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsGlueConnection>`.
  RefTo<AwsGlueConnection> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `athena_properties` attribute.
  TfRef<Map<String, String>> get athenaProperties =>
      TfRef.attribute<Map<String, String>>(this, 'athena_properties');

  /// Reference to `catalog_id` attribute.
  TfRef<String> get catalogId => TfRef.attribute<String>(this, 'catalog_id');

  /// Reference to `connection_properties` attribute.
  TfRef<Map<String, String>> get connectionProperties =>
      TfRef.attribute<Map<String, String>>(this, 'connection_properties');

  /// Reference to `connection_type` attribute.
  TfRef<String> get connectionType =>
      TfRef.attribute<String>(this, 'connection_type');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `match_criteria` attribute.
  TfRef<List<String>> get matchCriteria =>
      TfRef.attribute<List<String>>(this, 'match_criteria');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');
}

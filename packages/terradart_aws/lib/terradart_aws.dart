// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
/// Curated **AWS** surface for Terradart (`hashicorp/aws` Terraform
/// provider, pinned exactly at `kAwsProviderVersionConstraint`).
///
/// The catalog at that pin is filled: every resource and data source in
/// the schema has a typed factory, and nested blocks are Dart helper
/// classes. Six resources whose nesting runs 14 levels deep
/// (`aws_wafv2_web_acl`, `aws_wafv2_web_acl_rule`, `aws_wafv2_rule_group`,
/// `aws_quicksight_analysis`, `aws_quicksight_dashboard`,
/// `aws_quicksight_template`) take those blocks as
/// `TfArg<Map<String, dynamic>>` for now. The weekly schema bump gives
/// every name a later pin adds a factory with a default override.
/// Credentials never appear in synth output:
/// authentication happens at apply time via the AWS SDK credential chain
/// (`AWS_*` environment variables, shared config, or an instance role).
///
/// This umbrella re-exports every per-service barrel. Prefer the
/// per-service imports in new code.
///
/// ## Writing arguments
///
/// <!-- argument-rules:start -->
/// Pick the form by where the value comes from. The argument's type tells you which forms it takes, and a dot shorthand (`.literal`, `.new`, `.providedAl2023`) names the constructor of that type.
///
/// | The value is | Write |
/// |---|---|
/// | a plain Dart value: a string, a number, a bool, or a list or map of them | `.literal(...)` |
/// | another resource of this Stack (a `RefTo<R>` input) | its `ref` |
/// | one attribute of another block | its getter |
/// | a resource outside this Stack (a `RefTo<R>` input) | `.literal(...)` with its name, ID or ARN |
/// | one of a fixed set (an enum) | the member |
/// | one of several exclusive arguments (a sealed type) | the variant |
/// | a nested block | its helper class; `.new(...)` inside another block or a variant |
/// | several references, enum members, principals or blocks | a Dart list of them: `[a.ref, .literal('subnet-1')]` |
/// | a whole list Terraform resolves, in such a list | `[.allOf(handle)]` |
/// | a Terraform variable | the handle `variable<T>()` returns |
/// | a variable in an enum or `RefTo<R>` input | `.arg(handle)` |
/// | a secret (a `Sensitive<T>` input) | a sensitive variable, never a literal |
/// | a string with a reference inside | `.expression(...)` around the getter's `.interpolation` |
/// | a reference inside a literal list or map | the getter's `.interpolation` |
/// | anything else Terraform evaluates | `.expression(...)` |
///
/// `type` is always its own argument; inputs of which the provider takes only one are one sealed argument beside it.
///
/// Each row is an argument of this Stack body, marked with its row:
///
/// ```dart
/// final memory = variable<num>('memory_mb');
/// final runtimeName = variable<String>('runtime');
/// final groupIds = variable<List<String>>('security_group_ids');
/// final dbPassword = variable<String>('db_password', sensitive: true);
///
/// final trust = add(
///   DataAwsIamPolicyDocument(
///     'trust',
///     statement: [
///       DataIamPolicyDocumentStatement(
///         actions: .literal(['sts:AssumeRole']), // a plain Dart value
///         principals: [
///           // a nested block inside another block
///           .new(
///             type: .literal('Service'),
///             identifiers: .literal(['lambda.amazonaws.com']),
///           ),
///         ],
///       ),
///     ],
///   ),
/// );
/// // one attribute of another block
/// final role = add(AwsIamRole('hello', assumeRolePolicy: trust.json));
/// add(
///   AwsLambdaFunction(
///     'hello',
///     functionName: .literal('hello'),
///     role: role.ref, // another resource of this Stack
///     runtime: .arg(runtimeName), // a variable in an enum input
///     code: .filename(.literal('build/fn.zip')), // a variant
///     memorySize: memory, // a Terraform variable
///     architectures: [.arm64], // several enum members
///     // a nested block
///     environment: LambdaFunctionEnvironment(
///       // a reference inside a literal map
///       variables: .literal({'ROLE_ARN': role.arn.interpolation}),
///     ),
///     vpcConfig: LambdaFunctionVpcConfig(
///       // several references
///       subnetIds: [.literal('subnet-0a1b'), .literal('subnet-0c2d')],
///       securityGroupIds: [.allOf(groupIds)], // a whole list Terraform resolves
///     ),
///   ),
/// );
/// add(
///   AwsSsmParameter(
///     'db_password',
///     // a string with a reference inside
///     name: .expression('/${role.name.interpolation}/db_password'),
///     type: .secureString, // one of a fixed set
///     keyId: .literal('alias/aws/ssm'), // a resource outside this Stack
///     value: .value(dbPassword), // a secret
///   ),
/// );
/// add(
///   AwsIamRole(
///     'deploy',
///     // anything else Terraform evaluates
///     assumeRolePolicy: .expression(r'${file("trust.json")}'),
///   ),
/// );
/// ```
/// <!-- argument-rules:end -->
library;

export 'accessanalyzer.dart';
export 'account.dart';
export 'accountaccess.dart';
export 'acm.dart';
export 'acmpca.dart';
export 'agentregistry.dart';
export 'amplify.dart';
export 'api_gateway.dart';
export 'apigatewayv2.dart';
export 'appautoscaling.dart';
export 'appconfig.dart';
export 'appfabric.dart';
export 'appflow.dart';
export 'appintegrations.dart';
export 'applicationinsights.dart';
export 'appmesh.dart';
export 'apprunner.dart';
export 'appstream.dart';
export 'appsync.dart';
export 'arcregionswitch.dart';
export 'arczonalshift.dart';
export 'athena.dart';
export 'auditmanager.dart';
export 'autoscaling.dart';
export 'autoscalingplans.dart';
export 'backup.dart';
export 'batch.dart';
export 'bcmdataexports.dart';
export 'bedrock.dart';
export 'bedrockagent.dart';
export 'bedrockagentcore.dart';
export 'bedrockdataautomation.dart';
export 'billing.dart';
export 'budgets.dart';
export 'ce.dart';
export 'chatbot.dart';
export 'chime.dart';
export 'chimesdkmediapipelines.dart';
export 'chimesdkvoice.dart';
export 'cleanrooms.dart';
export 'cloud9.dart';
export 'cloudcontrolapi.dart';
export 'cloudformation.dart';
export 'cloudfront.dart';
export 'cloudfrontkeyvaluestore.dart';
export 'cloudhsm.dart';
export 'cloudsearch.dart';
export 'cloudtrail.dart';
export 'cloudwatch.dart';
export 'cloudwatchomni.dart';
export 'codeartifact.dart';
export 'codebuild.dart';
export 'codecatalyst.dart';
export 'codecommit.dart';
export 'codeconnections.dart';
export 'codedeploy.dart';
export 'codeguruprofiler.dart';
export 'codegurureviewer.dart';
export 'codepipeline.dart';
export 'codestarconnections.dart';
export 'codestarnotifications.dart';
export 'cognito.dart';
export 'comprehend.dart';
export 'computeoptimizer.dart';
export 'config.dart';
export 'connect.dart';
export 'continuum.dart';
export 'controltower.dart';
export 'costoptimizationhub.dart';
export 'cur.dart';
export 'customerprofiles.dart';
export 'data.dart';
export 'dataexchange.dart';
export 'datapipeline.dart';
export 'datasync.dart';
export 'datazone.dart';
export 'dax.dart';
export 'db.dart';
export 'detective.dart';
export 'devicefarm.dart';
export 'devopsagent.dart';
export 'devopsguru.dart';
export 'directory_service.dart';
export 'directoryservicedata.dart';
export 'dlm.dart';
export 'dms.dart';
export 'docdb.dart';
export 'docdbelastic.dart';
export 'drs.dart';
export 'dsql.dart';
export 'dx.dart';
export 'dynamodb.dart';
export 'ec2.dart';
export 'ecr.dart';
export 'ecrpublic.dart';
export 'ecs.dart';
export 'efs.dart';
export 'eks.dart';
export 'elastic_beanstalk.dart';
export 'elasticache.dart';
export 'elasticsearch.dart';
export 'elastictranscoder.dart';
export 'elb.dart';
export 'emr.dart';
export 'emrcontainers.dart';
export 'emrserverless.dart';
export 'eventbridgev2.dart';
export 'evidently.dart';
export 'finspace.dart';
export 'fis.dart';
export 'fms.dart';
export 'fsx.dart';
export 'gamelift.dart';
export 'glacier.dart';
export 'globalaccelerator.dart';
export 'glue.dart';
export 'grafana.dart';
export 'guardduty.dart';
export 'iam.dart';
export 'identitystore.dart';
export 'imagebuilder.dart';
export 'inspector.dart';
export 'inspector2.dart';
export 'internetmonitor.dart';
export 'invoicing.dart';
export 'iot.dart';
export 'ivs.dart';
export 'ivschat.dart';
export 'kendra.dart';
export 'keyspaces.dart';
export 'kinesis.dart';
export 'kinesisanalyticsv2.dart';
export 'kms.dart';
export 'lakeformation.dart';
export 'lambda.dart';
export 'lambdacore.dart';
export 'lambdamicrovms.dart';
export 'lambdaweb.dart';
export 'lex.dart';
export 'lexv2models.dart';
export 'licensemanager.dart';
export 'lightsail.dart';
export 'location.dart';
export 'm2.dart';
export 'macie2.dart';
export 'mailmanager.dart';
export 'media.dart';
export 'medialive.dart';
export 'memorydb.dart';
export 'mq.dart';
export 'msk.dart';
export 'mskconnect.dart';
export 'mwaa.dart';
export 'neptune.dart';
export 'neptunegraph.dart';
export 'networkfirewall.dart';
export 'networkflowmonitor.dart';
export 'networkmanager.dart';
export 'networkmonitor.dart';
export 'networksecuritymanager.dart';
export 'notifications.dart';
export 'notificationscontacts.dart';
export 'oam.dart';
export 'observabilityadmin.dart';
export 'odb.dart';
export 'opensearch.dart';
export 'opensearchserverless.dart';
export 'organizations.dart';
export 'osis.dart';
export 'outposts.dart';
export 'paymentcryptography.dart';
export 'pinpoint.dart';
export 'pinpointsmsvoicev2.dart';
export 'pipes.dart';
export 'pricingplanmanager.dart';
export 'prometheus.dart';
export 'provider.dart';
export 'qbusiness.dart';
export 'qldb.dart';
export 'quicksight.dart';
export 'ram.dart';
export 'rbin.dart';
export 'rds.dart';
export 'redshift.dart';
export 'redshiftdata.dart';
export 'redshiftserverless.dart';
export 'rekognition.dart';
export 'resiliencehub.dart';
export 'resiliencehubv2.dart';
export 'resourceexplorer2.dart';
export 'resourcegroups.dart';
export 'rolesanywhere.dart';
export 'route53.dart';
export 'route53domains.dart';
export 'route53profiles.dart';
export 'route53recoverycontrolconfig.dart';
export 'route53recoveryreadiness.dart';
export 'rum.dart';
export 's3.dart';
export 's3control.dart';
export 's3files.dart';
export 's3outposts.dart';
export 's3tables.dart';
export 's3vectors.dart';
export 'sagemaker.dart';
export 'savingsplans.dart';
export 'scheduler.dart';
export 'schemas.dart';
export 'secretsmanager.dart';
export 'securityhub.dart';
export 'securitylake.dart';
export 'serverlessapplicationrepository.dart';
export 'service_discovery.dart';
export 'servicecatalog.dart';
export 'servicecatalogappregistry.dart';
export 'servicequotas.dart';
export 'ses.dart';
export 'sesv2.dart';
export 'sfn.dart';
export 'shield.dart';
export 'signer.dart';
export 'sns.dart';
export 'sqs.dart';
export 'ssm.dart';
export 'ssmcontacts.dart';
export 'ssmincidents.dart';
export 'ssmquicksetup.dart';
export 'ssoadmin.dart';
export 'storagegateway.dart';
export 'swf.dart';
export 'synthetics.dart';
export 'timestreaminfluxdb.dart';
export 'timestreamquery.dart';
export 'timestreamwrite.dart';
export 'transcribe.dart';
export 'transfer.dart';
export 'uxc.dart';
export 'verifiedaccess.dart';
export 'verifiedpermissions.dart';
export 'vpclattice.dart';
export 'waf.dart';
export 'wafregional.dart';
export 'wafv2.dart';
export 'workmail.dart';
export 'workspaces.dart';
export 'workspacesweb.dart';
export 'xray.dart';

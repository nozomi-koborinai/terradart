import 'package:meta/meta.dart';

import 'data.dart';
import 'resource.dart';
import 'tf_arg.dart';

/// A reference to a resource of type [R], for an argument that names another
/// resource (`network`, `vpc_id`, `role_arn`, ...).
///
/// Take one from the target's `ref` getter (`vpc.ref`) and pass it as is: the
/// argument decides which attribute it emits (`self_link`, `id`, `arn`,
/// `name`), so the caller does not pick one. A data source that reads an [R]
/// has the same getter (`defaultNetwork.ref`). A value that is not a block of
/// this Stack goes through [RefTo.literal], [RefTo.variable],
/// [RefTo.expression] or, unchecked, [RefTo.arg].
///
/// [R] only exists at compile time: `RefTo<GoogleComputeSubnetwork>` is not
/// assignable to `RefTo<GoogleComputeNetwork>`, and both are the same record
/// at run time.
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
///     type: .securestring, // one of a fixed set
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
extension type const RefTo<R extends Resource>._(_RefSource _source) {
  /// The reference the generated `ref` getter of [resource] returns.
  const RefTo.of(R resource)
    : this._((owner: resource, attribute: null, arg: null));

  /// The reference the generated `ref` getter of a data source that reads an
  /// [R] returns.
  @internal
  const RefTo.read(Data source)
    : this._((owner: source, attribute: null, arg: null));

  /// A literal name, self-link, ID or ARN of a resource outside this Stack.
  factory RefTo.literal(String value) => RefTo.arg(TfArg.literal(value));

  /// `${var.<name>}`; declare the variable on the Stack.
  factory RefTo.variable(String name) => RefTo.arg(TfArg.variable(name));

  /// A raw Terraform expression; see [TfArg.expression].
  factory RefTo.expression(String template) =>
      RefTo.arg(TfArg.expression(template));

  /// Any string argument as a reference, unchecked: a module output, a
  /// remote-state value, a string passed in from another Stack.
  const RefTo.arg(TfArg<String> arg)
    : this._((owner: null, attribute: null, arg: arg));

  /// Every element of a list Terraform resolves (a `variable<List<String>>`
  /// handle, a data source's `ids`), inside a list argument:
  /// `subnetIds: [.allOf(subnets.ids)]`. It fits no single argument.
  factory RefTo.allOf(TfArg<List<String>> whole) => RefTo.arg(TfArgAll(whole));

  /// This reference, emitting [attribute] of the referenced block whatever
  /// the argument would pick — for a configuration that must keep emitting,
  /// say, `id` where the argument emits `self_link`. A reference built from a
  /// value ([RefTo.literal], [RefTo.arg], ...) has no attribute to pin and is
  /// returned unchanged.
  RefTo<R> pinned(String attribute) {
    final owner = _source.owner;
    if (owner == null) return this;
    return RefTo._((owner: owner, attribute: attribute, arg: null));
  }

  /// The argument value: [attribute] of the referenced block, unless the
  /// reference was built from a value or [pinned] to another attribute.
  /// Generated wrappers call this with the attribute their argument takes.
  TfArg<String> encodeAs(String attribute) {
    final arg = _source.arg;
    if (arg != null) return arg;
    return TfRef.attribute<String>(
      _source.owner!,
      _source.attribute ?? attribute,
    );
  }

  /// [attribute] of the referenced block, or null for a reference built
  /// from a value. Generated wrappers fill the keys a parent shares with its
  /// child (`location`, `project`) this way when the caller sets none.
  TfArg<String>? alsoAs(String attribute) => switch (_source.owner) {
    null => null,
    final owner => TfRef.attribute<String>(owner, attribute),
  };
}

/// A list-valued reference argument (`security_group_ids`, `subnet_ids`): a
/// Dart list of [RefTo]s, `[a.ref, .literal('subnet-0a1b')]`, where
/// [RefTo.allOf] stands for a whole list Terraform resolves.
extension RefToList<R extends Resource> on List<RefTo<R>> {
  /// The argument value: each element's [RefTo.encodeAs], joined as
  /// [TfArgAll.join] does.
  TfArg<Object?> encodeAs(String attribute) =>
      TfArgAll.join([for (final ref in this) ref.encodeAs(attribute)]);
}

typedef _RefSource = ({
  TfAddressed? owner,
  String? attribute,
  TfArg<String>? arg,
});

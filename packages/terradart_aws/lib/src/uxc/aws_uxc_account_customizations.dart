// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_uxc_account_customizations`.
const Set<String> _awsUxcAccountCustomizationsSensitive = <String>{};

/// Uxc Account Customizations Account enum for `account_color`.
extension type const UxcAccountCustomizationsAccountColor._(TfArg<String> _)
    implements TfArg<String> {
  UxcAccountCustomizationsAccountColor.variable(String name)
    : this._(TfArg.variable(name));
  UxcAccountCustomizationsAccountColor.expression(String template)
    : this._(TfArg.expression(template));
  const UxcAccountCustomizationsAccountColor.arg(TfArg<String> arg)
    : this._(arg);

  static const none = UxcAccountCustomizationsAccountColor._(
    TfArgLiteral('none'),
  );
  static const pink = UxcAccountCustomizationsAccountColor._(
    TfArgLiteral('pink'),
  );
  static const purple = UxcAccountCustomizationsAccountColor._(
    TfArgLiteral('purple'),
  );
  static const darkblue = UxcAccountCustomizationsAccountColor._(
    TfArgLiteral('darkBlue'),
  );
  static const lightblue = UxcAccountCustomizationsAccountColor._(
    TfArgLiteral('lightBlue'),
  );
  static const teal = UxcAccountCustomizationsAccountColor._(
    TfArgLiteral('teal'),
  );
  static const green = UxcAccountCustomizationsAccountColor._(
    TfArgLiteral('green'),
  );
  static const yellow = UxcAccountCustomizationsAccountColor._(
    TfArgLiteral('yellow'),
  );
  static const orange = UxcAccountCustomizationsAccountColor._(
    TfArgLiteral('orange'),
  );
  static const red = UxcAccountCustomizationsAccountColor._(
    TfArgLiteral('red'),
  );

  static const List<UxcAccountCustomizationsAccountColor> values = [
    none,
    pink,
    purple,
    darkblue,
    lightblue,
    teal,
    green,
    yellow,
    orange,
    red,
  ];
}

/// Factory wrapper for `aws_uxc_account_customizations`.
final class AwsUxcAccountCustomizations extends Resource {
  AwsUxcAccountCustomizations(
    super.localName, {
    UxcAccountCustomizationsAccountColor? accountColor,
    TfArg<List<String>>? visibleRegions,
    TfArg<List<String>>? visibleServices,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'account_color': ?accountColor,
           'visible_regions': ?visibleRegions,
           'visible_services': ?visibleServices,
         },
       );

  static const String tfType = 'aws_uxc_account_customizations';

  @override
  Set<String> get sensitiveFields => _awsUxcAccountCustomizationsSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsUxcAccountCustomizations>`.
  RefTo<AwsUxcAccountCustomizations> get ref => RefTo.of(this);

  /// Reference to `account_color` attribute.
  TfRef<String> get accountColor =>
      TfRef.attribute<String>(this, 'account_color');

  /// Reference to `visible_regions` attribute.
  TfRef<List<String>> get visibleRegions =>
      TfRef.attribute<List<String>>(this, 'visible_regions');

  /// Reference to `visible_services` attribute.
  TfRef<List<String>> get visibleServices =>
      TfRef.attribute<List<String>>(this, 'visible_services');
}

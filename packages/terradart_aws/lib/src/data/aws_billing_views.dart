// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_billing_views`.
const Set<String> _awsBillingViewsSensitive = <String>{};

/// Data Billing Views Billing View enum for `billing_view_types`.
extension type const DataBillingViewsBillingViewTypes._(TfArg<String> _)
    implements TfArg<String> {
  DataBillingViewsBillingViewTypes.variable(String name)
    : this._(TfArg.variable(name));
  DataBillingViewsBillingViewTypes.expression(String template)
    : this._(TfArg.expression(template));
  const DataBillingViewsBillingViewTypes.arg(TfArg<String> arg) : this._(arg);
  DataBillingViewsBillingViewTypes.allOf(TfArg<List<String>> whole)
    : this._(TfArgAll(whole));

  static const primary = DataBillingViewsBillingViewTypes._(
    TfArgLiteral('PRIMARY'),
  );
  static const billingGroup = DataBillingViewsBillingViewTypes._(
    TfArgLiteral('BILLING_GROUP'),
  );
  static const custom = DataBillingViewsBillingViewTypes._(
    TfArgLiteral('CUSTOM'),
  );
  static const billingTransfer = DataBillingViewsBillingViewTypes._(
    TfArgLiteral('BILLING_TRANSFER'),
  );
  static const billingTransferShowback = DataBillingViewsBillingViewTypes._(
    TfArgLiteral('BILLING_TRANSFER_SHOWBACK'),
  );

  static const List<DataBillingViewsBillingViewTypes> values = [
    primary,
    billingGroup,
    custom,
    billingTransfer,
    billingTransferShowback,
  ];
}

/// Factory wrapper for `aws_billing_views`.
final class DataAwsBillingViews extends Data {
  DataAwsBillingViews(
    super.localName, {
    List<DataBillingViewsBillingViewTypes>? billingViewTypes,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {'billing_view_types': ?billingViewTypes?.encode()},
       );

  static const String tfType = 'aws_billing_views';

  @override
  Set<String> get sensitiveFields => _awsBillingViewsSensitive;

  /// Reference to `billing_view` attribute.
  TfRef<List<Map<String, Object?>>> get billingView =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'billing_view');

  /// Reference to `billing_view_types` attribute.
  TfRef<List<String>> get billingViewTypes =>
      TfRef.attribute<List<String>>(this, 'billing_view_types');
}

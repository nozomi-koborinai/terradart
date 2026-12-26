// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

/// Sensitive field paths for `aws_route53domains_registered_domain`.
const Set<String> _awsRoute53domainsRegisteredDomainSensitive = <String>{};

/// Typed helper for the `admin_contact` block of
/// `aws_route53domains_registered_domain` (derived from provider schema).
@immutable
final class Route53domainsRegisteredDomainAdminContact {
  const Route53domainsRegisteredDomainAdminContact({
    this.addressLine1,
    this.addressLine2,
    this.city,
    this.contactType,
    this.countryCode,
    this.email,
    this.extraParams,
    this.fax,
    this.firstName,
    this.lastName,
    this.organizationName,
    this.phoneNumber,
    this.state,
    this.zipCode,
  });

  final TfArg<String>? addressLine1;

  final TfArg<String>? addressLine2;

  final TfArg<String>? city;

  final Route53domainsRegisteredDomainContactType? contactType;

  final Route53domainsRegisteredDomainCountryCode? countryCode;

  final TfArg<String>? email;

  final TfArg<Map<String, String>>? extraParams;

  final TfArg<String>? fax;

  final TfArg<String>? firstName;

  final TfArg<String>? lastName;

  final TfArg<String>? organizationName;

  final TfArg<String>? phoneNumber;

  final TfArg<String>? state;

  final TfArg<String>? zipCode;

  @internal
  Map<String, Object?> encode() => {
    'address_line_1': ?addressLine1?.toTfJson(),
    'address_line_2': ?addressLine2?.toTfJson(),
    'city': ?city?.toTfJson(),
    'contact_type': ?contactType?.toTfJson(),
    'country_code': ?countryCode?.toTfJson(),
    'email': ?email?.toTfJson(),
    'extra_params': ?extraParams?.toTfJson(),
    'fax': ?fax?.toTfJson(),
    'first_name': ?firstName?.toTfJson(),
    'last_name': ?lastName?.toTfJson(),
    'organization_name': ?organizationName?.toTfJson(),
    'phone_number': ?phoneNumber?.toTfJson(),
    'state': ?state?.toTfJson(),
    'zip_code': ?zipCode?.toTfJson(),
  };
}

/// `contact_type` — derived from the provider schema description.
extension type const Route53domainsRegisteredDomainContactType._(
  TfArg<String> _
)
    implements TfArg<String> {
  Route53domainsRegisteredDomainContactType.variable(String name)
    : this._(TfArg.variable(name));
  Route53domainsRegisteredDomainContactType.expression(String template)
    : this._(TfArg.expression(template));
  const Route53domainsRegisteredDomainContactType.arg(TfArg<String> arg)
    : this._(arg);

  static const person = Route53domainsRegisteredDomainContactType._(
    TfArgLiteral('PERSON'),
  );
  static const company = Route53domainsRegisteredDomainContactType._(
    TfArgLiteral('COMPANY'),
  );
  static const association = Route53domainsRegisteredDomainContactType._(
    TfArgLiteral('ASSOCIATION'),
  );
  static const publicBody = Route53domainsRegisteredDomainContactType._(
    TfArgLiteral('PUBLIC_BODY'),
  );
  static const reseller = Route53domainsRegisteredDomainContactType._(
    TfArgLiteral('RESELLER'),
  );

  static const List<Route53domainsRegisteredDomainContactType> values = [
    person,
    company,
    association,
    publicBody,
    reseller,
  ];
}

/// `country_code` — derived from the provider schema description.
extension type const Route53domainsRegisteredDomainCountryCode._(
  TfArg<String> _
)
    implements TfArg<String> {
  Route53domainsRegisteredDomainCountryCode.variable(String name)
    : this._(TfArg.variable(name));
  Route53domainsRegisteredDomainCountryCode.expression(String template)
    : this._(TfArg.expression(template));
  const Route53domainsRegisteredDomainCountryCode.arg(TfArg<String> arg)
    : this._(arg);

  static const ac = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('AC'),
  );
  static const ad = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('AD'),
  );
  static const ae = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('AE'),
  );
  static const af = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('AF'),
  );
  static const ag = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('AG'),
  );
  static const ai = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('AI'),
  );
  static const al = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('AL'),
  );
  static const am = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('AM'),
  );
  static const an = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('AN'),
  );
  static const ao = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('AO'),
  );
  static const aq = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('AQ'),
  );
  static const ar = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('AR'),
  );
  static const as = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('AS'),
  );
  static const at = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('AT'),
  );
  static const au = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('AU'),
  );
  static const aw = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('AW'),
  );
  static const ax = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('AX'),
  );
  static const az = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('AZ'),
  );
  static const ba = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BA'),
  );
  static const bb = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BB'),
  );
  static const bd = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BD'),
  );
  static const be = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BE'),
  );
  static const bf = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BF'),
  );
  static const bg = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BG'),
  );
  static const bh = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BH'),
  );
  static const bi = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BI'),
  );
  static const bj = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BJ'),
  );
  static const bl = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BL'),
  );
  static const bm = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BM'),
  );
  static const bn = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BN'),
  );
  static const bo = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BO'),
  );
  static const bq = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BQ'),
  );
  static const br = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BR'),
  );
  static const bs = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BS'),
  );
  static const bt = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BT'),
  );
  static const bv = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BV'),
  );
  static const bw = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BW'),
  );
  static const by = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BY'),
  );
  static const bz = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('BZ'),
  );
  static const ca = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('CA'),
  );
  static const cc = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('CC'),
  );
  static const cd = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('CD'),
  );
  static const cf = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('CF'),
  );
  static const cg = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('CG'),
  );
  static const ch = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('CH'),
  );
  static const ci = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('CI'),
  );
  static const ck = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('CK'),
  );
  static const cl = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('CL'),
  );
  static const cm = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('CM'),
  );
  static const cn = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('CN'),
  );
  static const co = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('CO'),
  );
  static const cr = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('CR'),
  );
  static const cu = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('CU'),
  );
  static const cv = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('CV'),
  );
  static const cw = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('CW'),
  );
  static const cx = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('CX'),
  );
  static const cy = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('CY'),
  );
  static const cz = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('CZ'),
  );
  static const de = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('DE'),
  );
  static const dj = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('DJ'),
  );
  static const dk = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('DK'),
  );
  static const dm = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('DM'),
  );
  static const doCase = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('DO'),
  );
  static const dz = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('DZ'),
  );
  static const ec = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('EC'),
  );
  static const ee = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('EE'),
  );
  static const eg = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('EG'),
  );
  static const eh = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('EH'),
  );
  static const er = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('ER'),
  );
  static const es = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('ES'),
  );
  static const et = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('ET'),
  );
  static const fi = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('FI'),
  );
  static const fj = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('FJ'),
  );
  static const fk = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('FK'),
  );
  static const fm = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('FM'),
  );
  static const fo = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('FO'),
  );
  static const fr = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('FR'),
  );
  static const ga = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('GA'),
  );
  static const gb = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('GB'),
  );
  static const gd = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('GD'),
  );
  static const ge = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('GE'),
  );
  static const gf = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('GF'),
  );
  static const gg = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('GG'),
  );
  static const gh = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('GH'),
  );
  static const gi = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('GI'),
  );
  static const gl = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('GL'),
  );
  static const gm = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('GM'),
  );
  static const gn = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('GN'),
  );
  static const gp = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('GP'),
  );
  static const gq = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('GQ'),
  );
  static const gr = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('GR'),
  );
  static const gs = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('GS'),
  );
  static const gt = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('GT'),
  );
  static const gu = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('GU'),
  );
  static const gw = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('GW'),
  );
  static const gy = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('GY'),
  );
  static const hk = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('HK'),
  );
  static const hm = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('HM'),
  );
  static const hn = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('HN'),
  );
  static const hr = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('HR'),
  );
  static const ht = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('HT'),
  );
  static const hu = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('HU'),
  );
  static const id = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('ID'),
  );
  static const ie = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('IE'),
  );
  static const il = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('IL'),
  );
  static const im = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('IM'),
  );
  static const inCase = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('IN'),
  );
  static const io = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('IO'),
  );
  static const iq = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('IQ'),
  );
  static const ir = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('IR'),
  );
  static const isCase = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('IS'),
  );
  static const it = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('IT'),
  );
  static const je = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('JE'),
  );
  static const jm = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('JM'),
  );
  static const jo = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('JO'),
  );
  static const jp = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('JP'),
  );
  static const ke = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('KE'),
  );
  static const kg = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('KG'),
  );
  static const kh = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('KH'),
  );
  static const ki = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('KI'),
  );
  static const km = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('KM'),
  );
  static const kn = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('KN'),
  );
  static const kp = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('KP'),
  );
  static const kr = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('KR'),
  );
  static const kw = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('KW'),
  );
  static const ky = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('KY'),
  );
  static const kz = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('KZ'),
  );
  static const la = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('LA'),
  );
  static const lb = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('LB'),
  );
  static const lc = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('LC'),
  );
  static const li = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('LI'),
  );
  static const lk = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('LK'),
  );
  static const lr = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('LR'),
  );
  static const ls = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('LS'),
  );
  static const lt = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('LT'),
  );
  static const lu = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('LU'),
  );
  static const lv = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('LV'),
  );
  static const ly = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('LY'),
  );
  static const ma = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MA'),
  );
  static const mc = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MC'),
  );
  static const md = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MD'),
  );
  static const me = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('ME'),
  );
  static const mf = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MF'),
  );
  static const mg = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MG'),
  );
  static const mh = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MH'),
  );
  static const mk = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MK'),
  );
  static const ml = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('ML'),
  );
  static const mm = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MM'),
  );
  static const mn = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MN'),
  );
  static const mo = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MO'),
  );
  static const mp = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MP'),
  );
  static const mq = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MQ'),
  );
  static const mr = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MR'),
  );
  static const ms = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MS'),
  );
  static const mt = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MT'),
  );
  static const mu = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MU'),
  );
  static const mv = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MV'),
  );
  static const mw = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MW'),
  );
  static const mx = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MX'),
  );
  static const my = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MY'),
  );
  static const mz = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('MZ'),
  );
  static const na = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('NA'),
  );
  static const nc = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('NC'),
  );
  static const ne = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('NE'),
  );
  static const nf = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('NF'),
  );
  static const ng = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('NG'),
  );
  static const ni = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('NI'),
  );
  static const nl = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('NL'),
  );
  static const no = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('NO'),
  );
  static const np = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('NP'),
  );
  static const nr = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('NR'),
  );
  static const nu = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('NU'),
  );
  static const nz = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('NZ'),
  );
  static const om = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('OM'),
  );
  static const pa = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('PA'),
  );
  static const pe = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('PE'),
  );
  static const pf = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('PF'),
  );
  static const pg = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('PG'),
  );
  static const ph = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('PH'),
  );
  static const pk = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('PK'),
  );
  static const pl = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('PL'),
  );
  static const pm = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('PM'),
  );
  static const pn = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('PN'),
  );
  static const pr = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('PR'),
  );
  static const ps = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('PS'),
  );
  static const pt = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('PT'),
  );
  static const pw = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('PW'),
  );
  static const py = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('PY'),
  );
  static const qa = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('QA'),
  );
  static const re = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('RE'),
  );
  static const ro = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('RO'),
  );
  static const rs = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('RS'),
  );
  static const ru = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('RU'),
  );
  static const rw = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('RW'),
  );
  static const sa = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('SA'),
  );
  static const sb = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('SB'),
  );
  static const sc = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('SC'),
  );
  static const sd = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('SD'),
  );
  static const se = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('SE'),
  );
  static const sg = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('SG'),
  );
  static const sh = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('SH'),
  );
  static const si = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('SI'),
  );
  static const sj = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('SJ'),
  );
  static const sk = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('SK'),
  );
  static const sl = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('SL'),
  );
  static const sm = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('SM'),
  );
  static const sn = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('SN'),
  );
  static const so = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('SO'),
  );
  static const sr = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('SR'),
  );
  static const ss = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('SS'),
  );
  static const st = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('ST'),
  );
  static const sv = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('SV'),
  );
  static const sx = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('SX'),
  );
  static const sy = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('SY'),
  );
  static const sz = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('SZ'),
  );
  static const tc = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('TC'),
  );
  static const td = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('TD'),
  );
  static const tf = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('TF'),
  );
  static const tg = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('TG'),
  );
  static const th = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('TH'),
  );
  static const tj = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('TJ'),
  );
  static const tk = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('TK'),
  );
  static const tl = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('TL'),
  );
  static const tm = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('TM'),
  );
  static const tn = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('TN'),
  );
  static const to = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('TO'),
  );
  static const tp = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('TP'),
  );
  static const tr = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('TR'),
  );
  static const tt = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('TT'),
  );
  static const tv = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('TV'),
  );
  static const tw = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('TW'),
  );
  static const tz = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('TZ'),
  );
  static const ua = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('UA'),
  );
  static const ug = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('UG'),
  );
  static const us = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('US'),
  );
  static const uy = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('UY'),
  );
  static const uz = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('UZ'),
  );
  static const va = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('VA'),
  );
  static const vc = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('VC'),
  );
  static const ve = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('VE'),
  );
  static const vg = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('VG'),
  );
  static const vi = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('VI'),
  );
  static const vn = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('VN'),
  );
  static const vu = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('VU'),
  );
  static const wf = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('WF'),
  );
  static const ws = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('WS'),
  );
  static const ye = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('YE'),
  );
  static const yt = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('YT'),
  );
  static const za = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('ZA'),
  );
  static const zm = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('ZM'),
  );
  static const zw = Route53domainsRegisteredDomainCountryCode._(
    TfArgLiteral('ZW'),
  );

  static const List<Route53domainsRegisteredDomainCountryCode> values = [
    ac,
    ad,
    ae,
    af,
    ag,
    ai,
    al,
    am,
    an,
    ao,
    aq,
    ar,
    as,
    at,
    au,
    aw,
    ax,
    az,
    ba,
    bb,
    bd,
    be,
    bf,
    bg,
    bh,
    bi,
    bj,
    bl,
    bm,
    bn,
    bo,
    bq,
    br,
    bs,
    bt,
    bv,
    bw,
    by,
    bz,
    ca,
    cc,
    cd,
    cf,
    cg,
    ch,
    ci,
    ck,
    cl,
    cm,
    cn,
    co,
    cr,
    cu,
    cv,
    cw,
    cx,
    cy,
    cz,
    de,
    dj,
    dk,
    dm,
    doCase,
    dz,
    ec,
    ee,
    eg,
    eh,
    er,
    es,
    et,
    fi,
    fj,
    fk,
    fm,
    fo,
    fr,
    ga,
    gb,
    gd,
    ge,
    gf,
    gg,
    gh,
    gi,
    gl,
    gm,
    gn,
    gp,
    gq,
    gr,
    gs,
    gt,
    gu,
    gw,
    gy,
    hk,
    hm,
    hn,
    hr,
    ht,
    hu,
    id,
    ie,
    il,
    im,
    inCase,
    io,
    iq,
    ir,
    isCase,
    it,
    je,
    jm,
    jo,
    jp,
    ke,
    kg,
    kh,
    ki,
    km,
    kn,
    kp,
    kr,
    kw,
    ky,
    kz,
    la,
    lb,
    lc,
    li,
    lk,
    lr,
    ls,
    lt,
    lu,
    lv,
    ly,
    ma,
    mc,
    md,
    me,
    mf,
    mg,
    mh,
    mk,
    ml,
    mm,
    mn,
    mo,
    mp,
    mq,
    mr,
    ms,
    mt,
    mu,
    mv,
    mw,
    mx,
    my,
    mz,
    na,
    nc,
    ne,
    nf,
    ng,
    ni,
    nl,
    no,
    np,
    nr,
    nu,
    nz,
    om,
    pa,
    pe,
    pf,
    pg,
    ph,
    pk,
    pl,
    pm,
    pn,
    pr,
    ps,
    pt,
    pw,
    py,
    qa,
    re,
    ro,
    rs,
    ru,
    rw,
    sa,
    sb,
    sc,
    sd,
    se,
    sg,
    sh,
    si,
    sj,
    sk,
    sl,
    sm,
    sn,
    so,
    sr,
    ss,
    st,
    sv,
    sx,
    sy,
    sz,
    tc,
    td,
    tf,
    tg,
    th,
    tj,
    tk,
    tl,
    tm,
    tn,
    to,
    tp,
    tr,
    tt,
    tv,
    tw,
    tz,
    ua,
    ug,
    us,
    uy,
    uz,
    va,
    vc,
    ve,
    vg,
    vi,
    vn,
    vu,
    wf,
    ws,
    ye,
    yt,
    za,
    zm,
    zw,
  ];
}

/// Typed helper for the `billing_contact` block of
/// `aws_route53domains_registered_domain` (derived from provider schema).
@immutable
final class Route53domainsRegisteredDomainBillingContact {
  const Route53domainsRegisteredDomainBillingContact({
    this.addressLine1,
    this.addressLine2,
    this.city,
    this.contactType,
    this.countryCode,
    this.email,
    this.extraParams,
    this.fax,
    this.firstName,
    this.lastName,
    this.organizationName,
    this.phoneNumber,
    this.state,
    this.zipCode,
  });

  final TfArg<String>? addressLine1;

  final TfArg<String>? addressLine2;

  final TfArg<String>? city;

  final Route53domainsRegisteredDomainContactType? contactType;

  final Route53domainsRegisteredDomainCountryCode? countryCode;

  final TfArg<String>? email;

  final TfArg<Map<String, String>>? extraParams;

  final TfArg<String>? fax;

  final TfArg<String>? firstName;

  final TfArg<String>? lastName;

  final TfArg<String>? organizationName;

  final TfArg<String>? phoneNumber;

  final TfArg<String>? state;

  final TfArg<String>? zipCode;

  @internal
  Map<String, Object?> encode() => {
    'address_line_1': ?addressLine1?.toTfJson(),
    'address_line_2': ?addressLine2?.toTfJson(),
    'city': ?city?.toTfJson(),
    'contact_type': ?contactType?.toTfJson(),
    'country_code': ?countryCode?.toTfJson(),
    'email': ?email?.toTfJson(),
    'extra_params': ?extraParams?.toTfJson(),
    'fax': ?fax?.toTfJson(),
    'first_name': ?firstName?.toTfJson(),
    'last_name': ?lastName?.toTfJson(),
    'organization_name': ?organizationName?.toTfJson(),
    'phone_number': ?phoneNumber?.toTfJson(),
    'state': ?state?.toTfJson(),
    'zip_code': ?zipCode?.toTfJson(),
  };
}

/// Typed helper for the `name_server` block of
/// `aws_route53domains_registered_domain` (derived from provider schema).
@immutable
final class Route53domainsRegisteredDomainNameServer {
  const Route53domainsRegisteredDomainNameServer({
    this.glueIps,
    required this.name,
  });

  final TfArg<List<String>>? glueIps;

  final TfArg<String> name;

  @internal
  Map<String, Object?> encode() => {
    'glue_ips': ?glueIps?.toTfJson(),
    'name': name.toTfJson(),
  };
}

/// Typed helper for the `registrant_contact` block of
/// `aws_route53domains_registered_domain` (derived from provider schema).
@immutable
final class Route53domainsRegisteredDomainRegistrantContact {
  const Route53domainsRegisteredDomainRegistrantContact({
    this.addressLine1,
    this.addressLine2,
    this.city,
    this.contactType,
    this.countryCode,
    this.email,
    this.extraParams,
    this.fax,
    this.firstName,
    this.lastName,
    this.organizationName,
    this.phoneNumber,
    this.state,
    this.zipCode,
  });

  final TfArg<String>? addressLine1;

  final TfArg<String>? addressLine2;

  final TfArg<String>? city;

  final Route53domainsRegisteredDomainContactType? contactType;

  final Route53domainsRegisteredDomainCountryCode? countryCode;

  final TfArg<String>? email;

  final TfArg<Map<String, String>>? extraParams;

  final TfArg<String>? fax;

  final TfArg<String>? firstName;

  final TfArg<String>? lastName;

  final TfArg<String>? organizationName;

  final TfArg<String>? phoneNumber;

  final TfArg<String>? state;

  final TfArg<String>? zipCode;

  @internal
  Map<String, Object?> encode() => {
    'address_line_1': ?addressLine1?.toTfJson(),
    'address_line_2': ?addressLine2?.toTfJson(),
    'city': ?city?.toTfJson(),
    'contact_type': ?contactType?.toTfJson(),
    'country_code': ?countryCode?.toTfJson(),
    'email': ?email?.toTfJson(),
    'extra_params': ?extraParams?.toTfJson(),
    'fax': ?fax?.toTfJson(),
    'first_name': ?firstName?.toTfJson(),
    'last_name': ?lastName?.toTfJson(),
    'organization_name': ?organizationName?.toTfJson(),
    'phone_number': ?phoneNumber?.toTfJson(),
    'state': ?state?.toTfJson(),
    'zip_code': ?zipCode?.toTfJson(),
  };
}

/// Typed helper for the `tech_contact` block of
/// `aws_route53domains_registered_domain` (derived from provider schema).
@immutable
final class Route53domainsRegisteredDomainTechContact {
  const Route53domainsRegisteredDomainTechContact({
    this.addressLine1,
    this.addressLine2,
    this.city,
    this.contactType,
    this.countryCode,
    this.email,
    this.extraParams,
    this.fax,
    this.firstName,
    this.lastName,
    this.organizationName,
    this.phoneNumber,
    this.state,
    this.zipCode,
  });

  final TfArg<String>? addressLine1;

  final TfArg<String>? addressLine2;

  final TfArg<String>? city;

  final Route53domainsRegisteredDomainContactType? contactType;

  final Route53domainsRegisteredDomainCountryCode? countryCode;

  final TfArg<String>? email;

  final TfArg<Map<String, String>>? extraParams;

  final TfArg<String>? fax;

  final TfArg<String>? firstName;

  final TfArg<String>? lastName;

  final TfArg<String>? organizationName;

  final TfArg<String>? phoneNumber;

  final TfArg<String>? state;

  final TfArg<String>? zipCode;

  @internal
  Map<String, Object?> encode() => {
    'address_line_1': ?addressLine1?.toTfJson(),
    'address_line_2': ?addressLine2?.toTfJson(),
    'city': ?city?.toTfJson(),
    'contact_type': ?contactType?.toTfJson(),
    'country_code': ?countryCode?.toTfJson(),
    'email': ?email?.toTfJson(),
    'extra_params': ?extraParams?.toTfJson(),
    'fax': ?fax?.toTfJson(),
    'first_name': ?firstName?.toTfJson(),
    'last_name': ?lastName?.toTfJson(),
    'organization_name': ?organizationName?.toTfJson(),
    'phone_number': ?phoneNumber?.toTfJson(),
    'state': ?state?.toTfJson(),
    'zip_code': ?zipCode?.toTfJson(),
  };
}

/// Factory wrapper for `aws_route53domains_registered_domain`.
final class AwsRoute53domainsRegisteredDomain extends Resource {
  AwsRoute53domainsRegisteredDomain(
    super.localName, {
    TfArg<bool>? adminPrivacy,
    TfArg<bool>? autoRenew,
    TfArg<bool>? billingPrivacy,
    required TfArg<String> domainName,
    TfArg<bool>? registrantPrivacy,
    TfArg<Map<String, String>>? tags,
    TfArg<bool>? techPrivacy,
    TfArg<bool>? transferLock,
    Route53domainsRegisteredDomainAdminContact? adminContact,
    Route53domainsRegisteredDomainBillingContact? billingContact,
    List<Route53domainsRegisteredDomainNameServer>? nameServer,
    Route53domainsRegisteredDomainRegistrantContact? registrantContact,
    Route53domainsRegisteredDomainTechContact? techContact,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'admin_privacy': ?adminPrivacy,
           'auto_renew': ?autoRenew,
           'billing_privacy': ?billingPrivacy,
           'domain_name': domainName,
           'registrant_privacy': ?registrantPrivacy,
           'tags': ?tags,
           'tech_privacy': ?techPrivacy,
           'transfer_lock': ?transferLock,
           if (adminContact != null)
             'admin_contact': TfArg.literal(adminContact.encode()),
           if (billingContact != null)
             'billing_contact': TfArg.literal(billingContact.encode()),
           if (nameServer != null)
             'name_server': TfArg.literal([
               for (final e in nameServer) e.encode(),
             ]),
           if (registrantContact != null)
             'registrant_contact': TfArg.literal(registrantContact.encode()),
           if (techContact != null)
             'tech_contact': TfArg.literal(techContact.encode()),
         },
       );

  static const String tfType = 'aws_route53domains_registered_domain';

  @override
  Set<String> get sensitiveFields =>
      _awsRoute53domainsRegisteredDomainSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsRoute53domainsRegisteredDomain>`.
  RefTo<AwsRoute53domainsRegisteredDomain> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `abuse_contact_email` attribute.
  TfRef<String> get abuseContactEmail =>
      TfRef.attribute<String>(this, 'abuse_contact_email');

  /// Reference to `abuse_contact_phone` attribute.
  TfRef<String> get abuseContactPhone =>
      TfRef.attribute<String>(this, 'abuse_contact_phone');

  /// Reference to `creation_date` attribute.
  TfRef<String> get creationDate =>
      TfRef.attribute<String>(this, 'creation_date');

  /// Reference to `expiration_date` attribute.
  TfRef<String> get expirationDate =>
      TfRef.attribute<String>(this, 'expiration_date');

  /// Reference to `registrar_name` attribute.
  TfRef<String> get registrarName =>
      TfRef.attribute<String>(this, 'registrar_name');

  /// Reference to `registrar_url` attribute.
  TfRef<String> get registrarUrl =>
      TfRef.attribute<String>(this, 'registrar_url');

  /// Reference to `reseller` attribute.
  TfRef<String> get reseller => TfRef.attribute<String>(this, 'reseller');

  /// Reference to `status_list` attribute.
  TfRef<List<String>> get statusList =>
      TfRef.attribute<List<String>>(this, 'status_list');

  /// Reference to `updated_date` attribute.
  TfRef<String> get updatedDate =>
      TfRef.attribute<String>(this, 'updated_date');

  /// Reference to `whois_server` attribute.
  TfRef<String> get whoisServer =>
      TfRef.attribute<String>(this, 'whois_server');

  /// Reference to `admin_privacy` attribute.
  TfRef<bool> get adminPrivacy => TfRef.attribute<bool>(this, 'admin_privacy');

  /// Reference to `auto_renew` attribute.
  TfRef<bool> get autoRenew => TfRef.attribute<bool>(this, 'auto_renew');

  /// Reference to `billing_privacy` attribute.
  TfRef<bool> get billingPrivacy =>
      TfRef.attribute<bool>(this, 'billing_privacy');

  /// Reference to `domain_name` attribute.
  TfRef<String> get domainName => TfRef.attribute<String>(this, 'domain_name');

  /// Reference to `registrant_privacy` attribute.
  TfRef<bool> get registrantPrivacy =>
      TfRef.attribute<bool>(this, 'registrant_privacy');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `tech_privacy` attribute.
  TfRef<bool> get techPrivacy => TfRef.attribute<bool>(this, 'tech_privacy');

  /// Reference to `transfer_lock` attribute.
  TfRef<bool> get transferLock => TfRef.attribute<bool>(this, 'transfer_lock');
}

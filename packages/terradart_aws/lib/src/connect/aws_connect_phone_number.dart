// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:terradart_core/terradart_core.dart';

import '../connect/aws_connect_instance.dart' show AwsConnectInstance;

/// Sensitive field paths for `aws_connect_phone_number`.
const Set<String> _awsConnectPhoneNumberSensitive = <String>{};

/// Connect Phone Number Country enum for `country_code`.
extension type const ConnectPhoneNumberCountryCode._(TfArg<String> _)
    implements TfArg<String> {
  ConnectPhoneNumberCountryCode.variable(String name)
    : this._(TfArg.variable(name));
  ConnectPhoneNumberCountryCode.expression(String template)
    : this._(TfArg.expression(template));
  const ConnectPhoneNumberCountryCode.arg(TfArg<String> arg) : this._(arg);

  static const af = ConnectPhoneNumberCountryCode._(TfArgLiteral('AF'));
  static const al = ConnectPhoneNumberCountryCode._(TfArgLiteral('AL'));
  static const dz = ConnectPhoneNumberCountryCode._(TfArgLiteral('DZ'));
  static const as = ConnectPhoneNumberCountryCode._(TfArgLiteral('AS'));
  static const ad = ConnectPhoneNumberCountryCode._(TfArgLiteral('AD'));
  static const ao = ConnectPhoneNumberCountryCode._(TfArgLiteral('AO'));
  static const ai = ConnectPhoneNumberCountryCode._(TfArgLiteral('AI'));
  static const aq = ConnectPhoneNumberCountryCode._(TfArgLiteral('AQ'));
  static const ag = ConnectPhoneNumberCountryCode._(TfArgLiteral('AG'));
  static const ar = ConnectPhoneNumberCountryCode._(TfArgLiteral('AR'));
  static const am = ConnectPhoneNumberCountryCode._(TfArgLiteral('AM'));
  static const aw = ConnectPhoneNumberCountryCode._(TfArgLiteral('AW'));
  static const au = ConnectPhoneNumberCountryCode._(TfArgLiteral('AU'));
  static const at = ConnectPhoneNumberCountryCode._(TfArgLiteral('AT'));
  static const az = ConnectPhoneNumberCountryCode._(TfArgLiteral('AZ'));
  static const bs = ConnectPhoneNumberCountryCode._(TfArgLiteral('BS'));
  static const bh = ConnectPhoneNumberCountryCode._(TfArgLiteral('BH'));
  static const bd = ConnectPhoneNumberCountryCode._(TfArgLiteral('BD'));
  static const bb = ConnectPhoneNumberCountryCode._(TfArgLiteral('BB'));
  static const by = ConnectPhoneNumberCountryCode._(TfArgLiteral('BY'));
  static const be = ConnectPhoneNumberCountryCode._(TfArgLiteral('BE'));
  static const bz = ConnectPhoneNumberCountryCode._(TfArgLiteral('BZ'));
  static const bj = ConnectPhoneNumberCountryCode._(TfArgLiteral('BJ'));
  static const bm = ConnectPhoneNumberCountryCode._(TfArgLiteral('BM'));
  static const bt = ConnectPhoneNumberCountryCode._(TfArgLiteral('BT'));
  static const bo = ConnectPhoneNumberCountryCode._(TfArgLiteral('BO'));
  static const ba = ConnectPhoneNumberCountryCode._(TfArgLiteral('BA'));
  static const bw = ConnectPhoneNumberCountryCode._(TfArgLiteral('BW'));
  static const br = ConnectPhoneNumberCountryCode._(TfArgLiteral('BR'));
  static const io = ConnectPhoneNumberCountryCode._(TfArgLiteral('IO'));
  static const vg = ConnectPhoneNumberCountryCode._(TfArgLiteral('VG'));
  static const bn = ConnectPhoneNumberCountryCode._(TfArgLiteral('BN'));
  static const bg = ConnectPhoneNumberCountryCode._(TfArgLiteral('BG'));
  static const bf = ConnectPhoneNumberCountryCode._(TfArgLiteral('BF'));
  static const bi = ConnectPhoneNumberCountryCode._(TfArgLiteral('BI'));
  static const kh = ConnectPhoneNumberCountryCode._(TfArgLiteral('KH'));
  static const cm = ConnectPhoneNumberCountryCode._(TfArgLiteral('CM'));
  static const ca = ConnectPhoneNumberCountryCode._(TfArgLiteral('CA'));
  static const cv = ConnectPhoneNumberCountryCode._(TfArgLiteral('CV'));
  static const ky = ConnectPhoneNumberCountryCode._(TfArgLiteral('KY'));
  static const cf = ConnectPhoneNumberCountryCode._(TfArgLiteral('CF'));
  static const td = ConnectPhoneNumberCountryCode._(TfArgLiteral('TD'));
  static const cl = ConnectPhoneNumberCountryCode._(TfArgLiteral('CL'));
  static const cn = ConnectPhoneNumberCountryCode._(TfArgLiteral('CN'));
  static const cx = ConnectPhoneNumberCountryCode._(TfArgLiteral('CX'));
  static const cc = ConnectPhoneNumberCountryCode._(TfArgLiteral('CC'));
  static const co = ConnectPhoneNumberCountryCode._(TfArgLiteral('CO'));
  static const km = ConnectPhoneNumberCountryCode._(TfArgLiteral('KM'));
  static const ck = ConnectPhoneNumberCountryCode._(TfArgLiteral('CK'));
  static const cr = ConnectPhoneNumberCountryCode._(TfArgLiteral('CR'));
  static const hr = ConnectPhoneNumberCountryCode._(TfArgLiteral('HR'));
  static const cu = ConnectPhoneNumberCountryCode._(TfArgLiteral('CU'));
  static const cw = ConnectPhoneNumberCountryCode._(TfArgLiteral('CW'));
  static const cy = ConnectPhoneNumberCountryCode._(TfArgLiteral('CY'));
  static const cz = ConnectPhoneNumberCountryCode._(TfArgLiteral('CZ'));
  static const cd = ConnectPhoneNumberCountryCode._(TfArgLiteral('CD'));
  static const dk = ConnectPhoneNumberCountryCode._(TfArgLiteral('DK'));
  static const dj = ConnectPhoneNumberCountryCode._(TfArgLiteral('DJ'));
  static const dm = ConnectPhoneNumberCountryCode._(TfArgLiteral('DM'));
  static const doCase = ConnectPhoneNumberCountryCode._(TfArgLiteral('DO'));
  static const tl = ConnectPhoneNumberCountryCode._(TfArgLiteral('TL'));
  static const ec = ConnectPhoneNumberCountryCode._(TfArgLiteral('EC'));
  static const eg = ConnectPhoneNumberCountryCode._(TfArgLiteral('EG'));
  static const sv = ConnectPhoneNumberCountryCode._(TfArgLiteral('SV'));
  static const gq = ConnectPhoneNumberCountryCode._(TfArgLiteral('GQ'));
  static const er = ConnectPhoneNumberCountryCode._(TfArgLiteral('ER'));
  static const ee = ConnectPhoneNumberCountryCode._(TfArgLiteral('EE'));
  static const et = ConnectPhoneNumberCountryCode._(TfArgLiteral('ET'));
  static const fk = ConnectPhoneNumberCountryCode._(TfArgLiteral('FK'));
  static const fo = ConnectPhoneNumberCountryCode._(TfArgLiteral('FO'));
  static const fj = ConnectPhoneNumberCountryCode._(TfArgLiteral('FJ'));
  static const fi = ConnectPhoneNumberCountryCode._(TfArgLiteral('FI'));
  static const fr = ConnectPhoneNumberCountryCode._(TfArgLiteral('FR'));
  static const pf = ConnectPhoneNumberCountryCode._(TfArgLiteral('PF'));
  static const ga = ConnectPhoneNumberCountryCode._(TfArgLiteral('GA'));
  static const gm = ConnectPhoneNumberCountryCode._(TfArgLiteral('GM'));
  static const ge = ConnectPhoneNumberCountryCode._(TfArgLiteral('GE'));
  static const de = ConnectPhoneNumberCountryCode._(TfArgLiteral('DE'));
  static const gh = ConnectPhoneNumberCountryCode._(TfArgLiteral('GH'));
  static const gi = ConnectPhoneNumberCountryCode._(TfArgLiteral('GI'));
  static const gr = ConnectPhoneNumberCountryCode._(TfArgLiteral('GR'));
  static const gl = ConnectPhoneNumberCountryCode._(TfArgLiteral('GL'));
  static const gd = ConnectPhoneNumberCountryCode._(TfArgLiteral('GD'));
  static const gu = ConnectPhoneNumberCountryCode._(TfArgLiteral('GU'));
  static const gt = ConnectPhoneNumberCountryCode._(TfArgLiteral('GT'));
  static const gg = ConnectPhoneNumberCountryCode._(TfArgLiteral('GG'));
  static const gn = ConnectPhoneNumberCountryCode._(TfArgLiteral('GN'));
  static const gw = ConnectPhoneNumberCountryCode._(TfArgLiteral('GW'));
  static const gy = ConnectPhoneNumberCountryCode._(TfArgLiteral('GY'));
  static const ht = ConnectPhoneNumberCountryCode._(TfArgLiteral('HT'));
  static const hn = ConnectPhoneNumberCountryCode._(TfArgLiteral('HN'));
  static const hk = ConnectPhoneNumberCountryCode._(TfArgLiteral('HK'));
  static const hu = ConnectPhoneNumberCountryCode._(TfArgLiteral('HU'));
  static const isCase = ConnectPhoneNumberCountryCode._(TfArgLiteral('IS'));
  static const inCase = ConnectPhoneNumberCountryCode._(TfArgLiteral('IN'));
  static const id = ConnectPhoneNumberCountryCode._(TfArgLiteral('ID'));
  static const ir = ConnectPhoneNumberCountryCode._(TfArgLiteral('IR'));
  static const iq = ConnectPhoneNumberCountryCode._(TfArgLiteral('IQ'));
  static const ie = ConnectPhoneNumberCountryCode._(TfArgLiteral('IE'));
  static const im = ConnectPhoneNumberCountryCode._(TfArgLiteral('IM'));
  static const il = ConnectPhoneNumberCountryCode._(TfArgLiteral('IL'));
  static const it = ConnectPhoneNumberCountryCode._(TfArgLiteral('IT'));
  static const ci = ConnectPhoneNumberCountryCode._(TfArgLiteral('CI'));
  static const jm = ConnectPhoneNumberCountryCode._(TfArgLiteral('JM'));
  static const jp = ConnectPhoneNumberCountryCode._(TfArgLiteral('JP'));
  static const je = ConnectPhoneNumberCountryCode._(TfArgLiteral('JE'));
  static const jo = ConnectPhoneNumberCountryCode._(TfArgLiteral('JO'));
  static const kz = ConnectPhoneNumberCountryCode._(TfArgLiteral('KZ'));
  static const ke = ConnectPhoneNumberCountryCode._(TfArgLiteral('KE'));
  static const ki = ConnectPhoneNumberCountryCode._(TfArgLiteral('KI'));
  static const kw = ConnectPhoneNumberCountryCode._(TfArgLiteral('KW'));
  static const kg = ConnectPhoneNumberCountryCode._(TfArgLiteral('KG'));
  static const la = ConnectPhoneNumberCountryCode._(TfArgLiteral('LA'));
  static const lv = ConnectPhoneNumberCountryCode._(TfArgLiteral('LV'));
  static const lb = ConnectPhoneNumberCountryCode._(TfArgLiteral('LB'));
  static const ls = ConnectPhoneNumberCountryCode._(TfArgLiteral('LS'));
  static const lr = ConnectPhoneNumberCountryCode._(TfArgLiteral('LR'));
  static const ly = ConnectPhoneNumberCountryCode._(TfArgLiteral('LY'));
  static const li = ConnectPhoneNumberCountryCode._(TfArgLiteral('LI'));
  static const lt = ConnectPhoneNumberCountryCode._(TfArgLiteral('LT'));
  static const lu = ConnectPhoneNumberCountryCode._(TfArgLiteral('LU'));
  static const mo = ConnectPhoneNumberCountryCode._(TfArgLiteral('MO'));
  static const mk = ConnectPhoneNumberCountryCode._(TfArgLiteral('MK'));
  static const mg = ConnectPhoneNumberCountryCode._(TfArgLiteral('MG'));
  static const mw = ConnectPhoneNumberCountryCode._(TfArgLiteral('MW'));
  static const my = ConnectPhoneNumberCountryCode._(TfArgLiteral('MY'));
  static const mv = ConnectPhoneNumberCountryCode._(TfArgLiteral('MV'));
  static const ml = ConnectPhoneNumberCountryCode._(TfArgLiteral('ML'));
  static const mt = ConnectPhoneNumberCountryCode._(TfArgLiteral('MT'));
  static const mh = ConnectPhoneNumberCountryCode._(TfArgLiteral('MH'));
  static const mr = ConnectPhoneNumberCountryCode._(TfArgLiteral('MR'));
  static const mu = ConnectPhoneNumberCountryCode._(TfArgLiteral('MU'));
  static const yt = ConnectPhoneNumberCountryCode._(TfArgLiteral('YT'));
  static const mx = ConnectPhoneNumberCountryCode._(TfArgLiteral('MX'));
  static const fm = ConnectPhoneNumberCountryCode._(TfArgLiteral('FM'));
  static const md = ConnectPhoneNumberCountryCode._(TfArgLiteral('MD'));
  static const mc = ConnectPhoneNumberCountryCode._(TfArgLiteral('MC'));
  static const mn = ConnectPhoneNumberCountryCode._(TfArgLiteral('MN'));
  static const me = ConnectPhoneNumberCountryCode._(TfArgLiteral('ME'));
  static const ms = ConnectPhoneNumberCountryCode._(TfArgLiteral('MS'));
  static const ma = ConnectPhoneNumberCountryCode._(TfArgLiteral('MA'));
  static const mz = ConnectPhoneNumberCountryCode._(TfArgLiteral('MZ'));
  static const mm = ConnectPhoneNumberCountryCode._(TfArgLiteral('MM'));
  static const na = ConnectPhoneNumberCountryCode._(TfArgLiteral('NA'));
  static const nr = ConnectPhoneNumberCountryCode._(TfArgLiteral('NR'));
  static const np = ConnectPhoneNumberCountryCode._(TfArgLiteral('NP'));
  static const nl = ConnectPhoneNumberCountryCode._(TfArgLiteral('NL'));
  static const an = ConnectPhoneNumberCountryCode._(TfArgLiteral('AN'));
  static const nc = ConnectPhoneNumberCountryCode._(TfArgLiteral('NC'));
  static const nz = ConnectPhoneNumberCountryCode._(TfArgLiteral('NZ'));
  static const ni = ConnectPhoneNumberCountryCode._(TfArgLiteral('NI'));
  static const ne = ConnectPhoneNumberCountryCode._(TfArgLiteral('NE'));
  static const ng = ConnectPhoneNumberCountryCode._(TfArgLiteral('NG'));
  static const nu = ConnectPhoneNumberCountryCode._(TfArgLiteral('NU'));
  static const kp = ConnectPhoneNumberCountryCode._(TfArgLiteral('KP'));
  static const mp = ConnectPhoneNumberCountryCode._(TfArgLiteral('MP'));
  static const no = ConnectPhoneNumberCountryCode._(TfArgLiteral('NO'));
  static const om = ConnectPhoneNumberCountryCode._(TfArgLiteral('OM'));
  static const pk = ConnectPhoneNumberCountryCode._(TfArgLiteral('PK'));
  static const pw = ConnectPhoneNumberCountryCode._(TfArgLiteral('PW'));
  static const pa = ConnectPhoneNumberCountryCode._(TfArgLiteral('PA'));
  static const pg = ConnectPhoneNumberCountryCode._(TfArgLiteral('PG'));
  static const py = ConnectPhoneNumberCountryCode._(TfArgLiteral('PY'));
  static const pe = ConnectPhoneNumberCountryCode._(TfArgLiteral('PE'));
  static const ph = ConnectPhoneNumberCountryCode._(TfArgLiteral('PH'));
  static const pn = ConnectPhoneNumberCountryCode._(TfArgLiteral('PN'));
  static const pl = ConnectPhoneNumberCountryCode._(TfArgLiteral('PL'));
  static const pt = ConnectPhoneNumberCountryCode._(TfArgLiteral('PT'));
  static const pr = ConnectPhoneNumberCountryCode._(TfArgLiteral('PR'));
  static const qa = ConnectPhoneNumberCountryCode._(TfArgLiteral('QA'));
  static const cg = ConnectPhoneNumberCountryCode._(TfArgLiteral('CG'));
  static const re = ConnectPhoneNumberCountryCode._(TfArgLiteral('RE'));
  static const ro = ConnectPhoneNumberCountryCode._(TfArgLiteral('RO'));
  static const ru = ConnectPhoneNumberCountryCode._(TfArgLiteral('RU'));
  static const rw = ConnectPhoneNumberCountryCode._(TfArgLiteral('RW'));
  static const bl = ConnectPhoneNumberCountryCode._(TfArgLiteral('BL'));
  static const sh = ConnectPhoneNumberCountryCode._(TfArgLiteral('SH'));
  static const kn = ConnectPhoneNumberCountryCode._(TfArgLiteral('KN'));
  static const lc = ConnectPhoneNumberCountryCode._(TfArgLiteral('LC'));
  static const mf = ConnectPhoneNumberCountryCode._(TfArgLiteral('MF'));
  static const pm = ConnectPhoneNumberCountryCode._(TfArgLiteral('PM'));
  static const vc = ConnectPhoneNumberCountryCode._(TfArgLiteral('VC'));
  static const ws = ConnectPhoneNumberCountryCode._(TfArgLiteral('WS'));
  static const sm = ConnectPhoneNumberCountryCode._(TfArgLiteral('SM'));
  static const st = ConnectPhoneNumberCountryCode._(TfArgLiteral('ST'));
  static const sa = ConnectPhoneNumberCountryCode._(TfArgLiteral('SA'));
  static const sn = ConnectPhoneNumberCountryCode._(TfArgLiteral('SN'));
  static const rs = ConnectPhoneNumberCountryCode._(TfArgLiteral('RS'));
  static const sc = ConnectPhoneNumberCountryCode._(TfArgLiteral('SC'));
  static const sl = ConnectPhoneNumberCountryCode._(TfArgLiteral('SL'));
  static const sg = ConnectPhoneNumberCountryCode._(TfArgLiteral('SG'));
  static const sx = ConnectPhoneNumberCountryCode._(TfArgLiteral('SX'));
  static const sk = ConnectPhoneNumberCountryCode._(TfArgLiteral('SK'));
  static const si = ConnectPhoneNumberCountryCode._(TfArgLiteral('SI'));
  static const sb = ConnectPhoneNumberCountryCode._(TfArgLiteral('SB'));
  static const so = ConnectPhoneNumberCountryCode._(TfArgLiteral('SO'));
  static const za = ConnectPhoneNumberCountryCode._(TfArgLiteral('ZA'));
  static const kr = ConnectPhoneNumberCountryCode._(TfArgLiteral('KR'));
  static const es = ConnectPhoneNumberCountryCode._(TfArgLiteral('ES'));
  static const lk = ConnectPhoneNumberCountryCode._(TfArgLiteral('LK'));
  static const sd = ConnectPhoneNumberCountryCode._(TfArgLiteral('SD'));
  static const sr = ConnectPhoneNumberCountryCode._(TfArgLiteral('SR'));
  static const sj = ConnectPhoneNumberCountryCode._(TfArgLiteral('SJ'));
  static const sz = ConnectPhoneNumberCountryCode._(TfArgLiteral('SZ'));
  static const se = ConnectPhoneNumberCountryCode._(TfArgLiteral('SE'));
  static const ch = ConnectPhoneNumberCountryCode._(TfArgLiteral('CH'));
  static const sy = ConnectPhoneNumberCountryCode._(TfArgLiteral('SY'));
  static const tw = ConnectPhoneNumberCountryCode._(TfArgLiteral('TW'));
  static const tj = ConnectPhoneNumberCountryCode._(TfArgLiteral('TJ'));
  static const tz = ConnectPhoneNumberCountryCode._(TfArgLiteral('TZ'));
  static const th = ConnectPhoneNumberCountryCode._(TfArgLiteral('TH'));
  static const tg = ConnectPhoneNumberCountryCode._(TfArgLiteral('TG'));
  static const tk = ConnectPhoneNumberCountryCode._(TfArgLiteral('TK'));
  static const to = ConnectPhoneNumberCountryCode._(TfArgLiteral('TO'));
  static const tt = ConnectPhoneNumberCountryCode._(TfArgLiteral('TT'));
  static const tn = ConnectPhoneNumberCountryCode._(TfArgLiteral('TN'));
  static const tr = ConnectPhoneNumberCountryCode._(TfArgLiteral('TR'));
  static const tm = ConnectPhoneNumberCountryCode._(TfArgLiteral('TM'));
  static const tc = ConnectPhoneNumberCountryCode._(TfArgLiteral('TC'));
  static const tv = ConnectPhoneNumberCountryCode._(TfArgLiteral('TV'));
  static const vi = ConnectPhoneNumberCountryCode._(TfArgLiteral('VI'));
  static const ug = ConnectPhoneNumberCountryCode._(TfArgLiteral('UG'));
  static const ua = ConnectPhoneNumberCountryCode._(TfArgLiteral('UA'));
  static const ae = ConnectPhoneNumberCountryCode._(TfArgLiteral('AE'));
  static const gb = ConnectPhoneNumberCountryCode._(TfArgLiteral('GB'));
  static const us = ConnectPhoneNumberCountryCode._(TfArgLiteral('US'));
  static const uy = ConnectPhoneNumberCountryCode._(TfArgLiteral('UY'));
  static const uz = ConnectPhoneNumberCountryCode._(TfArgLiteral('UZ'));
  static const vu = ConnectPhoneNumberCountryCode._(TfArgLiteral('VU'));
  static const va = ConnectPhoneNumberCountryCode._(TfArgLiteral('VA'));
  static const ve = ConnectPhoneNumberCountryCode._(TfArgLiteral('VE'));
  static const vn = ConnectPhoneNumberCountryCode._(TfArgLiteral('VN'));
  static const wf = ConnectPhoneNumberCountryCode._(TfArgLiteral('WF'));
  static const eh = ConnectPhoneNumberCountryCode._(TfArgLiteral('EH'));
  static const ye = ConnectPhoneNumberCountryCode._(TfArgLiteral('YE'));
  static const zm = ConnectPhoneNumberCountryCode._(TfArgLiteral('ZM'));
  static const zw = ConnectPhoneNumberCountryCode._(TfArgLiteral('ZW'));

  static const List<ConnectPhoneNumberCountryCode> values = [
    af,
    al,
    dz,
    as,
    ad,
    ao,
    ai,
    aq,
    ag,
    ar,
    am,
    aw,
    au,
    at,
    az,
    bs,
    bh,
    bd,
    bb,
    by,
    be,
    bz,
    bj,
    bm,
    bt,
    bo,
    ba,
    bw,
    br,
    io,
    vg,
    bn,
    bg,
    bf,
    bi,
    kh,
    cm,
    ca,
    cv,
    ky,
    cf,
    td,
    cl,
    cn,
    cx,
    cc,
    co,
    km,
    ck,
    cr,
    hr,
    cu,
    cw,
    cy,
    cz,
    cd,
    dk,
    dj,
    dm,
    doCase,
    tl,
    ec,
    eg,
    sv,
    gq,
    er,
    ee,
    et,
    fk,
    fo,
    fj,
    fi,
    fr,
    pf,
    ga,
    gm,
    ge,
    de,
    gh,
    gi,
    gr,
    gl,
    gd,
    gu,
    gt,
    gg,
    gn,
    gw,
    gy,
    ht,
    hn,
    hk,
    hu,
    isCase,
    inCase,
    id,
    ir,
    iq,
    ie,
    im,
    il,
    it,
    ci,
    jm,
    jp,
    je,
    jo,
    kz,
    ke,
    ki,
    kw,
    kg,
    la,
    lv,
    lb,
    ls,
    lr,
    ly,
    li,
    lt,
    lu,
    mo,
    mk,
    mg,
    mw,
    my,
    mv,
    ml,
    mt,
    mh,
    mr,
    mu,
    yt,
    mx,
    fm,
    md,
    mc,
    mn,
    me,
    ms,
    ma,
    mz,
    mm,
    na,
    nr,
    np,
    nl,
    an,
    nc,
    nz,
    ni,
    ne,
    ng,
    nu,
    kp,
    mp,
    no,
    om,
    pk,
    pw,
    pa,
    pg,
    py,
    pe,
    ph,
    pn,
    pl,
    pt,
    pr,
    qa,
    cg,
    re,
    ro,
    ru,
    rw,
    bl,
    sh,
    kn,
    lc,
    mf,
    pm,
    vc,
    ws,
    sm,
    st,
    sa,
    sn,
    rs,
    sc,
    sl,
    sg,
    sx,
    sk,
    si,
    sb,
    so,
    za,
    kr,
    es,
    lk,
    sd,
    sr,
    sj,
    sz,
    se,
    ch,
    sy,
    tw,
    tj,
    tz,
    th,
    tg,
    tk,
    to,
    tt,
    tn,
    tr,
    tm,
    tc,
    tv,
    vi,
    ug,
    ua,
    ae,
    gb,
    us,
    uy,
    uz,
    vu,
    va,
    ve,
    vn,
    wf,
    eh,
    ye,
    zm,
    zw,
  ];
}

/// Connect Phone Number enum for `type`.
extension type const ConnectPhoneNumberType._(TfArg<String> _)
    implements TfArg<String> {
  ConnectPhoneNumberType.variable(String name) : this._(TfArg.variable(name));
  ConnectPhoneNumberType.expression(String template)
    : this._(TfArg.expression(template));
  const ConnectPhoneNumberType.arg(TfArg<String> arg) : this._(arg);

  static const tollFree = ConnectPhoneNumberType._(TfArgLiteral('TOLL_FREE'));
  static const did = ConnectPhoneNumberType._(TfArgLiteral('DID'));
  static const uifn = ConnectPhoneNumberType._(TfArgLiteral('UIFN'));
  static const shared = ConnectPhoneNumberType._(TfArgLiteral('SHARED'));
  static const thirdPartyTf = ConnectPhoneNumberType._(
    TfArgLiteral('THIRD_PARTY_TF'),
  );
  static const thirdPartyDid = ConnectPhoneNumberType._(
    TfArgLiteral('THIRD_PARTY_DID'),
  );
  static const shortCode = ConnectPhoneNumberType._(TfArgLiteral('SHORT_CODE'));

  static const List<ConnectPhoneNumberType> values = [
    tollFree,
    did,
    uifn,
    shared,
    thirdPartyTf,
    thirdPartyDid,
    shortCode,
  ];
}

/// Factory wrapper for `aws_connect_phone_number`.
final class AwsConnectPhoneNumber extends Resource {
  AwsConnectPhoneNumber(
    super.localName, {
    required ConnectPhoneNumberCountryCode countryCode,
    TfArg<String>? description,
    TfArg<String>? prefix,
    TfArg<String>? region,
    TfArg<Map<String, String>>? tags,
    required RefTo<AwsConnectInstance> targetArn,
    required ConnectPhoneNumberType type,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'country_code': countryCode,
           'description': ?description,
           'prefix': ?prefix,
           'region': ?region,
           'tags': ?tags,
           'target_arn': targetArn.encodeAs('arn'),
           'type': type,
         },
       );

  static const String tfType = 'aws_connect_phone_number';

  @override
  Set<String> get sensitiveFields => _awsConnectPhoneNumberSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<AwsConnectPhoneNumber>`.
  RefTo<AwsConnectPhoneNumber> get ref => RefTo.of(this);

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `arn` attribute.
  TfRef<String> get arn => TfRef.attribute<String>(this, 'arn');

  /// Reference to `phone_number` attribute.
  TfRef<String> get phoneNumber =>
      TfRef.attribute<String>(this, 'phone_number');

  /// Reference to `status` attribute.
  TfRef<List<Map<String, Object?>>> get status =>
      TfRef.attribute<List<Map<String, Object?>>>(this, 'status');

  /// Reference to `country_code` attribute.
  TfRef<String> get countryCode =>
      TfRef.attribute<String>(this, 'country_code');

  /// Reference to `description` attribute.
  TfRef<String> get description => TfRef.attribute<String>(this, 'description');

  /// Reference to `prefix` attribute.
  TfRef<String> get prefix => TfRef.attribute<String>(this, 'prefix');

  /// Reference to `region` attribute.
  TfRef<String> get region => TfRef.attribute<String>(this, 'region');

  /// Reference to `tags` attribute.
  TfRef<Map<String, String>> get tags =>
      TfRef.attribute<Map<String, String>>(this, 'tags');

  /// Reference to `target_arn` attribute.
  TfRef<String> get targetArn => TfRef.attribute<String>(this, 'target_arn');

  /// Reference to `type` attribute.
  TfRef<String> get type => TfRef.attribute<String>(this, 'type');
}

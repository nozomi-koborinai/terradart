/// Compares two SemVer 2.0.0 version strings (`major.minor.patch[-pre][+build]`).
///
/// Returns a negative integer when [a] precedes [b], zero when equal (ignoring
/// build metadata), a positive integer when [a] follows [b], or `null` if
/// either string is not valid SemVer.
int? compareVersions(String a, String b) {
  final x = _semver.firstMatch(a);
  final y = _semver.firstMatch(b);
  if (x == null || y == null) return null;
  for (var i = 1; i <= 3; i++) {
    final c = int.parse(x[i]!).compareTo(int.parse(y[i]!));
    if (c != 0) return c;
  }
  final (pa, pb) = (x[4], y[4]);
  if (pa == null || pb == null) {
    return pa == pb ? 0 : (pa == null ? 1 : -1);
  }
  final ia = pa.split('.');
  final ib = pb.split('.');
  for (var i = 0; i < ia.length && i < ib.length; i++) {
    final na = int.tryParse(ia[i]);
    final nb = int.tryParse(ib[i]);
    final c = na != null && nb != null
        ? na.compareTo(nb)
        : na != null
        ? -1
        : nb != null
        ? 1
        : ia[i].compareTo(ib[i]);
    if (c != 0) return c;
  }
  return ia.length.compareTo(ib.length);
}

final _semver = RegExp(
  r'^(\d+)\.(\d+)\.(\d+)(?:-([0-9A-Za-z.-]+))?(?:\+[0-9A-Za-z.-]+)?$',
);

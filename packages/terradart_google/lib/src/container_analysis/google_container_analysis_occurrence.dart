// GENERATED FILE - DO NOT EDIT
// Run `terradart wrap` to regenerate.
import 'package:meta/meta.dart';
import 'package:terradart_core/terradart_core.dart';

import '../container_analysis/google_container_analysis_note.dart'
    show GoogleContainerAnalysisNote;

/// Sensitive field paths for `google_container_analysis_occurrence`.
const Set<String> _googleContainerAnalysisOccurrenceSensitive = <String>{};

/// Typed helper for the `attestation` block of
/// `google_container_analysis_occurrence` (derived from provider schema).
@immutable
final class ContainerAnalysisOccurrenceAttestation {
  const ContainerAnalysisOccurrenceAttestation({
    required this.serializedPayload,
    required this.signatures,
  });

  final TfArg<String> serializedPayload;

  final List<ContainerAnalysisOccurrenceSignatures> signatures;

  @internal
  Map<String, Object?> encode() => {
    'serialized_payload': serializedPayload.toTfJson(),
    'signatures': [for (final e in signatures) e.encode()],
  };
}

/// Typed helper for the `attestation.signatures` block of
/// `google_container_analysis_occurrence` (derived from provider schema).
@immutable
final class ContainerAnalysisOccurrenceSignatures {
  const ContainerAnalysisOccurrenceSignatures({
    required this.publicKeyId,
    this.signature,
  });

  final TfArg<String> publicKeyId;

  final TfArg<String>? signature;

  @internal
  Map<String, Object?> encode() => {
    'public_key_id': publicKeyId.toTfJson(),
    'signature': ?signature?.toTfJson(),
  };
}

/// Factory wrapper for `google_container_analysis_occurrence`.
///
/// An occurrence is an instance of a Note, or type of analysis that can be done
/// for a resource.
///
/// Container Analysis occurrence — an instance of a [GoogleContainerAnalysisNote]
/// attached to a concrete resource URI (typically a container image).
///
/// Attestation occurrences require a base64 `serialized_payload` and at least
/// one signature (`public_key_id` + optional `signature`). See Binary
/// Authorization's "Creating Attestations" guide for payload formats.
///
/// Example:
/// ```dart
/// const projectId = 'my-project';
/// final note = add(GoogleContainerAnalysisNote(
///   'note',
///   name: .literal('note'),
///   attestationAuthority: ContainerAnalysisNoteAttestationAuthority(
///     hint: ContainerAnalysisNoteHint(
///       humanReadableName: .literal('Attestation note'),
///     ),
///   ),
/// ));
/// GoogleContainerAnalysisOccurrence(
///   'image_attestation',
///   noteName: note.ref,
///   resourceUri: TfArg.literal('https://gcr.io/$projectId/app@sha256:…'),
///   attestation: ContainerAnalysisOccurrenceAttestation(
///     serializedPayload: TfArg.literal('<base64-payload>'),
///     signatures: [
///       .new(
///         publicKeyId: TfArg.literal('//cloudkms.googleapis.com/…'),
///         signature: TfArg.literal('<base64-signature>'),
///       ),
///     ],
///   ),
/// );
/// ```
final class GoogleContainerAnalysisOccurrence extends Resource {
  GoogleContainerAnalysisOccurrence(
    super.localName, {
    required RefTo<GoogleContainerAnalysisNote> noteName,
    required TfArg<String> resourceUri,
    required ContainerAnalysisOccurrenceAttestation attestation,
    TfArg<String>? remediation,
    TfArg<String>? deletionPolicy,
    TfArg<String>? project,
    super.lifecycle,
    super.dependsOn,
    super.provider,
    super.timeouts,
  }) : super(
         terraformType: tfType,
         argMap: {
           'note_name': noteName.encodeAs('id'),
           'resource_uri': resourceUri,
           'attestation': TfArg.literal(attestation.encode()),
           'remediation': ?remediation,
           'deletion_policy': ?deletionPolicy,
           'project': ?project,
         },
       );

  static const String tfType = 'google_container_analysis_occurrence';

  @override
  Set<String> get sensitiveFields =>
      _googleContainerAnalysisOccurrenceSensitive;

  /// A reference to this resource, for arguments typed
  /// `RefTo<GoogleContainerAnalysisOccurrence>`.
  RefTo<GoogleContainerAnalysisOccurrence> get ref => RefTo.of(this);

  /// Reference to `name` attribute.
  TfRef<String> get name => TfRef.attribute<String>(this, 'name');

  /// Reference to `kind` attribute.
  TfRef<String> get kindAttr => TfRef.attribute<String>(this, 'kind');

  /// Reference to `id` attribute.
  TfRef<String> get id => TfRef.attribute<String>(this, 'id');

  /// Reference to `create_time` attribute.
  TfRef<String> get createTime => TfRef.attribute<String>(this, 'create_time');

  /// Reference to `update_time` attribute.
  TfRef<String> get updateTime => TfRef.attribute<String>(this, 'update_time');

  /// Reference to `deletion_policy` attribute.
  TfRef<String> get deletionPolicy =>
      TfRef.attribute<String>(this, 'deletion_policy');

  /// Reference to `note_name` attribute.
  TfRef<String> get noteName => TfRef.attribute<String>(this, 'note_name');

  /// Reference to `project` attribute.
  TfRef<String> get project => TfRef.attribute<String>(this, 'project');

  /// Reference to `remediation` attribute.
  TfRef<String> get remediation => TfRef.attribute<String>(this, 'remediation');

  /// Reference to `resource_uri` attribute.
  TfRef<String> get resourceUri =>
      TfRef.attribute<String>(this, 'resource_uri');
}

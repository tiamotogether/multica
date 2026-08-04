import 'models.dart';

abstract interface class CloudAdapter {
  Future<HandoffPackage> getHandoff({
    required String officeId,
    required String handoffId,
  });

  Future<ClaimResult> claimHandoff({
    required HandoffPackage handoff,
    required String desktopSessionId,
    required String hostId,
    required String idempotencyKey,
  });

  Future<OperationTicket> issueLocalOperationTicket({
    required String officeId,
    required String hostId,
    required String workContextId,
    required String action,
    String? grantId,
    String? intentId,
    String? handoffId,
  });

  Future<CloudGrantSummary> registerFolderGrant({
    required FolderGrant localGrant,
    required String ticketProof,
    required String idempotencyKey,
  });

  Future<CloudGrantSummary> revokeFolderGrant({
    required CloudGrantSummary grant,
    required String reason,
    required String idempotencyKey,
  });

  Future<List<CloudGrantSummary>> listFolderGrants({
    required String officeId,
    required String hostId,
    String? workContextId,
  });

  Future<WritebackIntent> createWritebackIntent({
    required String officeId,
    required String workContextId,
    required String grantId,
    required String baseRevision,
    required String changeSetHash,
    required String impactSummary,
    required String idempotencyKey,
  });

  Future<WritebackIntent> registerWritebackPreview({
    required WritebackIntent intent,
    required WritebackPreview preview,
    required String idempotencyKey,
  });

  Future<WritebackIntent> getWritebackIntent({
    required String officeId,
    required String intentId,
  });

  Future<OperationTicket> issueApplyTicket({
    required WritebackIntent intent,
    required MergedFolderGrant grant,
    required WritebackPreview preview,
    required String idempotencyKey,
  });

  Future<WritebackIntent> reportWritebackResult({
    required WritebackIntent intent,
    required LocalApplyResult result,
    required String operationId,
    required String idempotencyKey,
  });

  Stream<GaeaEvent> events({
    required String officeId,
    required int afterSequence,
  });

  Future<void> acknowledgeEvents({
    required String officeId,
    required int sequence,
  });
}

abstract interface class LocalAccessAdapter {
  Future<HostStatus> getHostStatus();

  Future<FolderSelection> selectFolder({
    required String officeId,
    required String workContextId,
    required OperationTicket ticket,
    required ForegroundIntent foregroundIntent,
  });

  Future<FolderGrant> createFolderGrant({
    required String officeId,
    required String workContextId,
    required String userId,
    required FolderSelection selection,
    required Set<FolderOperation> operations,
    required DateTime expiresAt,
    required OperationTicket ticket,
  });

  Future<List<FolderGrant>> listFolderGrants({
    required String officeId,
    String? workContextId,
  });

  Future<FolderGrant> revokeFolderGrant({
    required String officeId,
    required String grantId,
    required String reason,
  });

  Future<WritebackPreview> prepareWriteback({
    required WritebackIntent intent,
    required MergedFolderGrant grant,
    required List<ChangeSetEntry> entries,
    required OperationTicket ticket,
  });

  Future<List<PreviewFileEntry>> getWritebackPreview({
    required String previewId,
  });

  Future<LocalApplyResult> applyWriteback({
    required WritebackIntent intent,
    required MergedFolderGrant grant,
    required WritebackPreview preview,
    required OperationTicket ticket,
  });

  Future<WritebackState> cancelLocalOperation({required String operationId});

  Future<List<LocalAuditRow>> getLocalAuditSummary({
    required String officeId,
    String? workContextId,
    String? grantId,
    String? intentId,
  });
}

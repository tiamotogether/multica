import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../adapters/fake_cloud_adapter.dart';
import '../adapters/fake_local_access_adapter.dart';
import '../application/neo_station_coordinator.dart';
import '../domain/models.dart';

final class NeoStationApp extends StatefulWidget {
  const NeoStationApp({
    required this.coordinator,
    required this.fakeCloud,
    required this.fakeLocal,
    super.key,
  });

  final NeoStationCoordinator coordinator;
  final FakeCloudAdapter fakeCloud;
  final FakeLocalAccessAdapter fakeLocal;

  @override
  State<NeoStationApp> createState() => _NeoStationAppState();
}

final class _NeoStationAppState extends State<NeoStationApp> {
  @override
  void initState() {
    super.initState();
    unawaited(widget.coordinator.initialize());
  }

  @override
  void dispose() {
    unawaited(widget.coordinator.dispose());
    unawaited(widget.fakeCloud.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'GAEA AI Neo Station',
    debugShowCheckedModeBanner: false,
    themeMode: ThemeMode.dark,
    darkTheme: ThemeData(
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF7C6CF2),
        brightness: Brightness.dark,
        surface: const Color(0xFF16181C),
      ),
      scaffoldBackgroundColor: const Color(0xFF101114),
      useMaterial3: true,
      textTheme: const TextTheme(
        headlineSmall: TextStyle(fontWeight: FontWeight.w700),
        titleMedium: TextStyle(fontWeight: FontWeight.w600),
      ),
    ),
    home: StreamBuilder<DesktopSnapshot>(
      stream: widget.coordinator.changes,
      initialData: widget.coordinator.snapshot,
      builder: (context, state) => NeoStationShell(
        coordinator: widget.coordinator,
        fakeCloud: widget.fakeCloud,
        fakeLocal: widget.fakeLocal,
        snapshot: state.data ?? widget.coordinator.snapshot,
      ),
    ),
  );
}

final class OpenSearchIntent extends Intent {
  const OpenSearchIntent();
}

final class NeoStationShell extends StatefulWidget {
  const NeoStationShell({
    required this.coordinator,
    required this.fakeCloud,
    required this.fakeLocal,
    required this.snapshot,
    super.key,
  });

  final NeoStationCoordinator coordinator;
  final FakeCloudAdapter fakeCloud;
  final FakeLocalAccessAdapter fakeLocal;
  final DesktopSnapshot snapshot;

  @override
  State<NeoStationShell> createState() => _NeoStationShellState();
}

final class _NeoStationShellState extends State<NeoStationShell> {
  final FocusNode _searchFocus = FocusNode();
  bool _busy = false;

  @override
  void dispose() {
    _searchFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Shortcuts(
    shortcuts: const {
      SingleActivator(LogicalKeyboardKey.keyK, meta: true): OpenSearchIntent(),
      SingleActivator(LogicalKeyboardKey.keyK, control: true):
          OpenSearchIntent(),
    },
    child: Actions(
      actions: {
        OpenSearchIntent: CallbackAction<OpenSearchIntent>(
          onInvoke: (_) {
            _searchFocus.requestFocus();
            return null;
          },
        ),
      },
      child: Focus(
        autofocus: true,
        child: Scaffold(
          body: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: constraints.maxWidth < 1180
                    ? 1180
                    : constraints.maxWidth,
                height: constraints.maxHeight,
                child: Row(
                  children: [
                    _Sidebar(snapshot: widget.snapshot),
                    Expanded(
                      child: Column(
                        children: [
                          _TopBar(
                            snapshot: widget.snapshot,
                            searchFocus: _searchFocus,
                          ),
                          Expanded(
                            child: LocalResourcesPage(
                              snapshot: widget.snapshot,
                              busy: _busy,
                              onAction: _runAction,
                              coordinator: widget.coordinator,
                              fakeCloud: widget.fakeCloud,
                              fakeLocal: widget.fakeLocal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );

  Future<void> _runAction(Future<void> Function() action) async {
    if (_busy) {
      return;
    }
    setState(() => _busy = true);
    try {
      await action();
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }
}

final class _Sidebar extends StatelessWidget {
  const _Sidebar({required this.snapshot});

  final DesktopSnapshot snapshot;

  @override
  Widget build(BuildContext context) => Container(
    width: 228,
    decoration: const BoxDecoration(
      color: Color(0xFF131519),
      border: Border(right: BorderSide(color: Color(0xFF292C33))),
    ),
    padding: const EdgeInsets.fromLTRB(14, 20, 14, 14),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(10, 4, 10, 22),
          child: Text(
            'GAEA AI\nNeo Station',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
        ),
        const _NavItem(
          icon: Icons.space_dashboard_outlined,
          label: 'Workbench',
        ),
        const _NavItem(icon: Icons.check_circle_outline, label: 'My Tasks'),
        const _NavItem(icon: Icons.view_kanban_outlined, label: 'Projects'),
        const _NavItem(icon: Icons.library_books_outlined, label: 'Knowledge'),
        const _NavItem(
          icon: Icons.smart_toy_outlined,
          label: 'Digital Employees',
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Divider(height: 1),
        ),
        const _NavItem(
          icon: Icons.folder_copy_outlined,
          label: 'Local Resources',
          selected: true,
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF1B1E24),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                snapshot.officeName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(
                    snapshot.cloudConnected
                        ? Icons.cloud_done
                        : Icons.cloud_off,
                    size: 15,
                    color: snapshot.cloudConnected
                        ? const Color(0xFF77D4A3)
                        : const Color(0xFFE9A26F),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      snapshot.cloudConnected
                          ? 'Cloud connected'
                          : 'Cloud offline',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

final class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    this.selected = false,
  });

  final IconData icon;
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) => Container(
    height: 42,
    margin: const EdgeInsets.only(bottom: 4),
    padding: const EdgeInsets.symmetric(horizontal: 10),
    decoration: BoxDecoration(
      color: selected ? const Color(0xFF29263D) : Colors.transparent,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(
      children: [
        Icon(icon, size: 19, color: selected ? const Color(0xFFC8BEFF) : null),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: selected ? const Color(0xFFE7E1FF) : null,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ],
    ),
  );
}

final class _TopBar extends StatelessWidget {
  const _TopBar({required this.snapshot, required this.searchFocus});

  final DesktopSnapshot snapshot;
  final FocusNode searchFocus;

  @override
  Widget build(BuildContext context) => Container(
    height: 58,
    decoration: const BoxDecoration(
      color: Color(0xFF14161A),
      border: Border(bottom: BorderSide(color: Color(0xFF292C33))),
    ),
    padding: const EdgeInsets.symmetric(horizontal: 24),
    child: Row(
      children: [
        Expanded(
          child: Text(
            'Collaborative execution · ${snapshot.officeName}',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        SizedBox(
          width: 290,
          child: TextField(
            focusNode: searchFocus,
            decoration: InputDecoration(
              isDense: true,
              hintText: 'Search',
              prefixIcon: const Icon(Icons.search, size: 18),
              suffixText: '⌘/Ctrl K',
              filled: true,
              fillColor: const Color(0xFF1C1F24),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        const Icon(Icons.inbox_outlined),
      ],
    ),
  );
}

final class LocalResourcesPage extends StatelessWidget {
  const LocalResourcesPage({
    required this.snapshot,
    required this.busy,
    required this.onAction,
    required this.coordinator,
    required this.fakeCloud,
    required this.fakeLocal,
    super.key,
  });

  final DesktopSnapshot snapshot;
  final bool busy;
  final Future<void> Function(Future<void> Function()) onAction;
  final NeoStationCoordinator coordinator;
  final FakeCloudAdapter fakeCloud;
  final FakeLocalAccessAdapter fakeLocal;

  @override
  Widget build(BuildContext context) {
    final activeGrant = snapshot.grants
        .where((item) => item.isActive)
        .firstOrNull;
    return ColoredBox(
      color: const Color(0xFF101114),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Local Resources',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Claim handoffs, grant the smallest folder scope, preview changes, and inspect local audit evidence.',
                        style: TextStyle(color: Color(0xFFA8ADB8)),
                      ),
                    ],
                  ),
                ),
                _StatusPill(phase: snapshot.phase),
              ],
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF272236),
                border: Border.all(color: const Color(0xFF514673)),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                children: [
                  Icon(Icons.science_outlined, color: Color(0xFFC8BEFF)),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Contract Mock mode — stateful API and gRPC fakes are running. This does not prove signing, notarization, installer, or production connectivity.',
                    ),
                  ),
                ],
              ),
            ),
            if (snapshot.message != null) ...[
              const SizedBox(height: 12),
              _MessageBanner(snapshot: snapshot),
            ],
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      _HostCard(snapshot: snapshot),
                      const SizedBox(height: 14),
                      _HandoffCard(
                        snapshot: snapshot,
                        busy: busy,
                        onClaim: () => onAction(
                          () => coordinator.openAndClaimHandoff('handoff-demo'),
                        ),
                      ),
                      const SizedBox(height: 14),
                      _GrantCard(
                        snapshot: snapshot,
                        busy: busy,
                        onGrant: () => onAction(
                          () => coordinator.addFolderGrant(
                            workContextId:
                                snapshot.handoff?.workContextId ??
                                'work-neo-station',
                            operations: const {
                              FolderOperation.read,
                              FolderOperation.modify,
                              FolderOperation.create,
                            },
                            expiresAt: DateTime.now().toUtc().add(
                              const Duration(hours: 1),
                            ),
                            foregroundIntent: ForegroundIntent.fromUserAction(),
                          ),
                        ),
                        onRevoke: activeGrant == null
                            ? null
                            : () => onAction(
                                () => coordinator.revokeGrant(
                                  activeGrant,
                                  'user requested in contract mock',
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    children: [
                      _WritebackCard(
                        snapshot: snapshot,
                        grant: activeGrant,
                        busy: busy,
                        onPrepare: activeGrant == null
                            ? null
                            : () => onAction(
                                () => coordinator.prepareWriteback(
                                  grant: activeGrant,
                                  baseRevision:
                                      snapshot.handoff?.materialRevision ??
                                      'sdd-v1.0',
                                  changeSetHash: 'mock-change-set-v1',
                                  entries: [
                                    ChangeSetEntry(
                                      logicalPath: 'docs/neo-summary.md',
                                      operation: WritebackOperation.create,
                                      mediaType: 'text/markdown',
                                      content: utf8.encode(
                                        '# Neo Station\nApproved contract mock content.\n',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                        onApprove: snapshot.writebackIntent == null
                            ? null
                            : () => onAction(() async {
                                fakeCloud.approveIntent(
                                  snapshot.writebackIntent!.intentId,
                                );
                                await coordinator.refreshWritebackApproval();
                              }),
                        onApply:
                            activeGrant == null ||
                                snapshot.writebackIntent?.state !=
                                    WritebackState.approved
                            ? null
                            : () => onAction(
                                () => coordinator.applyWriteback(activeGrant),
                              ),
                        onNextUnknown: () {
                          fakeLocal.nextApplyResult = WritebackState.unknown;
                        },
                        onNextConflict: () {
                          fakeLocal.nextApplyResult = WritebackState.conflict;
                        },
                      ),
                      const SizedBox(height: 14),
                      _AuditCard(rows: snapshot.auditRows),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

final class _HostCard extends StatelessWidget {
  const _HostCard({required this.snapshot});

  final DesktopSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final host = snapshot.hostStatus;
    return _Panel(
      title: 'Signed host status',
      icon: Icons.computer_outlined,
      child: host == null
          ? const LinearProgressIndicator()
          : Column(
              children: [
                _KeyValue(label: 'Host', value: host.hostId),
                _KeyValue(label: 'Platform', value: host.platform),
                _KeyValue(
                  label: 'Protocol',
                  value: '${host.protocolMajor}.${host.protocolMinor}',
                ),
                _KeyValue(label: 'Signature', value: host.signatureState.name),
                _KeyValue(label: 'Health', value: host.health.name),
              ],
            ),
    );
  }
}

final class _HandoffCard extends StatelessWidget {
  const _HandoffCard({
    required this.snapshot,
    required this.busy,
    required this.onClaim,
  });

  final DesktopSnapshot snapshot;
  final bool busy;
  final VoidCallback onClaim;

  @override
  Widget build(BuildContext context) {
    final handoff = snapshot.handoff;
    return _Panel(
      title: 'Web → desktop handoff',
      icon: Icons.move_to_inbox_outlined,
      action: FilledButton.tonal(
        onPressed: busy || handoff?.state == HandoffState.claimed
            ? null
            : onClaim,
        child: Text(
          handoff?.state == HandoffState.claimed ? 'Claimed' : 'Claim demo',
        ),
      ),
      child: handoff == null
          ? const Text(
              'Open a safe handoff ID. Claim verifies office, WorkContext, material revision, host, expiry, capability, and version.',
              style: TextStyle(color: Color(0xFFA8ADB8)),
            )
          : Column(
              children: [
                _KeyValue(label: 'Office', value: handoff.officeName),
                _KeyValue(label: 'WorkContext', value: handoff.workContextId),
                _KeyValue(label: 'Material', value: handoff.materialRevision),
                _KeyValue(label: 'State', value: handoff.state.name),
              ],
            ),
    );
  }
}

final class _GrantCard extends StatelessWidget {
  const _GrantCard({
    required this.snapshot,
    required this.busy,
    required this.onGrant,
    this.onRevoke,
  });

  final DesktopSnapshot snapshot;
  final bool busy;
  final VoidCallback onGrant;
  final VoidCallback? onRevoke;

  @override
  Widget build(BuildContext context) => _Panel(
    title: 'Least-privilege folder grants',
    icon: Icons.folder_open_outlined,
    action: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextButton(
          onPressed: busy ? null : onRevoke,
          child: const Text('Revoke'),
        ),
        const SizedBox(width: 8),
        FilledButton.tonal(
          onPressed: busy ? null : onGrant,
          child: const Text('Add grant'),
        ),
      ],
    ),
    child: snapshot.grants.isEmpty
        ? const Text(
            'No jointly active grants. Folder paths remain inside Local Access.',
            style: TextStyle(color: Color(0xFFA8ADB8)),
          )
        : Column(
            children: snapshot.grants
                .map(
                  (grant) => Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(11),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1B1E24),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        _KeyValue(
                          label: 'Logical root',
                          value: grant.local.logicalRoot,
                        ),
                        _KeyValue(
                          label: 'Operations',
                          value: grant.local.operations
                              .map((item) => item.name)
                              .join(', '),
                        ),
                        _KeyValue(
                          label: 'Merged state',
                          value: grant.isActive ? 'active' : 'fail-closed',
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
  );
}

final class _WritebackCard extends StatelessWidget {
  const _WritebackCard({
    required this.snapshot,
    required this.grant,
    required this.busy,
    required this.onPrepare,
    required this.onApprove,
    required this.onApply,
    required this.onNextUnknown,
    required this.onNextConflict,
  });

  final DesktopSnapshot snapshot;
  final MergedFolderGrant? grant;
  final bool busy;
  final VoidCallback? onPrepare;
  final VoidCallback? onApprove;
  final VoidCallback? onApply;
  final VoidCallback onNextUnknown;
  final VoidCallback onNextConflict;

  @override
  Widget build(BuildContext context) {
    final preview = snapshot.preview;
    return _Panel(
      title: 'Writeback preview and apply',
      icon: Icons.difference_outlined,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (preview == null)
            const Text(
              'Prepare creates an isolated logical diff. It does not change source files.',
              style: TextStyle(color: Color(0xFFA8ADB8)),
            )
          else ...[
            _KeyValue(label: 'Preview', value: preview.previewId),
            _KeyValue(label: 'Version', value: '${preview.version}'),
            _KeyValue(
              label: 'Counts',
              value:
                  '+${preview.counts.created}  ~${preview.counts.modified}  →${preview.counts.moved}  −${preview.counts.deleted}',
            ),
            for (final entry in preview.entries)
              Container(
                margin: const EdgeInsets.only(top: 8),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF1B1E24),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Text(entry.operation.name.toUpperCase()),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        entry.logicalPath,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            if (snapshot.lastApplyResult != null) ...[
              const SizedBox(height: 10),
              Text(snapshot.lastApplyResult!.safeSummary),
            ],
          ],
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.tonal(
                onPressed: busy ? null : onPrepare,
                child: const Text('Prepare preview'),
              ),
              OutlinedButton(
                onPressed: busy ? null : onApprove,
                child: const Text('Simulate approver'),
              ),
              FilledButton(
                onPressed: busy ? null : onApply,
                child: const Text('Apply once'),
              ),
              PopupMenuButton<String>(
                enabled: !busy,
                tooltip: 'Contract failure scenario',
                onSelected: (value) {
                  if (value == 'unknown') {
                    onNextUnknown();
                  } else {
                    onNextConflict();
                  }
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(
                    value: 'conflict',
                    child: Text('Next apply: conflict'),
                  ),
                  PopupMenuItem(
                    value: 'unknown',
                    child: Text('Next apply: unknown'),
                  ),
                ],
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 9),
                  child: Text('Failure scenario ▾'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

final class _AuditCard extends StatelessWidget {
  const _AuditCard({required this.rows});

  final List<LocalAuditRow> rows;

  @override
  Widget build(BuildContext context) => _Panel(
    title: 'Local audit summary',
    icon: Icons.policy_outlined,
    child: rows.isEmpty
        ? const Text(
            'No local actions yet.',
            style: TextStyle(color: Color(0xFFA8ADB8)),
          )
        : Column(
            children: rows
                .take(6)
                .map(
                  (row) => Padding(
                    padding: const EdgeInsets.only(bottom: 9),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          row.result == 'succeeded'
                              ? Icons.check_circle_outline
                              : Icons.info_outline,
                          size: 17,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('${row.action} · ${row.result}'),
                              Text(
                                row.safeSummary,
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(color: const Color(0xFFA8ADB8)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
  );
}

final class _Panel extends StatelessWidget {
  const _Panel({
    required this.title,
    required this.icon,
    required this.child,
    this.action,
  });

  final String title;
  final IconData icon;
  final Widget child;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: const Color(0xFF17191E),
      border: Border.all(color: const Color(0xFF2B2E35)),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(icon, size: 19, color: const Color(0xFFB9ACFF)),
            const SizedBox(width: 9),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            ?action,
          ],
        ),
        const SizedBox(height: 15),
        child,
      ],
    ),
  );
}

final class _KeyValue extends StatelessWidget {
  const _KeyValue({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 7),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 108,
          child: Text(label, style: const TextStyle(color: Color(0xFF9096A2))),
        ),
        Expanded(child: Text(value, overflow: TextOverflow.ellipsis)),
      ],
    ),
  );
}

final class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.phase});

  final ViewPhase phase;

  @override
  Widget build(BuildContext context) {
    final isGood = phase == ViewPhase.ready || phase == ViewPhase.refreshing;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: isGood ? const Color(0xFF1C392C) : const Color(0xFF3A2921),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(phase.name),
    );
  }
}

final class _MessageBanner extends StatelessWidget {
  const _MessageBanner({required this.snapshot});

  final DesktopSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final warning = {
      ViewPhase.denied,
      ViewPhase.conflict,
      ViewPhase.offline,
      ViewPhase.desktopServiceOffline,
      ViewPhase.protocolMismatch,
      ViewPhase.localResultUnknown,
    }.contains(snapshot.phase);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: warning ? const Color(0xFF3A2921) : const Color(0xFF1B3028),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            warning ? Icons.warning_amber : Icons.check_circle_outline,
            size: 19,
          ),
          const SizedBox(width: 9),
          Expanded(child: Text(snapshot.message!)),
          if (snapshot.traceId != null)
            Text(
              'Trace ${snapshot.traceId}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
        ],
      ),
    );
  }
}

extension _FirstOrNull<T> on Iterable<T> {
  T? get firstOrNull {
    final iterator = this.iterator;
    return iterator.moveNext() ? iterator.current : null;
  }
}

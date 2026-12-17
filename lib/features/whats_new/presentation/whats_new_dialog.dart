import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_settings.dart';
import '../../../l10n/l10n.dart';
import '../../auth/application/auth_providers.dart';
import '../domain/whats_new.dart';

/// The release whose «ما الجديد» this device has seen.
class WhatsNewSeen extends Notifier<String?> {
  static const key = 'whatsNew.seen';

  @override
  String? build() => ref.read(sharedPreferencesProvider).getString(key);

  void markSeen() {
    ref.read(sharedPreferencesProvider).setString(key, WhatsNew.release);
    state = WhatsNew.release;
  }
}

final whatsNewSeenProvider = NotifierProvider<WhatsNewSeen, String?>(WhatsNewSeen.new);

/// Opens «ما الجديد» for the signed-in user and marks it seen: [onlyUnseen]
/// (after an update) lists what came since the last release seen here,
/// otherwise (from the profile) every item.
Future<void> showWhatsNew(BuildContext context, WidgetRef ref, {bool onlyUnseen = false}) async {
  final items = WhatsNew.forUser(ref.read(permissionsProvider),
      after: onlyUnseen ? ref.read(whatsNewSeenProvider) : null);
  ref.read(whatsNewSeenProvider.notifier).markSeen();
  if (items.isEmpty) return;
  await showDialog<void>(context: context, builder: (_) => WhatsNewDialog(items: items));
}

/// Shows «ما الجديد» once after an update, over whatever screen opens first.
class WhatsNewGate extends ConsumerStatefulWidget {
  const WhatsNewGate({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<WhatsNewGate> createState() => _WhatsNewGateState();
}

class _WhatsNewGateState extends ConsumerState<WhatsNewGate> {
  bool _asked = false;

  @override
  Widget build(BuildContext context) {
    if (!_asked &&
        WhatsNew.shouldShow(seen: ref.watch(whatsNewSeenProvider), perms: ref.watch(permissionsProvider))) {
      _asked = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) showWhatsNew(context, ref, onlyUnseen: true);
      });
    }
    return widget.child;
  }
}

class WhatsNewDialog extends StatelessWidget {
  const WhatsNewDialog({super.key, required this.items});

  final List<WhatsNewItem> items;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return AlertDialog(
      key: const Key('whatsNew.dialog'),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      title: Row(
        children: [
          Icon(Icons.verified, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Expanded(child: Text(l10n.whatsNewHeading)),
        ],
      ),
      content: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.whatsNewIntro, style: theme.textTheme.bodySmall),
              for (final (n, i) in items.indexed) ...[
                const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 12,
                      backgroundColor: theme.colorScheme.primaryContainer,
                      child: Text('${n + 1}', style: theme.textTheme.labelMedium),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l10n.whatsNewTitle(i.id), style: theme.textTheme.titleSmall),
                          const SizedBox(height: 2),
                          Text(l10n.whatsNewBody(i.id), style: theme.textTheme.bodyMedium),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        FilledButton(
          key: const Key('whatsNew.ok'),
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.whatsNewOk),
        ),
      ],
    );
  }
}

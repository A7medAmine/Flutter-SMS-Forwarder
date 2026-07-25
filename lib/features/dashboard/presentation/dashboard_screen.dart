import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/permissions/permissions_repository.dart';
import '../../../core/theme/app_colors.dart';
import '../data/dashboard_repository.dart';
import '../domain/dashboard_state.dart';

final dashboardProvider = FutureProvider.autoDispose<DashboardState>((ref) {
  final repo = ref.watch(dashboardRepositoryProvider);
  return repo.load();
});

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.invalidate(dashboardProvider));
  }

  @override
  Widget build(BuildContext context) {
    final dashboardAsync = ref.watch(dashboardProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.invalidate(dashboardProvider),
          ),
        ],
      ),
      body: dashboardAsync.when(
        data: (state) => _buildDashboard(context, state),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.error_outline, size: 48, color: AppColors.error),
                const SizedBox(height: 16),
                Text('Failed to load dashboard', style: AppTypography.bodyLg),
                const SizedBox(height: 8),
                Text('$e', style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => ref.invalidate(dashboardProvider),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDashboard(BuildContext context, DashboardState state) {
    return RefreshIndicator(
      onRefresh: () async => ref.invalidate(dashboardProvider),
      child: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          _ServiceStatusCard(state: state),
          const SizedBox(height: 8),
          _StatsGrid4(state: state),
          const SizedBox(height: 8),
          _LastSmsCard(state: state),
          const SizedBox(height: 8),
          _StatusCard(state: state),
          const SizedBox(height: 8),
          _PermissionsCard(state: state),
        ],
      ),
    );
  }
}

class _StatsGrid4 extends StatelessWidget {
  final DashboardState state;
  const _StatsGrid4({required this.state});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: _StatCard(label: 'Received', value: '${state.todayReceived}', color: AppColors.primary, icon: Icons.arrow_downward)),
              const SizedBox(width: 8),
              Expanded(child: _StatCard(label: 'Forwarded', value: '${state.todayForwarded}', color: AppColors.success, icon: Icons.arrow_upward)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(child: _StatCard(label: 'Pending', value: '${state.pendingQueue}', color: AppColors.warning, icon: Icons.hourglass_empty)),
              const SizedBox(width: 8),
              Expanded(child: _StatCard(label: 'Failed', value: '${state.failed}', color: AppColors.error, icon: Icons.error_outline)),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(icon, color: color, size: 18),
                ),
                const Spacer(),
                Text(
                  'Today',
                  style: AppTypography.labelSm.copyWith(color: AppColors.onSurfaceVariant),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: AppTypography.displayLg.copyWith(
                fontSize: 28,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceStatusCard extends ConsumerWidget {
  final DashboardState state;
  const _ServiceStatusCard({required this.state});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: state.serviceRunning
                    ? AppColors.success.withValues(alpha: 0.12)
                    : AppColors.error.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(
                state.serviceRunning ? Icons.shield : Icons.shield_outlined,
                color: state.serviceRunning ? AppColors.success : AppColors.error,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    state.serviceRunning ? 'Service Running' : 'Service Stopped',
                    style: AppTypography.titleMd.copyWith(
                      color: state.serviceRunning ? AppColors.success : AppColors.error,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    state.serviceRunning
                        ? 'Forwarding SMS messages in background'
                        : 'Tap start to begin forwarding',
                    style: AppTypography.bodyMd.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Switch(
              value: state.serviceRunning,
              onChanged: (_) async {
                final repo = ref.read(dashboardRepositoryProvider);
                await repo.toggleService();
                ref.invalidate(dashboardProvider);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _LastSmsCard extends ConsumerWidget {
  final DashboardState state;
  const _LastSmsCard({required this.state});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.sms, color: AppColors.primary, size: 18),
                ),
                const SizedBox(width: 12),
                Text('Last SMS Received', style: AppTypography.titleMd),
              ],
            ),
            const SizedBox(height: 12),
            if (state.lastSmsSender != null) ...[
              Row(
                children: [
                  Icon(Icons.person_outline, size: 16, color: AppColors.onSurfaceVariant),
                  const SizedBox(width: 6),
                  Text(state.lastSmsSender!, style: AppTypography.bodyLg),
                  const Spacer(),
                  if (state.lastSmsTime != null)
                    Text(
                      state.lastSmsTime!.substring(0, 10),
                      style: AppTypography.labelSm.copyWith(color: AppColors.onSurfaceVariant),
                    ),
                ],
              ),
              const SizedBox(height: 6),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  state.lastSmsBody ?? '',
                  style: AppTypography.bodyMd,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ] else ...[
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Column(
                    children: [
                      Icon(Icons.sms_outlined, size: 40, color: AppColors.outlineVariant),
                      const SizedBox(height: 8),
                      Text(
                        'No messages received yet',
                        style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  final DashboardState state;
  const _StatusCard({required this.state});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.monitor_heart_outlined, color: AppColors.primary, size: 18),
                ),
                const SizedBox(width: 12),
                Text('System Status', style: AppTypography.titleMd),
              ],
            ),
            const SizedBox(height: 16),
            _StatusRow(
              icon: Icons.wifi,
              label: 'Internet',
              status: state.internetAvailable ? 'Connected' : 'Disconnected',
              isGood: state.internetAvailable,
            ),
            const Divider(height: 20),
            _StatusRow(
              icon: Icons.sim_card,
              label: 'SIM',
              status: state.simInfo ?? 'Unknown',
              isGood: true,
            ),
            const Divider(height: 20),
            _StatusRow(
              icon: Icons.battery_charging_full,
              label: 'Battery Opt.',
              status: state.batteryOptimizationGranted ? 'Granted' : 'Not Granted',
              isGood: state.batteryOptimizationGranted,
            ),
            if (!state.batteryOptimizationGranted) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () async {
                    // request via provider
                  },
                  icon: const Icon(Icons.battery_std, size: 18),
                  label: const Text('Disable Battery Optimization'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String status;
  final bool isGood;

  const _StatusRow({
    required this.icon,
    required this.label,
    required this.status,
    required this.isGood,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.onSurfaceVariant),
        const SizedBox(width: 12),
        Expanded(
          child: Text(label, style: AppTypography.bodyLg),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: isGood
                ? AppColors.success.withValues(alpha: 0.12)
                : AppColors.error.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            status,
            style: AppTypography.labelSm.copyWith(
              color: isGood ? AppColors.success : AppColors.error,
            ),
          ),
        ),
      ],
    );
  }
}

class _PermissionsCard extends StatefulWidget {
  final DashboardState state;
  const _PermissionsCard({required this.state});

  @override
  State<_PermissionsCard> createState() => _PermissionsCardState();
}

class _PermissionsCardState extends State<_PermissionsCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => setState(() => _expanded = !_expanded),
              borderRadius: BorderRadius.circular(8),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.security, color: AppColors.primary, size: 18),
                  ),
                  const SizedBox(width: 12),
                  Text('Permissions', style: AppTypography.titleMd),
                  const Spacer(),
                  Icon(
                    _expanded ? Icons.expand_less : Icons.expand_more,
                    color: AppColors.onSurfaceVariant,
                  ),
                ],
              ),
            ),
            if (_expanded) ...[
              const SizedBox(height: 12),
              ...widget.state.permissions.map((perm) => _PermissionRow(
                label: perm.label,
                description: perm.description,
                status: perm.status,
              )),
            ],
          ],
        ),
      ),
    );
  }
}

class _PermissionRow extends StatelessWidget {
  final String label;
  final String description;
  final PermissionStatus status;

  const _PermissionRow({
    required this.label,
    required this.description,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final (Color color, String text) = switch (status) {
      PermissionStatus.granted => (AppColors.success, 'Granted'),
      PermissionStatus.denied => (AppColors.error, 'Denied'),
      PermissionStatus.permanentlyDenied => (AppColors.error, 'Permanently Denied'),
      PermissionStatus.restricted => (AppColors.warning, 'Restricted'),
      PermissionStatus.notRequested => (AppColors.onSurfaceVariant, 'Not Requested'),
    };

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTypography.bodyLg),
                Text(description, style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(text, style: AppTypography.labelSm.copyWith(color: color)),
          ),
        ],
      ),
    );
  }
}

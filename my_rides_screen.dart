import 'package:flutter/material.dart';
import '../data/mock_data.dart';

/// Screen 4: My Rides (Active & History tabs, Total Money Saved,
/// Accept/Decline requests, Live Trip & SOS sheet, and Rate Driver dialog).
class MyRidesScreen extends StatelessWidget {
  const MyRidesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;

    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        return DefaultTabController(
          length: 2,
          child: Scaffold(
            appBar: AppBar(
              title: const Text(
                'My Rides',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              bottom: const TabBar(
                indicatorColor: Color(0xFF0F766E),
                labelColor: Color(0xFF0F766E),
                unselectedLabelColor: Color(0xFF64748B),
                tabs: [
                  Tab(text: 'Active & Upcoming'),
                  Tab(text: 'History'),
                ],
              ),
            ),
            body: TabBarView(
              children: [
                _buildActiveTab(context, state),
                _buildHistoryTab(state),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildActiveTab(BuildContext context, AppState state) {
    final rides = state.activeRides;
    if (rides.isEmpty) {
      return const Center(
        child: Text(
          'No active rides yet. Request or offer a ride from Home!',
          style: TextStyle(color: Color(0xFF64748B)),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: rides.length,
      itemBuilder: (context, index) {
        final ride = rides[index];
        final badge = _statusBadge(ride.status);

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        '${ride.pickupArea} → CUST',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: badge.bg,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        badge.label,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: badge.fg,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  ride.isOfferedByMe
                      ? 'You are driving • ${ride.availableSeats} seats left'
                      : 'Driver: ${ride.driverName} • ${ride.vehicle}',
                  style:
                      const TextStyle(fontSize: 13, color: Color(0xFF475569)),
                ),
                const SizedBox(height: 4),
                Text(
                  'Departure: ${ride.departureTime} • Rs. ${ride.pricePerSeat}/seat',
                  style:
                      const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                ),
                if (ride.requesterName != null) ...[
                  const Divider(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Pending: ${ride.requesterName}',
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 13),
                        ),
                      ),
                      TextButton(
                        onPressed: () =>
                            state.respondToRequest(ride.id, false),
                        child: const Text('Decline',
                            style: TextStyle(color: Colors.red)),
                      ),
                      FilledButton(
                        onPressed: () =>
                            state.respondToRequest(ride.id, true),
                        child: const Text('Accept'),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () =>
                            _showTripSafetySheet(context, state, ride),
                        icon: const Icon(Icons.map_outlined, size: 18),
                        label: const Text('View Trip & SOS'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    if (ride.status == RideStatus.accepted)
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () =>
                              _showRateDialog(context, state, ride),
                          icon: const Icon(Icons.check, size: 18),
                          label: const Text('Complete'),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHistoryTab(AppState state) {
    final history = state.historyRides;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF0F766E), Color(0xFF115E59)],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              const Icon(Icons.savings_outlined, color: Colors.white, size: 36),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total Money Saved',
                    style: TextStyle(color: Color(0xFFCCFBF1), fontSize: 13),
                  ),
                  Text(
                    'Rs. ${state.totalMoneySaved}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${history.length} completed carpool trips',
                    style:
                        const TextStyle(color: Color(0xFF99F6E4), fontSize: 11),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ...history.map(
          (ride) => Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFDCFCE7),
                child: Icon(Icons.check_circle, color: Color(0xFF15803D)),
              ),
              title: Text(
                '${ride.pickupArea} → CUST',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                'Driver: ${ride.driverName} • Rated ★ ${ride.myRating?.toStringAsFixed(1) ?? '-'}',
                style: const TextStyle(fontSize: 12),
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Rs. ${ride.pricePerSeat}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Saved Rs. ${ride.moneySaved}',
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF15803D),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showTripSafetySheet(
      BuildContext context, AppState state, Ride ride) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Active Trip & Safety',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDFA),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFF99F6E4)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.navigation,
                            color: Color(0xFF0F766E), size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '${ride.pickupArea} → CUST Campus',
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Vehicle: ${ride.vehicle} (${ride.plateNumber})\n'
                      'Driver: ${ride.driverName} • Departure: ${ride.departureTime}\n'
                      'Live tracking preview (Demo Mode)',
                      style: const TextStyle(
                          fontSize: 12, color: Color(0xFF334155)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.pop(sheetCtx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          'Trip link shared with ${state.user.trustedContactName} (${state.user.trustedContactPhone}).'),
                    ),
                  );
                },
                icon: const Icon(Icons.share_location),
                label: Text(
                    'Share Live Trip with ${state.user.trustedContactName}'),
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade700,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.pop(sheetCtx);
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Row(
                        children: [
                          Icon(Icons.warning_amber_rounded, color: Colors.red),
                          SizedBox(width: 8),
                          Text('Emergency SOS'),
                        ],
                      ),
                      content: Text(
                        'Alert sent to ${state.user.trustedContactName} '
                        '(${state.user.trustedContactPhone}) and CUST Campus Security '
                        'with ride details (${ride.plateNumber}).\n\n(Demo simulation)',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                },
                icon: const Icon(Icons.sos),
                label: const Text('Emergency SOS'),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showRateDialog(BuildContext context, AppState state, Ride ride) {
    double rating = 5;
    showDialog(
      context: context,
      builder: (dialogCtx) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            return AlertDialog(
              title: const Text('Rate Your Trip'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('How was your ride with ${ride.driverName}?'),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      final star = index + 1;
                      return IconButton(
                        onPressed: () =>
                            setDialogState(() => rating = star.toDouble()),
                        icon: Icon(
                          star <= rating ? Icons.star : Icons.star_border,
                          color: const Color(0xFFF59E0B),
                          size: 30,
                        ),
                      );
                    }),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogCtx),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () {
                    state.completeRide(ride.id, rating);
                    Navigator.pop(dialogCtx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Trip moved to History!'),
                        backgroundColor: Color(0xFF0F766E),
                      ),
                    );
                  },
                  child: const Text('Submit Rating'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  _StatusStyle _statusBadge(RideStatus status) {
    switch (status) {
      case RideStatus.requested:
        return _StatusStyle(
            'Pending', const Color(0xFFFEF3C7), const Color(0xFFB45309));
      case RideStatus.accepted:
        return _StatusStyle(
            'Accepted', const Color(0xFFDCFCE7), const Color(0xFF15803D));
      case RideStatus.offered:
        return _StatusStyle(
            'Offered', const Color(0xFFDBEAFE), const Color(0xFF1D4ED8));
      case RideStatus.completed:
        return _StatusStyle(
            'Completed', const Color(0xFFE2E8F0), const Color(0xFF334155));
      case RideStatus.available:
        return _StatusStyle(
            'Available', const Color(0xFFCCFBF1), const Color(0xFF0F766E));
    }
  }
}

class _StatusStyle {
  final String label;
  final Color bg;
  final Color fg;

  _StatusStyle(this.label, this.bg, this.fg);
}

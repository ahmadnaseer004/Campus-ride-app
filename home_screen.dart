import 'package:flutter/material.dart';
import '../data/mock_data.dart';

/// Screen 3: Home Screen (Rider/Driver toggle, area filter, ride cards,
/// Ride Details bottom sheet, and Offer a Ride bottom sheet).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedArea = 'All Areas';

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;

    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final rides = state.availableRides.where((r) {
          if (_selectedArea == 'All Areas') return true;
          return r.pickupArea == _selectedArea;
        }).toList();

        return Scaffold(
          appBar: AppBar(
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Assalam-o-Alaikum, ${state.user.name.split(' ').first}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Destination: CUST Campus, Islamabad',
                  style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                ),
              ],
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Chip(
                  avatar: const Icon(
                    Icons.verified,
                    size: 16,
                    color: Color(0xFF0F766E),
                  ),
                  label: const Text('CUST'),
                  labelStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF0F766E),
                  ),
                  backgroundColor: const Color(0xFFCCFBF1),
                  side: BorderSide.none,
                  visualDensity: VisualDensity.compact,
                ),
              ),
            ],
          ),
          floatingActionButton: state.isDriverMode
              ? FloatingActionButton.extended(
                  onPressed: () => _showOfferRideSheet(context, state),
                  backgroundColor: const Color(0xFF0F766E),
                  foregroundColor: Colors.white,
                  icon: const Icon(Icons.add),
                  label: const Text('Offer a Ride'),
                )
              : null,
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildModeToggle(state),
              const SizedBox(height: 16),
              if (state.isDriverMode) ...[
                _buildDriverBanner(context, state),
                const SizedBox(height: 16),
              ] else ...[
                _buildAreaFilter(state),
                if (state.user.sameGenderOnly)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF3C7),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.shield_outlined,
                              size: 18, color: Color(0xFFB45309)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Same-gender filter ON (${state.user.gender} rides only)',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF92400E),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 16),
              ],
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    state.isDriverMode
                        ? 'Your Offered Rides'
                        : 'Available Rides (${rides.length})',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  if (!state.isDriverMode)
                    TextButton.icon(
                      onPressed: () {
                        state.setSameGenderOnly(!state.user.sameGenderOnly);
                      },
                      icon: Icon(
                        state.user.sameGenderOnly
                            ? Icons.check_box
                            : Icons.check_box_outline_blank,
                        size: 18,
                      ),
                      label: const Text('Same gender'),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              if (state.isDriverMode)
                ..._buildDriverRides(state)
              else if (rides.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Icon(Icons.search_off,
                            size: 40, color: Color(0xFF94A3B8)),
                        SizedBox(height: 8),
                        Text(
                          'No matching rides found for this filter.',
                          style: TextStyle(color: Color(0xFF64748B)),
                        ),
                      ],
                    ),
                  ),
                )
              else
                ...rides.map((r) => _buildRideCard(context, state, r)),
              const SizedBox(height: 70),
            ],
          ),
        );
      },
    );
  }

  Widget _buildModeToggle(AppState state) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFE2E8F0),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: _modeButton(
              label: 'Find a Ride (Rider)',
              icon: Icons.search,
              active: !state.isDriverMode,
              onTap: () => state.setDriverMode(false),
            ),
          ),
          Expanded(
            child: _modeButton(
              label: 'Offer a Ride (Driver)',
              icon: Icons.drive_eta,
              active: state.isDriverMode,
              onTap: () => state.setDriverMode(true),
            ),
          ),
        ],
      ),
    );
  }

  Widget _modeButton({
    required String label,
    required IconData icon,
    required bool active,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 16,
              color: active ? const Color(0xFF0F766E) : const Color(0xFF64748B),
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: active
                      ? const Color(0xFF0F766E)
                      : const Color(0xFF475569),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAreaFilter(AppState state) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: state.areas.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final area = state.areas[index];
          final selected = area == _selectedArea;
          return ChoiceChip(
            label: Text(area),
            selected: selected,
            selectedColor: const Color(0xFF0F766E),
            labelStyle: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: selected ? Colors.white : const Color(0xFF334155),
            ),
            onSelected: (_) => setState(() => _selectedArea = area),
          );
        },
      ),
    );
  }

  Widget _buildDriverBanner(BuildContext context, AppState state) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0F766E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Share Empty Seats & Split Fuel',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Vehicle: ${state.user.vehicleModel} (${state.user.vehiclePlate})',
            style: const TextStyle(fontSize: 13, color: Color(0xFFCCFBF1)),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF0F766E),
            ),
            onPressed: () => _showOfferRideSheet(context, state),
            icon: const Icon(Icons.add_circle_outline),
            label: const Text('Post a New Ride'),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildDriverRides(AppState state) {
    final myOffers =
        state.rides.where((r) => r.status == RideStatus.offered).toList();
    if (myOffers.isEmpty) {
      return const [
        Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Text('No rides offered yet. Tap "Post a New Ride" above.'),
          ),
        ),
      ];
    }
    return myOffers.map((ride) {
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
                  Text(
                    '${ride.pickupArea} → CUST',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  Text(
                    'Rs. ${ride.pricePerSeat}/seat',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F766E),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                '${ride.departureTime} • ${ride.availableSeats} seats left • ${ride.repeatDays.isEmpty ? 'One-time' : ride.repeatDays.join(', ')}',
                style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
              ),
              if (ride.requesterName != null) ...[
                const Divider(height: 20),
                Row(
                  children: [
                    const Icon(Icons.person_outline,
                        size: 18, color: Color(0xFFB45309)),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'Request: ${ride.requesterName}',
                        style: const TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w600),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        state.respondToRequest(ride.id, false);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Request declined.')),
                        );
                      },
                      child: const Text('Decline',
                          style: TextStyle(color: Colors.red)),
                    ),
                    FilledButton(
                      onPressed: () {
                        state.respondToRequest(ride.id, true);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Request accepted!')),
                        );
                      },
                      child: const Text('Accept'),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      );
    }).toList();
  }

  Widget _buildRideCard(BuildContext context, AppState state, Ride ride) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _showRideDetailsSheet(context, state, ride),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFCCFBF1),
                    child: Text(
                      ride.driverName.substring(0, 1),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0F766E),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ride.driverName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          '${ride.driverDepartment} • ${ride.driverGender} • ★ ${ride.driverRating}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Rs. ${ride.pricePerSeat}',
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F766E),
                        ),
                      ),
                      const Text(
                        'per seat',
                        style: TextStyle(fontSize: 11, color: Color(0xFF64748B)),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.location_on_outlined,
                      size: 16, color: Color(0xFF0F766E)),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      '${ride.pickupArea} → CUST Campus',
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  _infoChip(Icons.schedule, ride.departureTime),
                  _infoChip(Icons.event_seat_outlined,
                      '${ride.availableSeats} seats left'),
                  _infoChip(Icons.directions_car_outlined, ride.vehicle),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: const Color(0xFF475569)),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(fontSize: 11, color: Color(0xFF334155)),
          ),
        ],
      ),
    );
  }

  void _showRideDetailsSheet(
      BuildContext context, AppState state, Ride ride) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFCBD5E1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Ride Details',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Chip(
                    label: Text('Save Rs. ${ride.moneySaved}'),
                    backgroundColor: const Color(0xFFDCFCE7),
                    labelStyle: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF166534),
                      fontWeight: FontWeight.w600,
                    ),
                    side: BorderSide.none,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Clean mock route card (no API key required)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDFA),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFF99F6E4)),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.radio_button_checked,
                            size: 16, color: Color(0xFF0F766E)),
                        const SizedBox(width: 8),
                        Text(
                          'Pickup: ${ride.pickupArea}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 7),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text('│\n│  ~25 mins via Islamabad Expressway',
                            style: TextStyle(
                                fontSize: 11, color: Color(0xFF0F766E))),
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.location_on,
                            size: 16, color: Colors.red),
                        const SizedBox(width: 8),
                        Text(
                          ride.destination,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _detailRow('Driver', '${ride.driverName} (${ride.driverGender})'),
              _detailRow('Department', ride.driverDepartment),
              _detailRow('Rating', '★ ${ride.driverRating} / 5.0'),
              _detailRow('Vehicle', '${ride.vehicle} • ${ride.plateNumber}'),
              _detailRow('Departure', ride.departureTime),
              _detailRow('Cost per seat',
                  'Rs. ${ride.pricePerSeat} (vs ~Rs. ${ride.estimatedTaxiFare} taxi)'),
              if (ride.repeatDays.isNotEmpty)
                _detailRow('Repeats', ride.repeatDays.join(', ')),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () {
                  state.requestSeat(ride.id);
                  Navigator.pop(sheetCtx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          'Seat requested with ${ride.driverName}! Check My Rides.'),
                      backgroundColor: const Color(0xFF0F766E),
                    ),
                  );
                },
                icon: const Icon(Icons.check_circle_outline),
                label: Text('Request Seat • Rs. ${ride.pricePerSeat}'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(fontSize: 13, color: Color(0xFF64748B))),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  void _showOfferRideSheet(BuildContext context, AppState state) {
    String pickup = 'F-10 Markaz';
    final timeCtrl = TextEditingController(text: '08:00 AM');
    final seatsCtrl = TextEditingController(text: '3');
    final priceCtrl = TextEditingController(text: '200');
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    final selectedDays = {'Mon', 'Wed', 'Fri'};

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                16,
                20,
                MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Offer a Ride to CUST',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      initialValue: pickup,
                      decoration:
                          const InputDecoration(labelText: 'Starting Area'),
                      items: state.areas
                          .where((a) => a != 'All Areas')
                          .map((a) => DropdownMenuItem(value: a, child: Text(a)))
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setSheetState(() => pickup = v);
                      },
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: timeCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Departure Time',
                        prefixIcon: Icon(Icons.schedule),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: seatsCtrl,
                            keyboardType: TextInputType.number,
                            decoration:
                                const InputDecoration(labelText: 'Free Seats'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: priceCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                                labelText: 'Price/Seat (Rs.)'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Repeat Days (optional)',
                      style:
                          TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      children: days.map((day) {
                        final isOn = selectedDays.contains(day);
                        return FilterChip(
                          label: Text(day),
                          selected: isOn,
                          onSelected: (val) {
                            setSheetState(() {
                              if (val) {
                                selectedDays.add(day);
                              } else {
                                selectedDays.remove(day);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 18),
                    ElevatedButton(
                      onPressed: () {
                        final seats = int.tryParse(seatsCtrl.text) ?? 2;
                        final price = int.tryParse(priceCtrl.text) ?? 200;
                        state.offerRide(
                          pickupArea: pickup,
                          departureTime: timeCtrl.text.trim().isEmpty
                              ? '08:00 AM'
                              : timeCtrl.text.trim(),
                          seats: seats.clamp(1, 6),
                          pricePerSeat: price.clamp(50, 2000),
                          repeatDays: selectedDays.toList(),
                        );
                        Navigator.pop(sheetCtx);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Your ride has been published!'),
                            backgroundColor: Color(0xFF0F766E),
                          ),
                        );
                      },
                      child: const Text('Publish Ride'),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

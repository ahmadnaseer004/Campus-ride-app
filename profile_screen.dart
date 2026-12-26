import 'package:flutter/material.dart';
import '../data/mock_data.dart';

/// Screen 6: Profile, Vehicle Info, Safety & Settings (merged cleanly).
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;

    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final user = state.user;
        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'Profile & Safety',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // User Header Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 32,
                        backgroundColor: const Color(0xFF0F766E),
                        child: Text(
                          user.name.isNotEmpty ? user.name[0] : 'S',
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user.name,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${user.department} • ${user.regNo}',
                              style: const TextStyle(
                                  fontSize: 12, color: Color(0xFF64748B)),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              user.email,
                              style: const TextStyle(
                                  fontSize: 12, color: Color(0xFF0F766E)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _statTile('Rating', '★ ${user.rating}'),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _statTile('Trips', '${user.completedTrips}'),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _statTile('Saved', 'Rs. ${state.totalMoneySaved}'),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'Safety Preferences',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      secondary: const Icon(Icons.shield_outlined,
                          color: Color(0xFF0F766E)),
                      title: const Text('Same-gender rides only'),
                      subtitle: Text(
                        'Show only ${user.gender} drivers on Home',
                        style: const TextStyle(fontSize: 12),
                      ),
                      value: user.sameGenderOnly,
                      onChanged: state.setSameGenderOnly,
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.contact_phone_outlined,
                          color: Color(0xFF0F766E)),
                      title: const Text('Trusted Contact'),
                      subtitle: Text(
                        '${user.trustedContactName} • ${user.trustedContactPhone}',
                        style: const TextStyle(fontSize: 12),
                      ),
                      trailing: const Icon(Icons.edit_outlined, size: 18),
                      onTap: () => _editContactDialog(context, state),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Vehicle Info (For Drivers)',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.directions_car_outlined,
                      color: Color(0xFF0F766E)),
                  title: Text(user.vehicleModel),
                  subtitle: Text('Plate: ${user.vehiclePlate}'),
                  trailing: const Icon(Icons.edit_outlined, size: 18),
                  onTap: () => _editVehicleDialog(context, state),
                ),
              ),
              const SizedBox(height: 24),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red.shade700,
                  side: BorderSide(color: Colors.red.shade200),
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  state.logout();
                  Navigator.of(context).pushReplacementNamed('/auth');
                },
                icon: const Icon(Icons.logout),
                label: const Text('Logout'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _statTile(String label, String value) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F766E),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
            ),
          ],
        ),
      ),
    );
  }

  void _editContactDialog(BuildContext context, AppState state) {
    final nameCtrl =
        TextEditingController(text: state.user.trustedContactName);
    final phoneCtrl =
        TextEditingController(text: state.user.trustedContactPhone);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Update Trusted Contact'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Contact Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Phone Number'),
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              state.updateTrustedContact(nameCtrl.text, phoneCtrl.text);
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _editVehicleDialog(BuildContext context, AppState state) {
    final modelCtrl = TextEditingController(text: state.user.vehicleModel);
    final plateCtrl = TextEditingController(text: state.user.vehiclePlate);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Update Vehicle Info'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: modelCtrl,
              decoration: const InputDecoration(labelText: 'Car / Bike Model'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: plateCtrl,
              decoration: const InputDecoration(labelText: 'Number Plate'),
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              state.updateVehicle(modelCtrl.text, plateCtrl.text);
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}

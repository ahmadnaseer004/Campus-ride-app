import 'package:flutter/material.dart';

/// Status of a ride in the student's workflow.
enum RideStatus {
  available,
  requested,
  accepted,
  offered,
  completed,
}

class Ride {
  final String id;
  final String driverName;
  final String driverDepartment;
  final String driverGender; // 'Male' or 'Female'
  final double driverRating;
  final String vehicle;
  final String plateNumber;
  final String pickupArea;
  final String destination;
  final String departureTime;
  int availableSeats;
  final int pricePerSeat;
  final int estimatedTaxiFare; // Used to calculate money saved
  final List<String> repeatDays;
  RideStatus status;
  bool isOfferedByMe;
  String? requesterName;
  double? myRating;

  Ride({
    required this.id,
    required this.driverName,
    required this.driverDepartment,
    required this.driverGender,
    required this.driverRating,
    required this.vehicle,
    required this.plateNumber,
    required this.pickupArea,
    this.destination = 'CUST Campus, Islamabad',
    required this.departureTime,
    required this.availableSeats,
    required this.pricePerSeat,
    required this.estimatedTaxiFare,
    this.repeatDays = const [],
    this.status = RideStatus.available,
    this.isOfferedByMe = false,
    this.requesterName,
    this.myRating,
  });

  int get moneySaved => (estimatedTaxiFare - pricePerSeat).clamp(0, 5000);
}

class AppNotification {
  final String id;
  final String title;
  final String message;
  final String timeAgo;
  final IconData icon;
  bool isRead;

  AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.timeAgo,
    required this.icon,
    this.isRead = false,
  });
}

class UserProfile {
  String name;
  String email;
  String department;
  String regNo;
  String gender;
  double rating;
  int completedTrips;
  String vehicleModel;
  String vehiclePlate;
  String trustedContactName;
  String trustedContactPhone;
  bool sameGenderOnly;

  UserProfile({
    required this.name,
    required this.email,
    required this.department,
    required this.regNo,
    required this.gender,
    required this.rating,
    required this.completedTrips,
    required this.vehicleModel,
    required this.vehiclePlate,
    required this.trustedContactName,
    required this.trustedContactPhone,
    this.sameGenderOnly = false,
  });
}

/// Simple in-memory state controller using ChangeNotifier (no external packages).
class AppState extends ChangeNotifier {
  AppState._();
  static final AppState instance = AppState._();

  bool isLoggedIn = false;
  bool isDriverMode = false;

  UserProfile user = UserProfile(
    name: 'Ahmad Naseer',
    email: 'ahmad.naseer@cust.edu.pk',
    department: 'Computer Science',
    regNo: 'BCS233129',
    gender: 'Male',
    rating: 4.8,
    completedTrips: 14,
    vehicleModel: 'Honda Civic 2021',
    vehiclePlate: 'ICT-4821',
    trustedContactName: 'Baba (Father)',
    trustedContactPhone: '0300-5551234',
    sameGenderOnly: false,
  );

  final List<String> areas = const [
    'All Areas',
    'F-10 Markaz',
    'G-11/3',
    'I-8 Markaz',
    'Bahria Town Ph 4',
    'PWD Society',
    'Saddar Rawalpindi',
  ];

  final List<Ride> rides = [
    Ride(
      id: 'r1',
      driverName: 'Abdullah Zafar',
      driverDepartment: 'Computer Science',
      driverGender: 'Male',
      driverRating: 4.9,
      vehicle: 'Toyota Corolla GLi',
      plateNumber: 'LEC-904',
      pickupArea: 'F-10 Markaz',
      departureTime: '07:45 AM',
      availableSeats: 3,
      pricePerSeat: 200,
      estimatedTaxiFare: 750,
      repeatDays: ['Mon', 'Tue', 'Wed', 'Thu'],
      status: RideStatus.available,
    ),
    Ride(
      id: 'r2',
      driverName: 'Ayesha Siddiqui',
      driverDepartment: 'Software Engineering',
      driverGender: 'Female',
      driverRating: 4.8,
      vehicle: 'Suzuki Swift',
      plateNumber: 'ISB-2214',
      pickupArea: 'G-11/3',
      departureTime: '08:00 AM',
      availableSeats: 2,
      pricePerSeat: 220,
      estimatedTaxiFare: 800,
      repeatDays: ['Mon', 'Wed', 'Fri'],
      status: RideStatus.available,
    ),
    Ride(
      id: 'r3',
      driverName: 'Hamza Tariq',
      driverDepartment: 'Electrical Engg.',
      driverGender: 'Male',
      driverRating: 4.6,
      vehicle: 'Honda CD 70 (Bike)',
      plateNumber: 'RIH-4410',
      pickupArea: 'PWD Society',
      departureTime: '08:15 AM',
      availableSeats: 1,
      pricePerSeat: 120,
      estimatedTaxiFare: 400,
      repeatDays: ['Mon', 'Tue', 'Thu'],
      status: RideStatus.available,
    ),
    Ride(
      id: 'r4',
      driverName: 'Hira Mahmood',
      driverDepartment: 'BBA',
      driverGender: 'Female',
      driverRating: 5.0,
      vehicle: 'Toyota Yaris',
      plateNumber: 'ICT-7732',
      pickupArea: 'Bahria Town Ph 4',
      departureTime: '07:30 AM',
      availableSeats: 2,
      pricePerSeat: 180,
      estimatedTaxiFare: 650,
      repeatDays: ['Tue', 'Thu'],
      status: RideStatus.available,
    ),
    Ride(
      id: 'r5',
      driverName: 'Usman Ali',
      driverDepartment: 'Computer Science',
      driverGender: 'Male',
      driverRating: 4.7,
      vehicle: 'Honda City',
      plateNumber: 'RWP-615',
      pickupArea: 'Saddar Rawalpindi',
      departureTime: '07:40 AM',
      availableSeats: 2,
      pricePerSeat: 250,
      estimatedTaxiFare: 900,
      repeatDays: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri'],
      status: RideStatus.accepted,
    ),
    Ride(
      id: 'r6',
      driverName: 'Ahmad Naseer',
      driverDepartment: 'Computer Science',
      driverGender: 'Male',
      driverRating: 4.8,
      vehicle: 'Honda Civic 2021',
      plateNumber: 'ICT-4821',
      pickupArea: 'I-8 Markaz',
      departureTime: '08:10 AM',
      availableSeats: 2,
      pricePerSeat: 200,
      estimatedTaxiFare: 700,
      repeatDays: ['Mon', 'Wed', 'Fri'],
      status: RideStatus.offered,
      isOfferedByMe: true,
      requesterName: 'Bilal Khan (SE)',
    ),
    Ride(
      id: 'r7',
      driverName: 'Saad Raza',
      driverDepartment: 'Mechanical Engg.',
      driverGender: 'Male',
      driverRating: 4.9,
      vehicle: 'Suzuki Alto',
      plateNumber: 'ICT-339',
      pickupArea: 'F-10 Markaz',
      departureTime: '08:00 AM',
      availableSeats: 0,
      pricePerSeat: 200,
      estimatedTaxiFare: 780,
      status: RideStatus.completed,
      myRating: 5.0,
    ),
    Ride(
      id: 'r8',
      driverName: 'Zainab Fatima',
      driverDepartment: 'Pharmacy',
      driverGender: 'Female',
      driverRating: 4.8,
      vehicle: 'Honda BR-V',
      plateNumber: 'ISB-912',
      pickupArea: 'Bahria Town Ph 4',
      departureTime: '07:50 AM',
      availableSeats: 0,
      pricePerSeat: 180,
      estimatedTaxiFare: 680,
      status: RideStatus.completed,
      myRating: 4.5,
    ),
  ];

  final List<AppNotification> notifications = [
    AppNotification(
      id: 'n1',
      title: 'Ride Confirmed!',
      message: 'Usman Ali accepted your seat from Saddar Rawalpindi at 07:40 AM.',
      timeAgo: '10m ago',
      icon: Icons.check_circle_outline,
      isRead: false,
    ),
    AppNotification(
      id: 'n2',
      title: 'New Seat Request',
      message: 'Bilal Khan (SE) requested a seat on your I-8 Markaz ride.',
      timeAgo: '25m ago',
      icon: Icons.person_add_alt_1_outlined,
      isRead: false,
    ),
    AppNotification(
      id: 'n3',
      title: 'Departure Reminder',
      message: 'Your ride to CUST Campus departs tomorrow at 07:40 AM.',
      timeAgo: '2h ago',
      icon: Icons.alarm_outlined,
      isRead: true,
    ),
    AppNotification(
      id: 'n4',
      title: 'Trip Saved Rs. 580',
      message: 'Thanks for carpooling with Saad Raza! You saved Rs. 580 vs taxi.',
      timeAgo: 'Yesterday',
      icon: Icons.savings_outlined,
      isRead: true,
    ),
  ];

  int get unreadCount => notifications.where((n) => !n.isRead).length;

  List<Ride> get availableRides => rides.where((r) {
        if (r.status != RideStatus.available) return false;
        if (user.sameGenderOnly && r.driverGender != user.gender) return false;
        return true;
      }).toList();

  List<Ride> get activeRides => rides
      .where((r) =>
          r.status == RideStatus.requested ||
          r.status == RideStatus.accepted ||
          r.status == RideStatus.offered)
      .toList();

  List<Ride> get historyRides =>
      rides.where((r) => r.status == RideStatus.completed).toList();

  int get totalMoneySaved =>
      historyRides.fold(0, (sum, ride) => sum + ride.moneySaved);

  void login(String email) {
    user.email = email.trim().isEmpty ? user.email : email.trim();
    isLoggedIn = true;
    notifyListeners();
  }

  void register({
    required String name,
    required String email,
    required String department,
    required String gender,
  }) {
    user.name = name.trim();
    user.email = email.trim();
    user.department = department.trim();
    user.gender = gender;
    isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    isLoggedIn = false;
    notifyListeners();
  }

  void setDriverMode(bool value) {
    isDriverMode = value;
    notifyListeners();
  }

  void setSameGenderOnly(bool value) {
    user.sameGenderOnly = value;
    notifyListeners();
  }

  void updateVehicle(String model, String plate) {
    user.vehicleModel = model.trim();
    user.vehiclePlate = plate.trim();
    notifyListeners();
  }

  void updateTrustedContact(String name, String phone) {
    user.trustedContactName = name.trim();
    user.trustedContactPhone = phone.trim();
    notifyListeners();
  }

  void requestSeat(String rideId) {
    final ride = rides.firstWhere((r) => r.id == rideId);
    if (ride.availableSeats <= 0) return;
    ride.availableSeats -= 1;
    ride.status = RideStatus.requested;
    notifications.insert(
      0,
      AppNotification(
        id: 'n_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Request Sent',
        message:
            'Requested 1 seat with ${ride.driverName} (${ride.pickupArea}, ${ride.departureTime}).',
        timeAgo: 'Just now',
        icon: Icons.send_outlined,
      ),
    );
    notifyListeners();
  }

  void offerRide({
    required String pickupArea,
    required String departureTime,
    required int seats,
    required int pricePerSeat,
    required List<String> repeatDays,
  }) {
    rides.insert(
      0,
      Ride(
        id: 'r_${DateTime.now().millisecondsSinceEpoch}',
        driverName: user.name,
        driverDepartment: user.department,
        driverGender: user.gender,
        driverRating: user.rating,
        vehicle: user.vehicleModel.isEmpty ? 'Student Car' : user.vehicleModel,
        plateNumber: user.vehiclePlate.isEmpty ? 'ICT-000' : user.vehiclePlate,
        pickupArea: pickupArea,
        departureTime: departureTime,
        availableSeats: seats,
        pricePerSeat: pricePerSeat,
        estimatedTaxiFare: pricePerSeat + 450,
        repeatDays: repeatDays,
        status: RideStatus.offered,
        isOfferedByMe: true,
      ),
    );
    notifications.insert(
      0,
      AppNotification(
        id: 'n_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Ride Published',
        message:
            'Your ride from $pickupArea at $departureTime ($seats seats, Rs. $pricePerSeat) is live.',
        timeAgo: 'Just now',
        icon: Icons.directions_car_outlined,
      ),
    );
    notifyListeners();
  }

  void respondToRequest(String rideId, bool accept) {
    final ride = rides.firstWhere((r) => r.id == rideId);
    final student = ride.requesterName ?? 'Student';
    ride.requesterName = null;
    if (accept && ride.availableSeats > 0) {
      ride.availableSeats -= 1;
    }
    notifications.insert(
      0,
      AppNotification(
        id: 'n_${DateTime.now().millisecondsSinceEpoch}',
        title: accept ? 'Request Accepted' : 'Request Declined',
        message: accept
            ? '$student joined your ride from ${ride.pickupArea}.'
            : 'You declined $student\'s request for ${ride.pickupArea}.',
        timeAgo: 'Just now',
        icon: accept ? Icons.thumb_up_outlined : Icons.close,
      ),
    );
    notifyListeners();
  }

  void completeRide(String rideId, double rating) {
    final ride = rides.firstWhere((r) => r.id == rideId);
    ride.status = RideStatus.completed;
    ride.myRating = rating;
    user.completedTrips += 1;
    notifications.insert(
      0,
      AppNotification(
        id: 'n_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Trip Completed',
        message:
            'You rated ${ride.driverName} ${rating.toStringAsFixed(1)} stars and saved Rs. ${ride.moneySaved}.',
        timeAgo: 'Just now',
        icon: Icons.star_outline,
      ),
    );
    notifyListeners();
  }

  void markAllRead() {
    for (final n in notifications) {
      n.isRead = true;
    }
    notifyListeners();
  }
}

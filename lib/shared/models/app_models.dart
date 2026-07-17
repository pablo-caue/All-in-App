import 'enums.dart';

class Church {
  const Church({
    required this.id,
    required this.name,
    required this.slug,
    required this.logoUrl,
    required this.primaryColor,
    required this.secondaryColor,
    required this.pixKey,
    required this.address,
    required this.phone,
    required this.socialLinks,
    required this.enabledModules,
  });

  final String id;
  final String name;
  final String slug;
  final String logoUrl;
  final int primaryColor;
  final int secondaryColor;
  final String pixKey;
  final String address;
  final String phone;
  final Map<String, String> socialLinks;
  final List<AppModule> enabledModules;
}

class AppUser {
  const AppUser({
    required this.id,
    required this.churchId,
    required this.name,
    required this.email,
    required this.phone,
    required this.avatarUrl,
    required this.role,
    required this.ministries,
    required this.isFirstAccess,
    required this.notificationCount,
  });

  final String id;
  final String churchId;
  final String name;
  final String email;
  final String phone;
  final String avatarUrl;
  final UserRole role;
  final List<String> ministries;
  final bool isFirstAccess;
  final int notificationCount;

  AppUser copyWith({UserRole? role, int? notificationCount}) {
    return AppUser(
      id: id,
      churchId: churchId,
      name: name,
      email: email,
      phone: phone,
      avatarUrl: avatarUrl,
      role: role ?? this.role,
      ministries: ministries,
      isFirstAccess: isFirstAccess,
      notificationCount: notificationCount ?? this.notificationCount,
    );
  }
}

class Notice {
  const Notice({
    required this.id,
    required this.churchId,
    required this.title,
    required this.description,
    required this.fullText,
    required this.date,
    required this.category,
    required this.audience,
    this.isRead = false,
    this.canJoin = false,
  });

  final String id;
  final String churchId;
  final String title;
  final String description;
  final String fullText;
  final DateTime date;
  final NoticeCategory category;
  final String audience;
  final bool isRead;
  final bool canJoin;
}

class ChurchEvent {
  const ChurchEvent({
    required this.id,
    required this.churchId,
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    required this.place,
    required this.address,
    required this.category,
    required this.capacity,
    this.confirmed = false,
  });

  final String id;
  final String churchId;
  final String title;
  final String description;
  final DateTime date;
  final String time;
  final String place;
  final String address;
  final EventCategory category;
  final int capacity;
  final bool confirmed;

  ChurchEvent copyWith({bool? confirmed}) {
    return ChurchEvent(
      id: id,
      churchId: churchId,
      title: title,
      description: description,
      date: date,
      time: time,
      place: place,
      address: address,
      category: category,
      capacity: capacity,
      confirmed: confirmed ?? this.confirmed,
    );
  }
}

class CanteenProduct {
  const CanteenProduct({
    required this.id,
    required this.churchId,
    required this.name,
    required this.description,
    required this.price,
    this.featured = false,
  });

  final String id;
  final String churchId;
  final String name;
  final String description;
  final double price;
  final bool featured;
}

class CartItem {
  const CartItem({required this.product, required this.quantity});

  final CanteenProduct product;
  final int quantity;

  double get subtotal => product.price * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(product: product, quantity: quantity ?? this.quantity);
  }
}

class CanteenOrder {
  const CanteenOrder({
    required this.id,
    required this.password,
    required this.items,
    required this.total,
    required this.status,
  });

  final String id;
  final String password;
  final List<CartItem> items;
  final double total;
  final OrderStatus status;

  CanteenOrder copyWith({OrderStatus? status}) {
    return CanteenOrder(
      id: id,
      password: password,
      items: items,
      total: total,
      status: status ?? this.status,
    );
  }
}

class Offering {
  const Offering({
    required this.id,
    required this.churchId,
    required this.date,
    required this.category,
    required this.amount,
    required this.status,
  });

  final String id;
  final String churchId;
  final DateTime date;
  final OfferingCategoryType category;
  final double amount;
  final OfferingStatus status;
}

class PrayerRequest {
  const PrayerRequest({
    required this.id,
    required this.churchId,
    required this.title,
    required this.description,
    required this.date,
    required this.status,
    required this.visibility,
    this.anonymous = false,
    this.pastoralMessage,
  });

  final String id;
  final String churchId;
  final String title;
  final String description;
  final DateTime date;
  final PrayerStatus status;
  final PrayerVisibility visibility;
  final bool anonymous;
  final String? pastoralMessage;
}

class Team {
  const Team({
    required this.id,
    required this.churchId,
    required this.name,
    required this.leader,
    required this.members,
    required this.nextCommitment,
  });

  final String id;
  final String churchId;
  final String name;
  final String leader;
  final int members;
  final String nextCommitment;
}

class ScheduleMember {
  const ScheduleMember({
    required this.role,
    required this.name,
    required this.time,
    required this.status,
  });

  final String role;
  final String name;
  final String time;
  final ScheduleStatus status;

  ScheduleMember copyWith({ScheduleStatus? status}) {
    return ScheduleMember(
      role: role,
      name: name,
      time: time,
      status: status ?? this.status,
    );
  }
}

class Song {
  const Song({
    required this.id,
    required this.title,
    required this.artist,
    required this.key,
    required this.bpm,
    required this.order,
    required this.notes,
  });

  final String id;
  final String title;
  final String artist;
  final String key;
  final int bpm;
  final int order;
  final String notes;
}

class NotificationItem {
  const NotificationItem({
    required this.id,
    required this.title,
    required this.description,
    required this.time,
    required this.route,
    this.read = false,
  });

  final String id;
  final String title;
  final String description;
  final String time;
  final String route;
  final bool read;
}

class Visitor {
  const Visitor({
    required this.name,
    required this.whatsApp,
    required this.email,
    required this.firstTime,
    required this.interests,
  });

  final String name;
  final String whatsApp;
  final String email;
  final bool firstTime;
  final List<String> interests;
}

class DashboardMetric {
  const DashboardMetric({
    required this.label,
    required this.value,
    required this.change,
  });

  final String label;
  final String value;
  final String change;
}

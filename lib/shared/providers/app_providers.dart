import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../mock/mock_data.dart';
import '../models/app_models.dart';
import '../models/enums.dart';

final appThemeModeProvider = StateProvider<ThemeMode>((ref) {
  return ThemeMode.light;
});

final currentUserProvider =
    StateNotifierProvider<UserController, AppUser>((ref) {
  return UserController();
});

class UserController extends StateNotifier<AppUser> {
  UserController() : super(MockData.initialUser);

  void setUser(AppUser user) {
    state = user;
  }

  void changeRole(UserRole role) {
    final ministries = switch (role) {
      UserRole.musician => ['Louvor', 'Teclado'],
      UserRole.volunteer => ['Recepção', 'Mídia'],
      UserRole.pastor => ['Pastoral'],
      _ => ['Membros'],
    };
    state = AppUser(
      id: state.id,
      churchId: state.churchId,
      name: state.name,
      email: state.email,
      phone: state.phone,
      avatarUrl: state.avatarUrl,
      role: role,
      ministries: ministries,
      isFirstAccess: state.isFirstAccess,
      notificationCount: state.notificationCount,
    );
  }

  void clearNotifications() {
    state = state.copyWith(notificationCount: 0);
  }
}

final noticesProvider =
    StateNotifierProvider<NoticesController, List<Notice>>((ref) {
  return NoticesController();
});

class NoticesController extends StateNotifier<List<Notice>> {
  NoticesController() : super(MockData.notices);

  List<Notice> filter(NoticeCategory category) {
    if (category == NoticeCategory.all) return state;
    if (category == NoticeCategory.important) return state.take(2).toList();
    return state.where((notice) => notice.category == category).toList();
  }
}

final eventsProvider =
    StateNotifierProvider<EventsController, List<ChurchEvent>>((ref) {
  return EventsController();
});

class EventsController extends StateNotifier<List<ChurchEvent>> {
  EventsController() : super(MockData.events);

  void confirm(String id) {
    state = [
      for (final event in state)
        event.id == id ? event.copyWith(confirmed: true) : event,
    ];
  }
}

final cartProvider =
    StateNotifierProvider<CartController, List<CartItem>>((ref) {
  return CartController();
});

class CartController extends StateNotifier<List<CartItem>> {
  CartController() : super(const []);

  double get total => cartTotal(state);

  void add(CanteenProduct product) {
    final index = state.indexWhere((item) => item.product.id == product.id);
    if (index == -1) {
      state = [...state, CartItem(product: product, quantity: 1)];
      return;
    }
    state = [
      for (final item in state)
        item.product.id == product.id
            ? item.copyWith(quantity: item.quantity + 1)
            : item,
    ];
  }

  void remove(CanteenProduct product) {
    state = [
      for (final item in state)
        if (item.product.id == product.id && item.quantity > 1)
          item.copyWith(quantity: item.quantity - 1)
        else if (item.product.id != product.id)
          item,
    ];
  }

  void clear() {
    state = const [];
  }
}

double cartTotal(List<CartItem> items) {
  return items.fold(0, (sum, item) => sum + item.subtotal);
}

final orderProvider =
    StateNotifierProvider<OrderController, CanteenOrder?>((ref) {
  return OrderController();
});

class OrderController extends StateNotifier<CanteenOrder?> {
  OrderController() : super(null);

  void create(List<CartItem> items) {
    state = CanteenOrder(
      id: const Uuid().v4(),
      password: 'A-023',
      items: items,
      total: cartTotal(items),
      status: OrderStatus.received,
    );
  }

  void nextStatus() {
    final order = state;
    if (order == null) return;
    final next = switch (order.status) {
      OrderStatus.received => OrderStatus.preparing,
      OrderStatus.preparing => OrderStatus.ready,
      OrderStatus.ready => OrderStatus.ready,
    };
    state = order.copyWith(status: next);
  }
}

final prayersProvider =
    StateNotifierProvider<PrayersController, List<PrayerRequest>>((ref) {
  return PrayersController();
});

class PrayersController extends StateNotifier<List<PrayerRequest>> {
  PrayersController() : super(MockData.prayers);

  void add(String title, String description, PrayerVisibility visibility,
      bool anonymous) {
    state = [
      PrayerRequest(
        id: const Uuid().v4(),
        churchId: MockData.church.id,
        title: title.isEmpty ? 'Pedido de oração' : title,
        description: description,
        date: DateTime.now(),
        status: PrayerStatus.received,
        visibility: visibility,
        anonymous: anonymous,
      ),
      ...state,
    ];
  }
}

final scheduleProvider =
    StateNotifierProvider<ScheduleController, List<ScheduleMember>>((ref) {
  return ScheduleController();
});

class ScheduleController extends StateNotifier<List<ScheduleMember>> {
  ScheduleController() : super(MockData.schedule);

  void updateMember(String name, ScheduleStatus status) {
    state = [
      for (final member in state)
        member.name == name ? member.copyWith(status: status) : member,
    ];
  }
}

final selectedOfferingCategoryProvider =
    StateProvider<OfferingCategoryType?>((ref) => null);
final selectedOfferingAmountProvider = StateProvider<double>((ref) => 0);

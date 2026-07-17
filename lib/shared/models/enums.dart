enum UserRole { member, visitor, musician, volunteer, leader, treasury, pastor, admin }

enum AppModule {
  notices,
  events,
  canteen,
  offerings,
  prayers,
  schedules,
  repertoire,
  visitors,
  leadershipDashboard,
}

enum NoticeCategory { all, general, ministries, leaders, important, event }

enum EventCategory { worship, couples, conference, baptism, prayer, youth }

enum OfferingStatus { confirmed, pending, rejected }

enum OfferingCategoryType { tithe, offering, missions, building, others }

enum PrayerStatus { received, praying, answered, closed }

enum PrayerVisibility { pastoralTeam, community }

enum ScheduleStatus { confirmed, pending, unavailable, substitutionRequested }

enum OrderStatus { received, preparing, ready }

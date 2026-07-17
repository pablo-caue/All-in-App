import '../models/app_models.dart';
import '../models/enums.dart';

class MockData {
  const MockData._();

  static const Church church = Church(
    id: 'all-in',
    name: 'Ministério All In',
    slug: 'all-in',
    logoUrl: 'assets/images/logo_all_in.png',
    primaryColor: 0xFFD4A64A,
    secondaryColor: 0xFF08090A,
    pixKey: 'pix@allinministerio.com.br',
    address: 'Nave Central, Avenida Principal, 1000',
    phone: '(11) 99999-0000',
    socialLinks: {'instagram': '@allinministerio'},
    enabledModules: AppModule.values,
  );

  static const AppUser demoUser = AppUser(
    id: 'user-joao',
    churchId: 'all-in',
    name: 'João Silva',
    email: 'demo@allin.com.br',
    phone: '(11) 98888-7777',
    avatarUrl: '',
    role: UserRole.member,
    ministries: ['Membros'],
    isFirstAccess: false,
    notificationCount: 6,
  );

  static final List<Notice> notices = [
    Notice(
      id: 'notice-1',
      churchId: church.id,
      title: 'Reunião de Liderança',
      description: 'Terça-feira, às 20h, na sala de líderes.',
      fullText: 'Reunião para alinhamento das próximas ações ministeriais.',
      date: DateTime(2025, 5, 20),
      category: NoticeCategory.leaders,
      audience: 'Líderes e voluntários',
      canJoin: true,
    ),
    Notice(
      id: 'notice-2',
      churchId: church.id,
      title: 'Batismo nas Águas',
      description: 'Inscrições abertas até o dia 25.',
      fullText: 'Procure a equipe pastoral para receber orientação.',
      date: DateTime(2025, 5, 25),
      category: NoticeCategory.general,
      audience: 'Toda igreja',
      canJoin: true,
    ),
    Notice(
      id: 'notice-3',
      churchId: church.id,
      title: 'Ensaio Geral',
      description: 'Sábado, às 15h, no auditório.',
      fullText: 'Todos os músicos e equipe técnica devem participar.',
      date: DateTime(2025, 5, 18),
      category: NoticeCategory.ministries,
      audience: 'Ministério de Louvor',
    ),
    Notice(
      id: 'notice-4',
      churchId: church.id,
      title: 'Treinamento de Novos Voluntários',
      description: 'Sexta-feira, às 19h.',
      fullText: 'Integração para recepção, kids, mídia e cantina.',
      date: DateTime(2025, 5, 19),
      category: NoticeCategory.ministries,
      audience: 'Voluntários',
    ),
    Notice(
      id: 'notice-5',
      churchId: church.id,
      title: 'Conferência ALL IN',
      description: 'As inscrições já estão abertas.',
      fullText: 'Uma noite de adoração, visão e comunhão para toda igreja.',
      date: DateTime(2025, 5, 24),
      category: NoticeCategory.event,
      audience: 'Toda igreja',
      canJoin: true,
    ),
  ];

  static final List<ChurchEvent> events = [
    ChurchEvent(
      id: 'event-1',
      churchId: church.id,
      title: 'Encontro de Casais',
      description: 'Uma noite para fortalecer relacionamentos.',
      date: DateTime(2025, 5, 17),
      time: '19h30',
      place: 'Auditório',
      address: church.address,
      category: EventCategory.couples,
      capacity: 180,
    ),
    ChurchEvent(
      id: 'event-2',
      churchId: church.id,
      title: 'Conferência ALL IN',
      description: 'Adoração, palavra e visão para a igreja.',
      date: DateTime(2025, 5, 24),
      time: '18h00',
      place: 'Nave Central',
      address: church.address,
      category: EventCategory.conference,
      capacity: 900,
    ),
    ChurchEvent(
      id: 'event-3',
      churchId: church.id,
      title: 'Batismo',
      description: 'Celebração pública de novos começos.',
      date: DateTime(2025, 5, 31),
      time: '18h00',
      place: 'Nave Central',
      address: church.address,
      category: EventCategory.baptism,
      capacity: 500,
    ),
    ChurchEvent(
      id: 'event-4',
      churchId: church.id,
      title: 'Vigília de Oração',
      description: 'Uma madrugada buscando a Deus em unidade.',
      date: DateTime(2025, 6, 6),
      time: '22h00',
      place: 'Auditório',
      address: church.address,
      category: EventCategory.prayer,
      capacity: 300,
    ),
    ChurchEvent(
      id: 'event-5',
      churchId: church.id,
      title: 'Retiro de Jovens',
      description: 'Três dias de comunhão, palavra e descanso.',
      date: DateTime(2025, 6, 13),
      time: '13 a 15 de junho',
      place: 'Sítio Betel',
      address: 'Estrada Betel, km 12',
      category: EventCategory.youth,
      capacity: 120,
    ),
  ];

  static const List<CanteenProduct> products = [
    CanteenProduct(
      id: 'prod-1',
      churchId: 'all-in',
      name: 'Strogonoff de Frango',
      description: 'Arroz branco, batata palha e salada verde.',
      price: 22,
      featured: true,
    ),
    CanteenProduct(id: 'prod-2', churchId: 'all-in', name: 'Lasanha à Bolonhesa', description: 'Porção individual gratinada.', price: 20),
    CanteenProduct(id: 'prod-3', churchId: 'all-in', name: 'Escondidinho de Carne Seca', description: 'Purê cremoso e carne seca.', price: 20),
    CanteenProduct(id: 'prod-4', churchId: 'all-in', name: 'Hot Dog Especial', description: 'Molho da casa e batata palha.', price: 12),
    CanteenProduct(id: 'prod-5', churchId: 'all-in', name: 'Bolo de Chocolate', description: 'Fatia generosa.', price: 8),
    CanteenProduct(id: 'prod-6', churchId: 'all-in', name: 'Suco Natural 300 ml', description: 'Sabor do dia.', price: 6),
    CanteenProduct(id: 'prod-7', churchId: 'all-in', name: 'Refrigerante', description: 'Lata 350 ml.', price: 5),
    CanteenProduct(id: 'prod-8', churchId: 'all-in', name: 'Água', description: 'Garrafa 500 ml.', price: 3),
  ];

  static final List<Offering> offerings = [
    Offering(id: 'off-1', churchId: church.id, date: DateTime(2025, 5, 20), category: OfferingCategoryType.tithe, amount: 450, status: OfferingStatus.confirmed),
    Offering(id: 'off-2', churchId: church.id, date: DateTime(2025, 5, 13), category: OfferingCategoryType.offering, amount: 120, status: OfferingStatus.confirmed),
    Offering(id: 'off-3', churchId: church.id, date: DateTime(2025, 5, 5), category: OfferingCategoryType.missions, amount: 80, status: OfferingStatus.confirmed),
    Offering(id: 'off-4', churchId: church.id, date: DateTime(2025, 4, 28), category: OfferingCategoryType.building, amount: 250, status: OfferingStatus.pending),
    Offering(id: 'off-5', churchId: church.id, date: DateTime(2025, 4, 21), category: OfferingCategoryType.offering, amount: 100, status: OfferingStatus.confirmed),
  ];

  static final List<PrayerRequest> prayers = [
    PrayerRequest(id: 'pray-1', churchId: church.id, title: 'Pela recuperação de minha mãe', description: 'Pedimos força e cura.', date: DateTime(2025, 5, 20), status: PrayerStatus.praying, visibility: PrayerVisibility.pastoralTeam),
    PrayerRequest(id: 'pray-2', churchId: church.id, title: 'Por uma oportunidade de emprego', description: 'Direção para uma nova fase.', date: DateTime(2025, 5, 18), status: PrayerStatus.received, visibility: PrayerVisibility.community),
    PrayerRequest(id: 'pray-3', churchId: church.id, title: 'Pela restauração da minha família', description: 'Sabedoria e reconciliação.', date: DateTime(2025, 5, 14), status: PrayerStatus.praying, visibility: PrayerVisibility.pastoralTeam),
    PrayerRequest(id: 'pray-4', churchId: church.id, title: 'Agradecimento por uma porta aberta', description: 'Deus respondeu uma oração antiga.', date: DateTime(2025, 5, 10), status: PrayerStatus.answered, visibility: PrayerVisibility.community, pastoralMessage: 'Celebramos com você.'),
  ];

  static const List<Team> teams = [
    Team(id: 'team-1', churchId: 'all-in', name: 'Recepção', leader: 'Marina Lopes', members: 24, nextCommitment: 'Domingo, 18h30'),
    Team(id: 'team-2', churchId: 'all-in', name: 'Mídia', leader: 'Camila Rocha', members: 12, nextCommitment: 'Domingo, 17h00'),
    Team(id: 'team-3', churchId: 'all-in', name: 'Som', leader: 'João Vieira', members: 8, nextCommitment: 'Domingo, 17h00'),
    Team(id: 'team-4', churchId: 'all-in', name: 'Cantina', leader: 'Patrícia Alves', members: 18, nextCommitment: 'Domingo, 18h00'),
    Team(id: 'team-5', churchId: 'all-in', name: 'Kids', leader: 'Aline Castro', members: 22, nextCommitment: 'Domingo, 19h00'),
    Team(id: 'team-6', churchId: 'all-in', name: 'Intercessão', leader: 'Rute Mendes', members: 16, nextCommitment: 'Sexta, 20h00'),
    Team(id: 'team-7', churchId: 'all-in', name: 'Limpeza', leader: 'Carlos Lima', members: 10, nextCommitment: 'Sábado, 09h00'),
    Team(id: 'team-8', churchId: 'all-in', name: 'Estacionamento', leader: 'Bruno Dias', members: 14, nextCommitment: 'Domingo, 18h15'),
  ];

  static const List<ScheduleMember> schedule = [
    ScheduleMember(role: 'Vocal', name: 'Ana Paula', time: '17h00', status: ScheduleStatus.confirmed),
    ScheduleMember(role: 'Teclado', name: 'Lucas Martins', time: '17h00', status: ScheduleStatus.pending),
    ScheduleMember(role: 'Guitarra', name: 'Rafael Santos', time: '17h00', status: ScheduleStatus.pending),
    ScheduleMember(role: 'Baixo', name: 'Thiago Lima', time: '17h00', status: ScheduleStatus.confirmed),
    ScheduleMember(role: 'Bateria', name: 'Gabriel Costa', time: '17h00', status: ScheduleStatus.confirmed),
    ScheduleMember(role: 'Som', name: 'João Vieira', time: '16h30', status: ScheduleStatus.confirmed),
    ScheduleMember(role: 'Projeção', name: 'Camila Rocha', time: '16h30', status: ScheduleStatus.pending),
  ];

  static const List<Song> songs = [
    Song(id: 'song-1', title: 'Grande é o Senhor', artist: 'Chris Tomlin', key: 'D', bpm: 72, order: 1, notes: 'Abrir com dinâmica contida e crescer no refrão.'),
    Song(id: 'song-2', title: 'Bondade de Deus', artist: 'Isaias Saad', key: 'A', bpm: 70, order: 2, notes: 'Manter clima congregacional.'),
    Song(id: 'song-3', title: 'Teu Amor Não Falha', artist: 'Nívea Soares', key: 'G', bpm: 68, order: 3, notes: 'Transição direta após oração.'),
    Song(id: 'song-4', title: 'Quem Dizes Que Eu Sou', artist: 'Hillsong Worship', key: 'E', bpm: 74, order: 4, notes: 'Preparar loop guia.'),
    Song(id: 'song-5', title: 'Santo Espírito', artist: 'Renascer Praise', key: 'Bb', bpm: 64, order: 5, notes: 'Momento final, sem pressa.'),
  ];

  static const List<NotificationItem> notifications = [
    NotificationItem(id: 'n1', title: 'Novo aviso', description: 'Conferência ALL IN publicada.', time: 'Agora', route: '/notices'),
    NotificationItem(id: 'n2', title: 'Evento confirmado', description: 'Sua participação foi registrada.', time: '12 min', route: '/events'),
    NotificationItem(id: 'n3', title: 'Escala publicada', description: 'Você está na escala de domingo.', time: '1 h', route: '/schedules'),
    NotificationItem(id: 'n4', title: 'Pedido pronto', description: 'Sua senha A-023 pode retirar.', time: 'Ontem', route: '/canteen'),
  ];

  static const List<DashboardMetric> metrics = [
    DashboardMetric(label: 'Membros ativos', value: '1.245', change: '+3,6%'),
    DashboardMetric(label: 'Frequência média', value: '68%', change: '+5,2%'),
    DashboardMetric(label: 'Eventos no mês', value: '18', change: '+2'),
    DashboardMetric(label: 'Ofertas no mês', value: r'R$ 48.650', change: '+12,7%'),
    DashboardMetric(label: 'Pedidos ativos', value: '126', change: '-4,1%'),
    DashboardMetric(label: 'Novos visitantes', value: '32', change: '+9'),
  ];

  static const List<int> weeklyAttendance = [54, 68, 81, 72, 84];
}

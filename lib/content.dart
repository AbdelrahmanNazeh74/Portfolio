// All the text on the site lives here, so you can edit it without touching the UI code.

class Profile {
  static const name = 'Abdelrahman Nazeh';
  static const title = 'Senior Flutter Developer';
  static const location = 'Giza, Egypt · Remote';
  static const email = 'abdelrahmannazehdev@gmail.com';
  static const linkedin = 'https://linkedin.com/in/abdelrahman-nazeh-dev';
  static const github = 'https://github.com/AbdelrahmanNazeh74';
  // Put your CV PDF in web/ as cv.pdf and it will be served next to the site.
  static const cvUrl = 'cv.pdf';

  static const headline =
      'I build production Flutter apps for iOS and Android: real-time calls and chat, '
      'enterprise mail and planning, and the release pipelines that ship them.';

  static const about =
      'Senior Flutter Developer with 4 years of experience shipping cross-platform apps with '
      'Flutter and Dart. I work feature-first with Clean Architecture and BLoC/Cubit, keep the UI '
      'pixel-close to the design system, and support Arabic RTL end to end. Recently I led the '
      'mobile side of an enterprise collaboration suite: LiveKit (WebRTC) calls that recover on weak '
      'networks, WebSocket chat, a full mail client, App Store and Play compliance, and CI/CD for '
      'seven apps.';
}

class Stat {
  final String value;
  final String label;
  const Stat(this.value, this.label);
}

const stats = <Stat>[
  Stat('4+', 'years with Flutter'),
  Stat('6', 'apps live on the stores'),
  Stat('5,000+', 'automated tests in one app'),
  Stat('7', 'apps with CI/CD pipelines'),
];

class Shot {
  final String asset;
  final String caption;
  const Shot(this.asset, this.caption);
}

class Project {
  final String name;
  final String kind;
  final String summary;
  final List<String> highlights;
  final List<String> stack;
  final List<Shot> shots;
  final String? link;
  final String? linkLabel;
  const Project({
    required this.name,
    required this.kind,
    required this.summary,
    required this.highlights,
    required this.stack,
    this.shots = const [],
    this.link,
    this.linkLabel,
  });
}

const featured = Project(
  name: 'We-Co Collab',
  kind: 'Enterprise collaboration suite · iOS & Android',
  summary:
      'One app for a company\'s mail, chat, calls, planner and tasks, with Sophi, an AI assistant. '
      'I own the mobile app: architecture, features, testing, store releases and CI.',
  highlights: [
    'Multi-party audio/video calls on LiveKit (WebRTC) that degrade instead of dropping: '
        'automatic rejoin with fresh credentials, weak-connection badges, delayed reconnect pill.',
    'Real-time chat over WebSockets: threads, reactions, presence, typing, file forwarding, '
        '"seen by" receipts and per-line Arabic/English text direction.',
    'A full mail client: threads with folding and attachments, compose with paste cleaning and a '
        'protected signature, live-saving settings hub with 11 pages.',
    'App Store compliance work: account deletion with step-up auth, third-party AI consent, '
        'background-audio justification, privacy links.',
    'Pixel-close design-system implementation with complete RTL Arabic support.',
    '5,000+ unit and widget tests gating every commit; GitHub Actions and Xcode Cloud releases.',
  ],
  stack: [
    'Flutter', 'Dart', 'BLoC', 'Clean Architecture', 'LiveKit', 'WebRTC', 'WebSockets',
    'Dio', 'GoRouter', 'Firebase Messaging', 'GitHub Actions', 'Xcode Cloud',
  ],
  shots: [
    Shot('assets/screens/call_incall.png', 'In-call stage'),
    Shot('assets/screens/chat_conversation.png', 'Chat with mixed Arabic/English'),
    Shot('assets/screens/chat_menu.png', 'Message actions'),
    Shot('assets/screens/mail_compose.png', 'Mail compose'),
    Shot('assets/screens/mail_settings.png', 'Mail settings hub'),
    Shot('assets/screens/mail_settings_ar.png', 'Full RTL Arabic'),
    Shot('assets/screens/assistant_settings.png', 'AI assistant settings'),
    Shot('assets/screens/call_prejoin.png', 'Meeting pre-join'),
    Shot('assets/screens/call_home.png', 'Call tab'),
  ],
  link: 'https://play.google.com/store/apps/details?id=com.wecosuite.collaboration',
  linkLabel: 'Google Play',
);

String play(String id) => 'https://play.google.com/store/apps/details?id=$id';

final storeApps = <Project>[
  Project(
    name: 'CIB Private Concierge',
    kind: 'Banking concierge · live',
    summary: 'Concierge and lifestyle services for a bank\'s private clients.',
    highlights: const ['Feature work, releases and Android CI pipeline.'],
    stack: const ['Flutter', 'REST', 'Firebase'],
    link: play('co.applab.cib_private'),
    linkLabel: 'Google Play',
  ),
  Project(
    name: 'Ultra Lifestyle',
    kind: 'Lifestyle & loyalty · live',
    summary: 'Lifestyle benefits and concierge app.',
    highlights: const ['Feature work, releases and Android CI pipeline.'],
    stack: const ['Flutter', 'REST', 'Firebase'],
    link: play('com.wcfy.aaib'),
    linkLabel: 'Google Play',
  ),
  Project(
    name: 'SODIC Noire',
    kind: 'Real-estate community · live',
    summary: 'Services and privileges for a real-estate developer\'s residents.',
    highlights: const ['Feature work, releases and Android CI pipeline.'],
    stack: const ['Flutter', 'REST'],
    link: play('co.applab.sodic'),
    linkLabel: 'Google Play',
  ),
  Project(
    name: 'Somabay Lifestyle',
    kind: 'Resort lifestyle · live',
    summary: 'Bookings and services for a resort destination.',
    highlights: const ['Feature work, releases and Android CI pipeline.'],
    stack: const ['Flutter', 'REST'],
    link: play('co.applab.somabay'),
    linkLabel: 'Google Play',
  ),
  Project(
    name: 'AlHanan AlManan',
    kind: 'Islamic app · live',
    summary: 'An Arabic-first app with full RTL layout.',
    highlights: const ['Built and published to Google Play and the App Store.'],
    stack: const ['Flutter', 'RTL'],
    link: play('com.wcfy.hmmsq'),
    linkLabel: 'Google Play',
  ),
];

final otherProjects = <Project>[
  const Project(
    name: 'DocNMore',
    kind: 'Healthcare platform',
    summary: 'Clinic discovery, doctor comparison, appointment booking and payments.',
    highlights: [
      'Stripe payments and Supabase auth with real-time subscriptions.',
      'Interactive maps with flutter_map and analytics with fl_chart.',
    ],
    stack: ['Flutter', 'GetX', 'Supabase', 'Stripe', 'flutter_map'],
  ),
  const Project(
    name: 'D-Squares',
    kind: 'Loyalty & rewards',
    summary: 'Partner brands, points and digital vouchers.',
    highlights: [
      'Firebase Auth with Google Sign-In and SMS OTP.',
      'Targeted push notifications with FCM.',
    ],
    stack: ['Flutter', 'BLoC', 'Firebase', 'REST'],
  ),
  const Project(
    name: 'Darabny',
    kind: 'Sports coaching',
    summary: 'Connects coaches, athletes, parents and specialists with role-based dashboards.',
    highlights: [
      'Coach onboarding and verification flows.',
      'Real-time Firestore sync for sessions and bookings.',
    ],
    stack: ['Flutter', 'BLoC', 'Firebase'],
  ),
  const Project(
    name: 'WE-CO Corporate Suite',
    kind: 'Enterprise productivity',
    summary: 'Documents, spreadsheets, presentations and cloud storage.',
    highlights: [
      'AWS S3 uploads and downloads with presigned URLs.',
      'Arabic localization with icon mirroring and Arabic-Indic digits.',
    ],
    stack: ['Flutter', 'BLoC', 'AWS S3', 'GoRouter'],
  ),
];

class Job {
  final String role;
  final String company;
  final String period;
  final List<String> points;
  const Job(this.role, this.company, this.period, this.points);
}

const jobs = <Job>[
  Job('Senior Flutter Developer', 'WeCodeForYou · Remote', 'Dec 2023 – Present', [
    'Lead the mobile app of an enterprise collaboration suite (calls, chat, mail, planner, tasks, AI assistant).',
    'Deliver and maintain 6 Flutter apps on Google Play and the App Store for banking, real-estate and lifestyle clients.',
    'Set up GitHub Actions and Xcode Cloud pipelines for 7 apps; handle store submissions and review compliance.',
    'Keep releases safe with 5,000+ automated tests and a gate on every change.',
  ]),
  Job('Flutter Developer', 'Orange Digital Center · Egypt', 'Feb 2022 – Feb 2023', [
    'Built Flutter modules with Clean Architecture and reusable, responsive widgets.',
    'Integrated REST APIs and state management in Agile sprints with code reviews.',
  ]),
];

const skillGroups = <String, List<String>>{
  'Mobile': ['Flutter', 'Dart', 'Kotlin (platform channels)', 'iOS & Android release'],
  'Architecture': ['Clean Architecture', 'Feature-first modules', 'BLoC / Cubit', 'SOLID'],
  'Real-time': ['LiveKit / WebRTC', 'WebSockets', 'Push notifications (FCM)'],
  'Backend & data': ['REST (Dio)', 'Firebase', 'Supabase', 'AWS S3', 'Stripe'],
  'Quality': ['Unit & widget tests', 'Integration tests', 'Mocking', 'Code review'],
  'Delivery': ['GitHub Actions', 'Xcode Cloud', 'Fastlane', 'Play Console', 'App Store Connect'],
  'UX': ['Design-system fidelity', 'RTL Arabic', 'Accessibility', 'Localization'],
};

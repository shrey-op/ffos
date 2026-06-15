import 'package:flutter/material.dart';

void main() {
  runApp(const FFTactixApp());
}

const _gold = Color(0xFFFFB000);
const _red = Color(0xFFFF4D4D);
const _cyan = Color(0xFF23D7FF);
const _purple = Color(0xFF9B5CFF);
const _green = Color(0xFF31E981);
const _orange = Color(0xFFFF8A2A);
const _background = Color(0xFF080A0F);
const _surface = Color(0xFF12141A);
const _gradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFF151926), _background, Color(0xFF1A1013)],
);

const _roles = [
  PlayerRole(
    name: 'Primary Rusher',
    description: 'Creates pressure and takes first contact.',
  ),
  PlayerRole(
    name: 'Secondary Rusher (Assaulter)',
    description: 'Supports entries and trades fights.',
  ),
  PlayerRole(
    name: 'Sniper',
    description: 'Provides information, picks, and control.',
  ),
  PlayerRole(
    name: 'Bomber',
    description: 'Supports the team with utility and structure.',
  ),
];

const _maps = [
  'Bermuda',
  'Purgatory',
  'Kalahari',
  'Alpine',
  'Nexterra',
  'Solara',
];

class PlayerRole {
  const PlayerRole({required this.name, required this.description});

  final String name;
  final String description;
}

class ReadyPlan {
  const ReadyPlan({
    required this.matchName,
    required this.map,
    required this.dropSpot,
    required this.earlyPlan,
    required this.rotationPlan,
    required this.dangerNotes,
    required this.extraNotes,
  });

  final String matchName;
  final String map;
  final String dropSpot;
  final String earlyPlan;
  final String rotationPlan;
  final String dangerNotes;
  final String extraNotes;
}

class FFTactixApp extends StatelessWidget {
  const FFTactixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FF TACTIX',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _gold,
          brightness: Brightness.dark,
          primary: _gold,
          secondary: _red,
          surface: _surface,
        ),
        scaffoldBackgroundColor: _background,
        fontFamily: 'Roboto',
      ),
      home: const OnboardingScreen(),
    );
  }
}

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return BrandedScreen(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: colorScheme.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: colorScheme.primary.withValues(alpha: 0.28),
                ),
              ),
              child: Text(
                'BUILT FOR FF ESPORTS PLAYERS',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ),
          const SizedBox(height: 28),
          Text(
            'FF TACTIX',
            style: theme.textTheme.displayLarge?.copyWith(
              color: Colors.white,
              fontSize: 64,
              fontWeight: FontWeight.w900,
              height: 0.95,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'The tactical companion for FF esports players.',
            style: theme.textTheme.titleLarge?.copyWith(
              color: Colors.white.withValues(alpha: 0.86),
              fontWeight: FontWeight.w600,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 36),
          Text(
            'Plan.\nReview.\nGrow.',
            style: theme.textTheme.headlineLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              height: 1.12,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Built for every FF esports player — from underdogs to champions.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: Colors.white.withValues(alpha: 0.72),
              height: 1.55,
            ),
          ),
          const SizedBox(height: 40),
          FilledButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const PrimaryRoleScreen(),
                ),
              );
            },
            style: primaryButtonStyle(theme),
            child: const Text('Get Started'),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () {},
            style: secondaryButtonStyle(theme),
            child: const Text('Learn More'),
          ),
        ],
      ),
    );
  }
}

class PrimaryRoleScreen extends StatefulWidget {
  const PrimaryRoleScreen({super.key});

  @override
  State<PrimaryRoleScreen> createState() => _PrimaryRoleScreenState();
}

class _PrimaryRoleScreenState extends State<PrimaryRoleScreen> {
  PlayerRole? _selectedRole;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BrandedScreen(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SetupHeader(
            title: "What's your primary role?",
            subtitle: 'Choose the role you play most often.',
          ),
          const SizedBox(height: 24),
          for (final role in _roles) ...[
            RoleCard(
              role: role,
              selected: _selectedRole == role,
              onTap: () => setState(() => _selectedRole = role),
            ),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _selectedRole == null
                ? null
                : () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            SecondaryRolesScreen(primaryRole: _selectedRole!),
                      ),
                    );
                  },
            style: primaryButtonStyle(theme),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }
}

class SecondaryRolesScreen extends StatefulWidget {
  const SecondaryRolesScreen({super.key, required this.primaryRole});

  final PlayerRole primaryRole;

  @override
  State<SecondaryRolesScreen> createState() => _SecondaryRolesScreenState();
}

class _SecondaryRolesScreenState extends State<SecondaryRolesScreen> {
  final Set<PlayerRole> _selectedRoles = {};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final availableRoles = _roles.where((role) => role != widget.primaryRole);

    return BrandedScreen(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SetupHeader(
            title: 'What other roles can you play?',
            subtitle: "Select every role you're comfortable playing.",
          ),
          const SizedBox(height: 24),
          for (final role in availableRoles) ...[
            RoleCard(
              role: role,
              selected: _selectedRoles.contains(role),
              onTap: () {
                setState(() {
                  if (_selectedRoles.contains(role)) {
                    _selectedRoles.remove(role);
                  } else {
                    _selectedRoles.add(role);
                  }
                });
              },
            ),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 8),
          Text(
            'Roles change. Adaptability is a strength.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.64),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 28),
          FilledButton(
            onPressed: () => _openIglScreen(context),
            style: primaryButtonStyle(theme),
            child: const Text('Continue'),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () => _openIglScreen(context, skipSecondaryRoles: true),
            style: secondaryButtonStyle(theme),
            child: const Text('Skip'),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            style: previousButtonStyle(theme),
            child: const Text('Previous'),
          ),
        ],
      ),
    );
  }

  void _openIglScreen(BuildContext context, {bool skipSecondaryRoles = false}) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => IglResponsibilityScreen(
          primaryRole: widget.primaryRole,
          secondaryRoles: skipSecondaryRoles
              ? const []
              : _selectedRoles.toList(),
        ),
      ),
    );
  }
}

class IglResponsibilityScreen extends StatelessWidget {
  const IglResponsibilityScreen({
    super.key,
    required this.primaryRole,
    required this.secondaryRoles,
  });

  final PlayerRole primaryRole;
  final List<PlayerRole> secondaryRoles;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BrandedScreen(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SetupHeader(
            title: 'Are you the IGL of your team?',
            subtitle:
                'The IGL is the player who makes the final calls during matches and scrims.\n\n'
                'They decide rotations, plans, and team decisions.',
          ),
          const SizedBox(height: 22),
          DecisionCard(
            title: 'YES',
            description: 'I am the IGL of my team.',
            accentColor: _gold,
            onTap: () => _openSummary(context, isIgl: true),
          ),
          const SizedBox(height: 12),
          DecisionCard(
            title: 'NO',
            description: 'I am not the IGL of my team.',
            accentColor: _red,
            onTap: () => _openSummary(context, isIgl: false),
          ),
          const SizedBox(height: 20),
          Text(
            'You can change this later if your role changes.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.58),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 28),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            style: previousButtonStyle(theme),
            child: const Text('Previous'),
          ),
        ],
      ),
    );
  }

  void _openSummary(BuildContext context, {required bool isIgl}) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProfileSummaryScreen(
          primaryRole: primaryRole,
          secondaryRoles: secondaryRoles,
          isIgl: isIgl,
        ),
      ),
    );
  }
}

class ProfileSummaryScreen extends StatelessWidget {
  const ProfileSummaryScreen({
    super.key,
    required this.primaryRole,
    required this.secondaryRoles,
    required this.isIgl,
  });

  final PlayerRole primaryRole;
  final List<PlayerRole> secondaryRoles;
  final bool isIgl;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final secondaryRoleText = secondaryRoles.isEmpty
        ? 'None selected'
        : secondaryRoles.map((role) => role.name).join(', ');

    return BrandedScreen(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SetupHeader(
            title: 'Your FF TACTIX Profile',
            subtitle: 'A tactical identity built around how you play.',
          ),
          const SizedBox(height: 28),
          SummaryCard(
            children: [
              SummaryRow(label: 'Primary Role', value: primaryRole.name),
              const Divider(height: 28),
              SummaryRow(label: 'Secondary Roles', value: secondaryRoleText),
              const Divider(height: 28),
              SummaryRow(
                label: 'Leadership',
                value: isIgl ? 'Team IGL' : 'Not Team IGL',
              ),
            ],
          ),
          const SizedBox(height: 28),
          Text(
            isIgl
                ? "You're shaping your team's journey."
                : 'Every role contributes to victory.',
            style: theme.textTheme.titleMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.78),
              fontWeight: FontWeight.w700,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 40),
          FilledButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      DashboardScreen(primaryRole: primaryRole, isIgl: isIgl),
                ),
              );
            },
            style: primaryButtonStyle(theme),
            child: const Text('Continue'),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            style: previousButtonStyle(theme),
            child: const Text('Previous'),
          ),
        ],
      ),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.primaryRole,
    required this.isIgl,
  });

  final PlayerRole primaryRole;
  final bool isIgl;

  @override
  Widget build(BuildContext context) {
    return DashboardShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DashboardHeader(isIgl: isIgl),
          const SizedBox(height: 24),
          DashboardHeroCard(isIgl: isIgl, onTap: () => _openReadyPlan(context)),
          const SizedBox(height: 28),
          const SectionTitle('Quick Actions'),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.34,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              QuickActionCard(
                title: 'Ready Plan',
                status: 'ACTIVE',
                icon: Icons.alt_route,
                accentColor: _cyan,
                available: true,
                onTap: () => _openReadyPlan(context),
              ),
              QuickActionCard(
                title: 'Reviews',
                status: 'COMING SOON',
                icon: Icons.alt_route,
                accentColor: _purple,
              ),
              QuickActionCard(
                title: 'Practice',
                status: 'COMING SOON',
                icon: Icons.alt_route,
                accentColor: _green,
              ),
              QuickActionCard(
                title: 'Teams',
                status: 'COMING SOON',
                icon: Icons.alt_route,
                accentColor: _orange,
              ),
            ],
          ),
          const SizedBox(height: 28),
          const ComingSoonSection(),
          const SizedBox(height: 28),
          const DashboardFooter(),
        ],
      ),
    );
  }

  void _openReadyPlan(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => isIgl
            ? ReadyPlanScreen(primaryRole: primaryRole, isIgl: isIgl)
            : ReadyPlansLockedScreen(primaryRole: primaryRole, isIgl: isIgl),
      ),
    );
  }
}

class ReadyPlanScreen extends StatefulWidget {
  const ReadyPlanScreen({
    super.key,
    required this.primaryRole,
    required this.isIgl,
  });

  final PlayerRole primaryRole;
  final bool isIgl;

  @override
  State<ReadyPlanScreen> createState() => _ReadyPlanScreenState();
}

class _ReadyPlanScreenState extends State<ReadyPlanScreen> {
  final _formKey = GlobalKey<FormState>();
  final _matchNameController = TextEditingController();
  final _dropSpotController = TextEditingController();
  final _earlyPlanController = TextEditingController();
  final _rotationPlanController = TextEditingController();
  final _dangerNotesController = TextEditingController();
  final _extraNotesController = TextEditingController();
  String _selectedMap = _maps.first;

  @override
  void dispose() {
    _matchNameController.dispose();
    _dropSpotController.dispose();
    _earlyPlanController.dispose();
    _rotationPlanController.dispose();
    _dangerNotesController.dispose();
    _extraNotesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BrandedScreen(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SetupHeader(
              title: 'Create Ready Plan',
              subtitle: 'Prepare your team before the match.',
            ),
            const SizedBox(height: 24),
            PlanTextField(
              controller: _matchNameController,
              label: 'Match Name',
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: _selectedMap,
              decoration: planInputDecoration('Map'),
              dropdownColor: _surface,
              borderRadius: BorderRadius.circular(8),
              items: _maps
                  .map(
                    (map) =>
                        DropdownMenuItem<String>(value: map, child: Text(map)),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedMap = value);
                }
              },
            ),
            const SizedBox(height: 14),
            PlanTextField(controller: _dropSpotController, label: 'Drop Spot'),
            const SizedBox(height: 14),
            PlanTextField(
              controller: _earlyPlanController,
              label: 'Early Plan',
              maxLines: 3,
            ),
            const SizedBox(height: 14),
            PlanTextField(
              controller: _rotationPlanController,
              label: 'Rotation Plan',
              maxLines: 3,
            ),
            const SizedBox(height: 14),
            PlanTextField(
              controller: _dangerNotesController,
              label: 'Danger Notes',
              maxLines: 3,
            ),
            const SizedBox(height: 14),
            PlanTextField(
              controller: _extraNotesController,
              label: 'Extra Notes (optional)',
              maxLines: 3,
              required: false,
            ),
            const SizedBox(height: 28),
            FilledButton(
              onPressed: _savePlan,
              style: primaryButtonStyle(theme),
              child: const Text('Save Ready Plan'),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              style: previousButtonStyle(theme),
              child: const Text('Previous'),
            ),
          ],
        ),
      ),
    );
  }

  void _savePlan() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final plan = ReadyPlan(
      matchName: _matchNameController.text.trim(),
      map: _selectedMap,
      dropSpot: _dropSpotController.text.trim(),
      earlyPlan: _earlyPlanController.text.trim(),
      rotationPlan: _rotationPlanController.text.trim(),
      dangerNotes: _dangerNotesController.text.trim(),
      extraNotes: _extraNotesController.text.trim(),
    );

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => ReadyPlanSummaryScreen(
          primaryRole: widget.primaryRole,
          isIgl: widget.isIgl,
          plan: plan,
        ),
      ),
    );
  }
}

class ReadyPlanSummaryScreen extends StatelessWidget {
  const ReadyPlanSummaryScreen({
    super.key,
    required this.primaryRole,
    required this.isIgl,
    required this.plan,
  });

  final PlayerRole primaryRole;
  final bool isIgl;
  final ReadyPlan plan;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BrandedScreen(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SetupHeader(
            title: 'Ready Plan Summary',
            subtitle: 'Your match plan is ready for review.',
          ),
          const SizedBox(height: 28),
          SummaryCard(
            children: [
              SummaryRow(label: 'Match Name', value: plan.matchName),
              const Divider(height: 28),
              SummaryRow(label: 'Map', value: plan.map),
              const Divider(height: 28),
              SummaryRow(label: 'Drop Spot', value: plan.dropSpot),
              const Divider(height: 28),
              SummaryRow(label: 'Early Plan', value: plan.earlyPlan),
              const Divider(height: 28),
              SummaryRow(label: 'Rotation Plan', value: plan.rotationPlan),
              const Divider(height: 28),
              SummaryRow(label: 'Danger Notes', value: plan.dangerNotes),
              const Divider(height: 28),
              SummaryRow(
                label: 'Extra Notes',
                value: plan.extraNotes.isEmpty ? 'None' : plan.extraNotes,
              ),
            ],
          ),
          const SizedBox(height: 28),
          FilledButton(
            onPressed: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      ReadyPlanScreen(primaryRole: primaryRole, isIgl: isIgl),
                ),
              );
            },
            style: primaryButtonStyle(theme),
            child: const Text('Create Another Plan'),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: secondaryButtonStyle(theme),
            child: const Text('Back to Dashboard'),
          ),
          const SizedBox(height: 20),
          Text(
            'Local only. Nothing is saved yet.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: Colors.white.withValues(alpha: 0.44),
            ),
          ),
        ],
      ),
    );
  }
}

class ReadyPlansLockedScreen extends StatelessWidget {
  const ReadyPlansLockedScreen({
    super.key,
    required this.primaryRole,
    required this.isIgl,
  });

  final PlayerRole primaryRole;
  final bool isIgl;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BrandedScreen(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.only(bottom: 24),
            child: Center(
              child: Icon(
                Icons.alt_route,
                size: 56,
                color: _cyan.withValues(alpha: 0.72),
              ),
            ),
          ),
          // Title
          Text(
            'READY PLANS',
            textAlign: TextAlign.center,
            style: theme.textTheme.displaySmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              height: 1.05,
            ),
          ),
          const SizedBox(height: 14),
          // Description
          Text(
            "Your Team IGL's published plans will appear here.\n\n"
            "Ready Plans help teams prepare before scrims and tournaments.",
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: Colors.white.withValues(alpha: 0.72),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 32),
          // Benefits section
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'How Ready Plans Help',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 16),
              _BenefitItem(
                icon: Icons.check_circle_outline,
                text: 'Know today\'s strategy',
                theme: theme,
              ),
              const SizedBox(height: 12),
              _BenefitItem(
                icon: Icons.check_circle_outline,
                text: 'Understand team rotations',
                theme: theme,
              ),
              const SizedBox(height: 12),
              _BenefitItem(
                icon: Icons.check_circle_outline,
                text: 'Prepare before matches',
                theme: theme,
              ),
            ],
          ),
          const SizedBox(height: 34),
          OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: secondaryButtonStyle(theme),
            child: const Text('Back to Dashboard'),
          ),
        ],
      ),
    );
  }
}

class _BenefitItem extends StatelessWidget {
  const _BenefitItem({
    required this.icon,
    required this.text,
    required this.theme,
  });

  final IconData icon;
  final String text;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 20,
          color: _cyan.withValues(alpha: 0.64),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.78),
              height: 1.4,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class BrandedScreen extends StatelessWidget {
  const BrandedScreen({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(gradient: _gradient),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class DashboardShell extends StatelessWidget {
  const DashboardShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Gradient background
          const DecoratedBox(
            decoration: BoxDecoration(gradient: _gradient),
            child: SizedBox.expand(),
          ),
          // Tactical grid overlay
          Positioned.fill(
            child: CustomPaint(
              painter: _TacticalGridPainter(),
            ),
          ),
          // Content
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: child,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TacticalGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = _cyan.withValues(alpha: 0.02)
      ..strokeWidth = 0.5;

    const spacing = 60.0;

    // Vertical lines
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    // Horizontal lines
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_TacticalGridPainter oldDelegate) => false;
}

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key, required this.isIgl});

  final bool isIgl;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Branding with tactical accent
        Row(
          children: [
            Container(
              width: 3,
              height: 32,
              decoration: BoxDecoration(
                color: _cyan,
                borderRadius: BorderRadius.circular(1.5),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'FF TACTIX',
              style: theme.textTheme.headlineMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.8,
                height: 1,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        // Greeting with role context
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'FF TACTIX HQ',
              style: theme.textTheme.labelLarge?.copyWith(
                color: _cyan,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.4,
                fontSize: 11,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              isIgl ? 'Good Evening, Team IGL.' : 'Good Evening, Player.',
              style: theme.textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                height: 1.1,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class DashboardHeroCard extends StatelessWidget {
  const DashboardHeroCard({
    super.key,
    required this.isIgl,
    required this.onTap,
  });

  final bool isIgl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return isIgl
        ? _MissionBriefSection(onTap: onTap)
        : _TeamStatusSection(onTap: onTap);
  }
}

class _MissionBriefSection extends StatelessWidget {
  const _MissionBriefSection({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _cyan.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _cyan.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status indicator
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: _cyan,
                  borderRadius: BorderRadius.circular(4),
                  boxShadow: [
                    BoxShadow(
                      color: _cyan.withValues(alpha: 0.5),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'STATUS: ACTIVE',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: _cyan,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Title
          Text(
            "TODAY'S SCRIMS",
            style: theme.textTheme.labelLarge?.copyWith(
              color: _cyan,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.3,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Prepare your squad before today's matches.",
            style: theme.textTheme.bodyLarge?.copyWith(
              color: Colors.white.withValues(alpha: 0.78),
              height: 1.45,
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: onTap,
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
              backgroundColor: _cyan,
              foregroundColor: _background,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              textStyle: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: _background,
              ),
            ),
            child: const Text('OPEN READY PLAN'),
          ),
        ],
      ),
    );
  }
}

class _TeamStatusSection extends StatelessWidget {
  const _TeamStatusSection({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.065),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status indicator
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.44),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'STATUS: AWAITING PLANS',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: Colors.white.withValues(alpha: 0.64),
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Title
          Text(
            'TEAM STATUS',
            style: theme.textTheme.labelLarge?.copyWith(
              color: Colors.white.withValues(alpha: 0.88),
              fontWeight: FontWeight.w900,
              letterSpacing: 1.3,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Waiting for your Team IGL to publish today's plans.",
            style: theme.textTheme.bodyLarge?.copyWith(
              color: Colors.white.withValues(alpha: 0.72),
              height: 1.45,
            ),
          ),
          const SizedBox(height: 24),
          OutlinedButton(
            onPressed: onTap,
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
              foregroundColor: Colors.white,
              side: BorderSide(color: Colors.white.withValues(alpha: 0.32)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              textStyle: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            child: const Text('CHECK READY PLANS'),
          ),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Container(
          width: 3,
          height: 20,
          decoration: BoxDecoration(
            color: _cyan,
            borderRadius: BorderRadius.circular(1.5),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title.toUpperCase(),
          style: theme.textTheme.labelLarge?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.2,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}

class QuickActionCard extends StatelessWidget {
  const QuickActionCard({
    super.key,
    required this.title,
    required this.status,
    this.icon,
    this.accentColor = Colors.white,
    this.available = false,
    this.onTap,
  });

  final String title;
  final String status;
  final IconData? icon;
  final Color accentColor;
  final bool available;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Use provided accentColor or default to cyan for active, neutral for inactive
    final displayAccentColor = available ? accentColor : Colors.white.withValues(alpha: 0.34);
    final isActive = available;

    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: available ? onTap : null,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isActive
              ? displayAccentColor.withValues(alpha: 0.09)
              : Colors.white.withValues(alpha: 0.055),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isActive
                ? displayAccentColor.withValues(alpha: 0.36)
                : Colors.white.withValues(alpha: 0.12),
            width: isActive ? 1.2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Icon row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Tactical accent dot
                if (isActive)
                  Container(
                    width: 3,
                    height: 3,
                    decoration: BoxDecoration(
                      color: displayAccentColor,
                      borderRadius: BorderRadius.circular(1.5),
                    ),
                  )
                else
                  SizedBox.fromSize(size: const Size(3, 3)),
                // Icon
                if (icon != null)
                  Icon(
                    icon,
                    color: displayAccentColor.withValues(
                      alpha: isActive ? 0.72 : 0.34,
                    ),
                    size: 18,
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                height: 1.15,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: displayAccentColor.withValues(
                  alpha: isActive ? 0.16 : 0.1,
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                status,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: displayAccentColor.withValues(
                    alpha: isActive ? 1 : 0.58,
                  ),
                  fontWeight: FontWeight.w800,
                  fontSize: 10,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ComingSoonSection extends StatelessWidget {
  const ComingSoonSection({super.key});

  static const _items = [
    'Tactical Boards',
    'Match Reviews',
    'Practice Library',
    'Team Workspaces',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle('UPCOMING FEATURES'),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.045),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final item in _items)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.07),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    item,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.72),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class DashboardFooter extends StatelessWidget {
  const DashboardFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Text(
      'Built for every FF esports player — from underdogs to champions.',
      textAlign: TextAlign.center,
      style: theme.textTheme.bodyMedium?.copyWith(
        color: Colors.white.withValues(alpha: 0.52),
        fontWeight: FontWeight.w600,
        height: 1.35,
      ),
    );
  }
}

class SetupHeader extends StatelessWidget {
  const SetupHeader({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: theme.textTheme.displaySmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            height: 1.05,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          subtitle,
          style: theme.textTheme.titleMedium?.copyWith(
            color: Colors.white.withValues(alpha: 0.68),
            height: 1.4,
          ),
        ),
      ],
    );
  }
}

class RoleCard extends StatelessWidget {
  const RoleCard({
    super.key,
    required this.role,
    required this.selected,
    required this.onTap,
  });

  final PlayerRole role;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: selected
              ? colorScheme.primary.withValues(alpha: 0.14)
              : Colors.white.withValues(alpha: 0.055),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selected
                ? colorScheme.primary
                : Colors.white.withValues(alpha: 0.12),
            width: selected ? 1.4 : 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: selected
                  ? colorScheme.primary
                  : Colors.white.withValues(alpha: 0.44),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    role.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    role.description,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.64),
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DecisionCard extends StatelessWidget {
  const DecisionCard({
    super.key,
    required this.title,
    required this.description,
    required this.accentColor,
    required this.onTap,
  });

  final String title;
  final String description;
  final Color accentColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: accentColor.withValues(alpha: 0.11),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: accentColor.withValues(alpha: 0.4)),
        ),
        child: Row(
          children: [
            Container(
              width: 4,
              height: 46,
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: accentColor,
                      fontWeight: FontWeight.w900,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Icon(Icons.arrow_forward_rounded, color: accentColor),
          ],
        ),
      ),
    );
  }
}

class FeatureCard extends StatelessWidget {
  const FeatureCard({
    super.key,
    required this.title,
    required this.description,
    required this.status,
    this.available = false,
    this.onTap,
  });

  final String title;
  final String description;
  final String status;
  final bool available;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accentColor = available
        ? _gold
        : Colors.white.withValues(alpha: 0.34);

    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: available ? onTap : null,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: available
              ? _gold.withValues(alpha: 0.12)
              : Colors.white.withValues(alpha: 0.055),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: available
                ? _gold.withValues(alpha: 0.42)
                : Colors.white.withValues(alpha: 0.12),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 4,
              height: 58,
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.66),
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: accentColor.withValues(
                        alpha: available ? 0.18 : 0.1,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      status,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: available
                            ? _gold
                            : Colors.white.withValues(alpha: 0.58),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (available) ...[
              const SizedBox(width: 12),
              const Icon(Icons.arrow_forward_rounded, color: _gold),
            ],
          ],
        ),
      ),
    );
  }
}

class PlanTextField extends StatelessWidget {
  const PlanTextField({
    super.key,
    required this.controller,
    required this.label,
    this.maxLines = 1,
    this.required = true,
  });

  final TextEditingController controller;
  final String label;
  final int maxLines;
  final bool required;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      textInputAction: maxLines == 1
          ? TextInputAction.next
          : TextInputAction.newline,
      decoration: planInputDecoration(label),
      validator: required
          ? (value) {
              if (value == null || value.trim().isEmpty) {
                return '$label is required.';
              }
              return null;
            }
          : null,
    );
  }
}

class SummaryCard extends StatelessWidget {
  const SummaryCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.065),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: Column(children: children),
    );
  }
}

class SummaryRow extends StatelessWidget {
  const SummaryRow({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.58),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 3,
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: theme.textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              height: 1.25,
            ),
          ),
        ),
      ],
    );
  }
}

InputDecoration planInputDecoration(String label) {
  return InputDecoration(
    labelText: label,
    filled: true,
    fillColor: Colors.white.withValues(alpha: 0.065),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.14)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: _gold, width: 1.4),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: _red),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: _red, width: 1.4),
    ),
  );
}

ButtonStyle primaryButtonStyle(ThemeData theme) {
  return FilledButton.styleFrom(
    minimumSize: const Size.fromHeight(54),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    textStyle: theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w800,
    ),
  );
}

ButtonStyle secondaryButtonStyle(ThemeData theme) {
  return OutlinedButton.styleFrom(
    minimumSize: const Size.fromHeight(54),
    foregroundColor: Colors.white,
    side: BorderSide(color: Colors.white.withValues(alpha: 0.24)),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    textStyle: theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w700,
    ),
  );
}

ButtonStyle previousButtonStyle(ThemeData theme) {
  return TextButton.styleFrom(
    minimumSize: const Size.fromHeight(48),
    foregroundColor: Colors.white.withValues(alpha: 0.72),
    textStyle: theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w700,
    ),
  );
}

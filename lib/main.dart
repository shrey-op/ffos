import 'package:flutter/material.dart';

void main() {
  runApp(const FFTactixApp());
}

const _gold = Color(0xFFFFB000);
const _red = Color(0xFFFF4D4D);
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

class PlayerRole {
  const PlayerRole({required this.name, required this.description});

  final String name;
  final String description;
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
            onPressed: () {},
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

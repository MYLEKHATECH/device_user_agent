import 'package:device_user_agent/device_user_agent.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

// iOS/macOS system blue — the one true accent colour on Apple platforms.
var _systemBlue = Colors.green;

ThemeData _appleTheme({required Brightness brightness}) {
  final isDark = brightness == Brightness.dark;

  // ── Palette ────────────────────────────────────────────────────────────────
  // Mirrors UIColor.systemBackground / secondarySystemBackground hierarchy.
  final background  = isDark ? const Color(0xFF000000) : const Color(0xFFF2F2F7);
  final surface     = isDark ? const Color(0xFF1C1C1E) : const Color(0xFFFFFFFF);
  final surfaceVar  = isDark ? const Color(0xFF2C2C2E) : const Color(0xFFE5E5EA);
  final onSurface   = isDark ? const Color(0xFFFFFFFF) : const Color(0xFF000000);
  final onSurfaceVar = isDark ? const Color(0xFF8E8E93) : const Color(0xFF6C6C70);
  final outline     = isDark ? const Color(0xFF38383A) : const Color(0xFFC6C6C8);

  final colorScheme = ColorScheme(
    brightness: brightness,
    primary: _systemBlue,
    onPrimary: Colors.white,
    primaryContainer: _systemBlue.withValues(alpha: 0.12),
    onPrimaryContainer: _systemBlue,
    secondary: onSurfaceVar,
    onSecondary: surface,
    secondaryContainer: surfaceVar,
    onSecondaryContainer: onSurface,
    tertiary: onSurfaceVar,
    onTertiary: surface,
    tertiaryContainer: surfaceVar,
    onTertiaryContainer: onSurface,
    error: const Color(0xFFFF3B30),
    onError: Colors.white,
    errorContainer: const Color(0xFFFF3B30).withValues(alpha: 0.12),
    onErrorContainer: const Color(0xFFFF3B30),
    surface: surface,
    onSurface: onSurface,
    surfaceContainerHighest: surfaceVar,
    onSurfaceVariant: onSurfaceVar,
    outline: outline,
    outlineVariant: outline.withValues(alpha: 0.5),
    shadow: Colors.black,
    scrim: Colors.black,
    inverseSurface: onSurface,
    onInverseSurface: surface,
    inversePrimary: _systemBlue,
  );

  // ── Typography — SF Pro via the default system font on Apple platforms ─────
  // Flutter picks ".SF Pro Text" / ".SF Pro Display" automatically when
  // fontFamily is null on iOS/macOS; we only need to set sizes and weights.
  const labelLarge  = TextStyle(fontSize: 17, fontWeight: FontWeight.w600, letterSpacing: -0.4);
  const bodyMedium  = TextStyle(fontSize: 17, fontWeight: FontWeight.w400, letterSpacing: -0.4);
  const bodySmall   = TextStyle(fontSize: 15, fontWeight: FontWeight.w400, letterSpacing: -0.2);
  const labelSmall  = TextStyle(fontSize: 13, fontWeight: FontWeight.w400, letterSpacing: -0.1);
  const displayLarge = TextStyle(fontSize: 34, fontWeight: FontWeight.w700, letterSpacing: 0.4);
  const titleLarge  = TextStyle(fontSize: 22, fontWeight: FontWeight.w700, letterSpacing: -0.5);
  const titleMedium = TextStyle(fontSize: 17, fontWeight: FontWeight.w600, letterSpacing: -0.4);
  const titleSmall  = TextStyle(fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: -0.2);

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: background,

    // ── AppBar ───────────────────────────────────────────────────────────────
    // macOS/iOS: translucent, no elevation, title centred on iOS.
    appBarTheme: AppBarTheme(
      backgroundColor: surface.withValues(alpha: 0.9),
      foregroundColor: onSurface,
      elevation: 0,
      scrolledUnderElevation: 0.5,
      shadowColor: outline,
      centerTitle: true,
      titleTextStyle: titleMedium.copyWith(color: onSurface),
      iconTheme: IconThemeData(color: _systemBlue),
    ),

    // ── Card ─────────────────────────────────────────────────────────────────
    // Apple: flat inset-grouped cards, no Material shadow.
    cardTheme: CardThemeData(
      color: surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: outline, width: 0.5),
      ),
      margin: EdgeInsets.zero,
    ),

    // ── Divider ──────────────────────────────────────────────────────────────
    dividerTheme: DividerThemeData(color: outline, thickness: 0.5, space: 0),

    // ── ListTile ─────────────────────────────────────────────────────────────
    listTileTheme: ListTileThemeData(
      tileColor: surface,
      iconColor: _systemBlue,
      titleTextStyle: bodyMedium.copyWith(color: onSurface),
      subtitleTextStyle: bodySmall.copyWith(color: onSurfaceVar),
    ),

    // ── TextButton / ElevatedButton ──────────────────────────────────────────
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: _systemBlue,
        textStyle: bodyMedium,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _systemBlue,
        foregroundColor: Colors.white,
        elevation: 0,
        textStyle: labelLarge,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      ),
    ),

    // ── Typography ───────────────────────────────────────────────────────────
    textTheme: TextTheme(
      displayLarge: displayLarge.copyWith(color: onSurface),
      titleLarge:   titleLarge.copyWith(color: onSurface),
      titleMedium:  titleMedium.copyWith(color: onSurface),
      titleSmall:   titleSmall.copyWith(color: onSurface),
      bodyLarge:    bodyMedium.copyWith(color: onSurface),
      bodyMedium:   bodyMedium.copyWith(color: onSurface),
      bodySmall:    bodySmall.copyWith(color: onSurfaceVar),
      labelLarge:   labelLarge.copyWith(color: onSurface),
      labelSmall:   labelSmall.copyWith(color: onSurfaceVar),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Device User Agent',
      theme: _appleTheme(brightness: Brightness.light),
      darkTheme: _appleTheme(brightness: Brightness.dark),
      themeMode: ThemeMode.system,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<({String uaString, DeviceUserAgentParser parsed})> _load() async {
    final uaString = await DeviceUserAgent.instance.build();
    debugPrint('User Agent String: $uaString');
    final parsed = DeviceUserAgentParser.parse(uaString)!;
    debugPrint('Parsed User Agent: $parsed');
    final hints = parsed.userAgentClientHintsHeader();
    debugPrint('Client Hints Headers: $hints');
    return (uaString: uaString, parsed: parsed);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Device User Agent'),
      ),
      body: FutureBuilder(
        future: _load(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final uaString = snapshot.data!.uaString;
          final parsed = snapshot.data!.parsed;
          final hints = parsed.userAgentClientHintsHeader();

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _SectionCard(
                title: 'User Agent String',
                children: [
                  _InfoRow(label: 'Raw', value: uaString, selectable: true),
                ],
              ),
              const SizedBox(height: 12),
              _SectionCard(
                title: 'Parsed Fields',
                children: [
                  _InfoRow(label: 'Package', value: parsed.packageName),
                  _InfoRow(label: 'App Version', value: parsed.appVersionName),
                  _InfoRow(label: 'Build Number', value: parsed.appVersionCode),
                  _InfoRow(label: 'OS', value: parsed.osName),
                  _InfoRow(label: 'OS Version', value: parsed.osVersion),
                  _InfoRow(label: 'Device Name', value: parsed.deviceName),
                  _InfoRow(label: 'Manufacturer', value: parsed.deviceManufacturer),
                  _InfoRow(label: 'Model', value: parsed.deviceModel),
                  _InfoRow(label: 'Resolution', value: parsed.deviceResolution),
                  _InfoRow(label: 'Pixel Ratio', value: parsed.devicePixelRatio),
                  _InfoRow(label: 'Architecture', value: parsed.architecture.isEmpty ? '—' : parsed.architecture),
                ],
              ),
              const SizedBox(height: 12),
              _SectionCard(
                title: 'Client Hints Headers',
                children: hints.entries
                    .map((e) => _InfoRow(label: e.key, value: e.value))
                    .toList(),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 10),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    this.selectable = false,
  });

  final String label;
  final String value;
  final bool selectable;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: selectable
                ? SelectableText(
                    value,
                    style: textTheme.bodySmall?.copyWith(
                      fontFamily: 'monospace',
                    ),
                  )
                : Text(
                    value,
                    style: textTheme.bodySmall,
                  ),
          ),
        ],
      ),
    );
  }
}

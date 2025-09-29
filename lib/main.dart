import 'package:flutter/material.dart';
import 'package:simple_themator/simple_themator.dart';
// A interface AppColorSet agora é importada pelo pacote.

// 1. Implementações de Cores Customizadas
class LightColorSet implements AppColorSet {
  const LightColorSet();

  @override
  Color get primary => const Color(0xFF00A388); // Verde Menta
  @override
  Color get onPrimary => Colors.white;
  @override
  Color get background => const Color(0xFFF0F2F5);
  @override
  Color get surface => Colors.white;
  @override
  Color get onSurface => Colors.black87;
  @override
  Color get success => Colors.green;
  @override
  Color get danger => Colors.redAccent;
  @override
  Color get warning => Colors.amber;
  @override
  Color get headerText => Colors.black;
  @override
  Color get bodyText => Colors.black54;
}

class DarkColorSet implements AppColorSet {
  const DarkColorSet();

  @override
  Color get primary => const Color(0xFF1E88E5); // Azul Vívido
  @override
  Color get onPrimary => Colors.white;
  @override
  Color get background => const Color(0xFF121212);
  @override
  Color get surface => const Color(0xFF1E1E1E);
  @override
  Color get onSurface => Colors.white70;
  @override
  Color get success => Colors.lightGreen;
  @override
  Color get danger => Colors.red[400]!;
  @override
  Color get warning => Colors.amber[300]!;
  @override
  Color get headerText => Colors.white;
  @override
  Color get bodyText => Colors.white60;
}

// O Widget principal que injeta o SimpleThemator
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. Use o SimpleThemator no topo
    return const SimpleThemator(
      // Fornece as implementações tipadas para cada modo
      lightColors: LightColorSet(),
      darkColors: DarkColorSet(),

      // Define o modo inicial
      initialThemeMode: ThemeMode.system,

      // O App em si é o filho
      child: AppRoot(),
    );
  }
}

class AppRoot extends StatelessWidget {
  const AppRoot({super.key});

  @override
  Widget build(BuildContext context) {
    // 3. Acessa o tema (tipado e nativo)
    final SimpleThemeData simpleTheme = SimpleThemator.of(context);

    return MaterialApp(
      title: 'Simple Themator Demo',
      debugShowCheckedModeBanner: false,

      // O ThemeData nativo do Flutter é gerado a partir das suas cores tipadas
      theme: simpleTheme.flutterTheme,
      darkTheme: simpleTheme.flutterTheme,

      // Define o modo de tema atual
      themeMode: simpleTheme.themeMode,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 4. Acesso tipado às cores e ao estado em qualquer lugar!
    final themeData = SimpleThemator.of(context);
    final colors = themeData.colors;
    final themeState = SimpleThemator.ofState(context);
    final currentMode = themeData.themeMode;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          'Simple Themator Demo',
          style: TextStyle(color: colors.onPrimary),
        ),
        backgroundColor: colors.primary,
        // Removido o botão de alternância da AppBar
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Painel de Controle de Tema (Novo e explícito)
            _ThemeControlPanel(
              currentMode: currentMode,
              themeState: themeState,
            ),

            const SizedBox(height: 30),

            // Exemplo de Cores e Tipografia (Acessando as cores tipadas)
            Text(
              'Modo Atual: ${currentMode.toString().split('.').last.toUpperCase()}',
              style: TextStyle(
                color: colors.headerText,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Exemplo usando a cor primária tipada
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: colors.onSurface.withAlpha(26),
                    blurRadius: 5,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Cor Primária Customizada:',
                    style: TextStyle(color: colors.bodyText, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      color: colors.primary, // Acesso tipado
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'Primary Button',
                      style: TextStyle(
                        color: colors.onPrimary,
                      ), // Acesso tipado
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Exemplo usando cores funcionais tipadas
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _StatusChip(label: 'Success', color: colors.success),
                _StatusChip(label: 'Danger', color: colors.danger),
                _StatusChip(label: 'Warning', color: colors.warning),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Widget auxiliar para os botões de controle de tema
class _ThemeControlPanel extends StatelessWidget {
  final ThemeMode currentMode;
  final SimpleThematorState? themeState;

  const _ThemeControlPanel({
    required this.currentMode,
    required this.themeState,
  });

  @override
  Widget build(BuildContext context) {
    final SimpleThemeData themeData = SimpleThemator.of(context);
    final colors = themeData.colors;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: colors.onSurface.withAlpha(26), blurRadius: 5),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Controle de Tema:',
            style: TextStyle(
              color: colors.headerText,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _ThemeModeButton(
                mode: ThemeMode.light,
                currentMode: currentMode,
                themeState: themeState,
              ),
              _ThemeModeButton(
                mode: ThemeMode.dark,
                currentMode: currentMode,
                themeState: themeState,
              ),
              _ThemeModeButton(
                mode: ThemeMode.system,
                currentMode: currentMode,
                themeState: themeState,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Widget auxiliar para cada botão de tema
class _ThemeModeButton extends StatelessWidget {
  final ThemeMode mode;
  final ThemeMode currentMode;
  final SimpleThematorState? themeState;

  const _ThemeModeButton({
    required this.mode,
    required this.currentMode,
    required this.themeState,
  });

  @override
  Widget build(BuildContext context) {
    final SimpleThemeData themeData = SimpleThemator.of(context);
    final colors = themeData.colors;

    final isSelected = mode == currentMode;
    final text = mode.toString().split('.').last;
    final icon = mode == ThemeMode.light
        ? Icons.wb_sunny
        : (mode == ThemeMode.dark ? Icons.nights_stay : Icons.brightness_auto);

    return ElevatedButton.icon(
      onPressed: themeState == null || isSelected
          ? null
          : () => themeState?.setThemeMode(mode),
      icon: Icon(icon),
      label: Text(text.toUpperCase()),
      style: ElevatedButton.styleFrom(
        foregroundColor: isSelected ? colors.onPrimary : colors.primary,
        backgroundColor: isSelected ? colors.primary : colors.surface,
        side: BorderSide(
          color: isSelected ? colors.primary : colors.bodyText.withAlpha(26),
          width: 1,
        ),
        elevation: isSelected ? 4 : 1,
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String label;
  final Color color;

  const _StatusChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        label,
        style: TextStyle(
          color: color.computeLuminance() > 0.5 ? Colors.black : Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: color,
    );
  }
}

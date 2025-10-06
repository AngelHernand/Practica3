import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configuración'),
      ),
      body: Consumer<AppState>(
        builder: (context, appState, child) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Theme Settings Section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Tema',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      // Dark mode toggle
                      SwitchListTile(
                        title: const Text('Modo oscuro'),
                        subtitle: const Text('Cambiar entre tema claro y oscuro'),
                        value: appState.isDarkMode,
                        onChanged: (value) {
                          appState.setDarkMode(value);
                        },
                        secondary: Icon(
                          appState.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                        ),
                      ),
                      
                      const Divider(),
                      
                      // Theme color selection
                      const Text(
                        'Color del tema',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: _buildThemeColorOption(
                              context,
                              ThemeColor.guinda,
                              'Guinda',
                              const Color(0xFF722F37),
                              appState.currentThemeColor == ThemeColor.guinda,
                              () => appState.setThemeColor(ThemeColor.guinda),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildThemeColorOption(
                              context,
                              ThemeColor.azul,
                              'Azul',
                              const Color(0xFF1976D2),
                              appState.currentThemeColor == ThemeColor.azul,
                              () => appState.setThemeColor(ThemeColor.azul),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Camera Settings Section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Cámara',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      ListTile(
                        leading: const Icon(Icons.photo_size_select_actual),
                        title: const Text('Calidad de imagen'),
                        subtitle: const Text('Alta calidad'),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () => _showImageQualityDialog(context),
                      ),
                      
                      ListTile(
                        leading: const Icon(Icons.grid_on),
                        title: const Text('Cuadrícula'),
                        subtitle: const Text('Mostrar líneas de cuadrícula'),
                        trailing: Switch(
                          value: false, // TODO: Implement grid setting
                          onChanged: (value) {
                            // TODO: Implement grid toggle
                          },
                        ),
                      ),
                      
                      ListTile(
                        leading: const Icon(Icons.location_on),
                        title: const Text('Geolocalización'),
                        subtitle: const Text('Guardar ubicación en las fotos'),
                        trailing: Switch(
                          value: false, // TODO: Implement location setting
                          onChanged: (value) {
                            // TODO: Implement location toggle
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Audio Settings Section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Audio',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      ListTile(
                        leading: const Icon(Icons.high_quality),
                        title: const Text('Calidad de audio'),
                        subtitle: const Text('Alta calidad (AAC)'),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () => _showAudioQualityDialog(context),
                      ),
                      
                      ListTile(
                        leading: const Icon(Icons.timer),
                        title: const Text('Límite de grabación'),
                        subtitle: const Text('Sin límite'),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () => _showRecordingLimitDialog(context),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Storage Section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Almacenamiento',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      ListTile(
                        leading: const Icon(Icons.folder),
                        title: const Text('Gestionar archivos'),
                        subtitle: const Text('Ver y organizar fotos y audios'),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () {
                          // TODO: Navigate to file manager
                        },
                      ),
                      
                      ListTile(
                        leading: const Icon(Icons.cleaning_services),
                        title: const Text('Limpiar caché'),
                        subtitle: const Text('Liberar espacio eliminando archivos temporales'),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () => _showCleanCacheDialog(context),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              // About Section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Acerca de',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      ListTile(
                        leading: const Icon(Icons.info),
                        title: const Text('Información de la app'),
                        subtitle: const Text('Versión 1.0.0'),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () => _showAboutDialog(context),
                      ),
                      
                      ListTile(
                        leading: const Icon(Icons.privacy_tip),
                        title: const Text('Política de privacidad'),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () {
                          // TODO: Show privacy policy
                        },
                      ),
                      
                      ListTile(
                        leading: const Icon(Icons.help),
                        title: const Text('Ayuda y soporte'),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () {
                          // TODO: Show help
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildThemeColorOption(
    BuildContext context,
    ThemeColor themeColor,
    String label,
    Color color,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? color : Colors.grey,
            width: isSelected ? 3 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? color : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showImageQualityDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Calidad de imagen'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('Baja'),
              subtitle: const Text('Archivos más pequeños'),
              value: 'low',
              groupValue: 'high',
              onChanged: (value) {
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: const Text('Media'),
              subtitle: const Text('Equilibrio entre calidad y tamaño'),
              value: 'medium',
              groupValue: 'high',
              onChanged: (value) {
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: const Text('Alta'),
              subtitle: const Text('Mejor calidad, archivos más grandes'),
              value: 'high',
              groupValue: 'high',
              onChanged: (value) {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAudioQualityDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Calidad de audio'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('Baja (32 kbps)'),
              value: 'low',
              groupValue: 'high',
              onChanged: (value) {
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: const Text('Media (128 kbps)'),
              value: 'medium',
              groupValue: 'high',
              onChanged: (value) {
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: const Text('Alta (256 kbps)'),
              value: 'high',
              groupValue: 'high',
              onChanged: (value) {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showRecordingLimitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Límite de grabación'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('5 minutos'),
              value: '5',
              groupValue: 'none',
              onChanged: (value) {
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: const Text('10 minutos'),
              value: '10',
              groupValue: 'none',
              onChanged: (value) {
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: const Text('30 minutos'),
              value: '30',
              groupValue: 'none',
              onChanged: (value) {
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: const Text('Sin límite'),
              value: 'none',
              groupValue: 'none',
              onChanged: (value) {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showCleanCacheDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Limpiar caché'),
        content: const Text(
          'Esta acción eliminará todos los archivos temporales y miniaturas. '
          '¿Continuar?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Caché limpiado exitosamente'),
                ),
              );
            },
            child: const Text('Limpiar'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Cámara y Audio App',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(
        Icons.camera_alt,
        size: 48,
      ),
      children: const [
        Text(
          'Una aplicación completa para captura de fotos y grabación de audio '
          'con funciones avanzadas de edición y organización.',
        ),
        SizedBox(height: 16),
        Text(
          'Características:\n'
          '• Captura de fotos con filtros\n'
          '• Grabación de audio de alta calidad\n'
          '• Galería integrada\n'
          '• Temas personalizables\n'
          '• Gestión de archivos',
        ),
      ],
    );
  }
}
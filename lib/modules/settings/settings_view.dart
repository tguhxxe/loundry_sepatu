import 'package:flutter/material.dart';
import '../../shared/services/local_storage_service.dart';
import '../../shared/services/supabase_service.dart';
import '../../shared/widgets/theme_toggle.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  final TextEditingController _textController = TextEditingController();
  String _hiveStatus = 'Belum ada data';
  String _supabaseStatus = 'Belum test';

  @override
  void initState() {
    super.initState();
    _loadHiveData();
  }

  void _loadHiveData() {
    final data = LocalStorageService.read<String>('demo_text');
    setState(() {
      _hiveStatus = data ?? 'Kosong (belum ada data)';
      _textController.text = data ?? '';
    });
  }

  void _saveToHive() {
    if (_textController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Isi text terlebih dahulu')),
      );
      return;
    }

    LocalStorageService.write('demo_text', _textController.text).then((_) {
      setState(() {
        _hiveStatus = _textController.text;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('✓ Tersimpan ke Hive (local)')),
      );
    });
  }

  Future<void> _testSupabaseAuth() async {
    setState(() {
      _supabaseStatus = 'Testing...';
    });

    try {
      // Coba get current session (jika sudah login)
      final session = SupabaseService.client.auth.currentSession;
      if (session != null) {
        setState(() {
          _supabaseStatus = 'Logged in as: ${session.user.email}';
        });
      } else {
        setState(() {
          _supabaseStatus = 'Belum login (session kosong)';
        });
      }
    } catch (e) {
      setState(() {
        _supabaseStatus = 'Error: $e';
      });
    }
  }

  Future<void> _testSupabaseFetch() async {
    setState(() {
      _supabaseStatus = 'Fetching...';
    });

    try {
      // Coba fetch dari tabel 'users' (sesuaikan dengan tabel yang ada di Supabase Anda)
      final data = await SupabaseService.fetchTable('users');
      setState(() {
        _supabaseStatus = 'Fetch OK: ${data.length} rows';
      });
    } catch (e) {
      setState(() {
        _supabaseStatus = 'Fetch error: $e';
      });
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings Demo'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ========== THEME TOGGLE ==========
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '🎨 Theme Persistence (SharedPreferences)',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 12),
                    ThemeToggle(),
                    SizedBox(height: 8),
                    Text(
                      'Pilihan tema disimpan otomatis di device',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ========== HIVE LOCAL STORAGE ==========
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '💾 Local Storage (Hive)',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _textController,
                      decoration: InputDecoration(
                        hintText: 'Ketik teks untuk disimpan ke Hive...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: _saveToHive,
                      icon: const Icon(Icons.save),
                      label: const Text('Simpan ke Hive'),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Data di Hive:',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _hiveStatus,
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Data disimpan lokal di device (tidak bergantung internet)',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ========== SUPABASE CLOUD ==========
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '☁️ Cloud (Supabase Auth & Database)',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        ElevatedButton.icon(
                          onPressed: _testSupabaseAuth,
                          icon: const Icon(Icons.person),
                          label: const Text('Check Auth'),
                        ),
                        ElevatedButton.icon(
                          onPressed: _testSupabaseFetch,
                          icon: const Icon(Icons.cloud_download),
                          label: const Text('Fetch Data'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Status Supabase:',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _supabaseStatus,
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Membutuhkan konfigurasi .env dan koneksi internet',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

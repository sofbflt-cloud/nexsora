import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:webview_flutter/webview_flutter.dart';

const navy = Color(0xFF0B1220);
const panel = Color(0xFF142135);
const teal = Color(0xFF35C6B0);
const muted = Color(0xFF9AADC4);

void main() => runApp(const NexoraApp());

enum Module { crm, projects, workspace, media }

extension ModuleInfo on Module {
  String get keyName => name;
  String get title => switch (this) {
    Module.crm => 'إدارة العملاء',
    Module.projects => 'إدارة المشاريع',
    Module.workspace => 'مساحة المعرفة',
    Module.media => 'مركز الوسائط',
  };
  String get upstream => switch (this) {
    Module.crm => 'Twenty CRM',
    Module.projects => 'Plane',
    Module.workspace => 'AppFlowy',
    Module.media => 'Immich',
  };
  IconData get icon => switch (this) {
    Module.crm => Icons.groups_rounded,
    Module.projects => Icons.view_kanban_rounded,
    Module.workspace => Icons.article_rounded,
    Module.media => Icons.photo_library_rounded,
  };
  Color get accent => switch (this) {
    Module.crm => const Color(0xFF4D9BE8),
    Module.projects => teal,
    Module.workspace => const Color(0xFFAA8BFA),
    Module.media => const Color(0xFFFFB75E),
  };
}

class NexoraApp extends StatelessWidget {
  const NexoraApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Nexora',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(seedColor: teal, brightness: Brightness.dark),
      scaffoldBackgroundColor: navy,
      appBarTheme: const AppBarTheme(backgroundColor: navy, surfaceTintColor: Colors.transparent),
    ),
    home: const NexoraShell(),
  );
}

class NexoraShell extends StatefulWidget {
  const NexoraShell({super.key});
  @override
  State<NexoraShell> createState() => _NexoraShellState();
}

class _NexoraShellState extends State<NexoraShell> {
  int index = 0;
  bool loading = true;
  final urls = <String, String>{};
  final prefs = SharedPreferencesAsync();

  @override
  void initState() {
    super.initState();
    loadUrls();
  }

  Future<void> loadUrls() async {
    for (final m in Module.values) {
      urls[m.keyName] = await prefs.getString('service.' + m.keyName) ?? '';
    }
    if (mounted) setState(() => loading = false);
  }

  Future<void> settings() async {
    final result = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(builder: (_) => SettingsPage(initial: Map.of(urls))),
    );
    if (result != null && mounted) setState(() { urls..clear()..addAll(result); });
  }

  void legal(String file, String title) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => LegalPage(file: file, title: title)));
  }

  @override
  Widget build(BuildContext context) {
    final active = index == 0 ? null : Module.values[index - 1];
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Row(children: [
            Icon(Icons.all_inclusive_rounded, color: teal, size: 30),
            SizedBox(width: 8),
            Text('NEXORA', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2)),
          ]),
          actions: [
            IconButton(tooltip: 'الإعدادات', onPressed: settings, icon: const Icon(Icons.tune_rounded)),
            PopupMenuButton<String>(
              onSelected: (v) {
                if (v == 'privacy') legal('privacy_ar.md', 'سياسة الخصوصية');
                if (v == 'terms') legal('terms_ar.md', 'شروط الاستخدام');
                if (v == 'about') showAboutDialog(
                  context: context,
                  applicationName: 'Nexora',
                  applicationVersion: '0.1.0 · Development Preview',
                  applicationLegalese: 'Developer: MOUHAMED MA · GitHub @sofbflt-cloud',
                );
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'privacy', child: Text('سياسة الخصوصية')),
                PopupMenuItem(value: 'terms', child: Text('شروط الاستخدام')),
                PopupMenuItem(value: 'about', child: Text('حول Nexora')),
              ],
            ),
          ],
        ),
        body: loading
          ? const Center(child: CircularProgressIndicator())
          : active == null
            ? Dashboard(urls: urls, onOpen: (m) => setState(() => index = Module.values.indexOf(m) + 1))
            : ServicePage(module: active, url: urls[active.keyName] ?? ''),
        bottomNavigationBar: NavigationBar(
          selectedIndex: index,
          onDestinationSelected: (v) => setState(() => index = v),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'الرئيسية'),
            NavigationDestination(icon: Icon(Icons.groups_outlined), label: 'العملاء'),
            NavigationDestination(icon: Icon(Icons.view_kanban_outlined), label: 'المشاريع'),
            NavigationDestination(icon: Icon(Icons.article_outlined), label: 'المعرفة'),
            NavigationDestination(icon: Icon(Icons.photo_library_outlined), label: 'الوسائط'),
          ],
        ),
      ),
    );
  }
}

class Dashboard extends StatelessWidget {
  const Dashboard({required this.urls, required this.onOpen, super.key});
  final Map<String, String> urls;
  final ValueChanged<Module> onOpen;

  @override
  Widget build(BuildContext context) {
    final count = Module.values.where((m) => (urls[m.keyName] ?? '').isNotEmpty).length;
    return ListView(padding: const EdgeInsets.all(18), children: [
      const Text('مساحة عملك، في مكان واحد', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
      const SizedBox(height: 6),
      const Text('اربط خوادمك وافتح أدواتك من تجربة موحدة.', style: TextStyle(color: muted)),
      const SizedBox(height: 18),
      Card(color: const Color(0xFF18334A), child: ListTile(
        leading: const Icon(Icons.hub_rounded, color: teal, size: 32),
        title: const Text('مركز التكامل'),
        subtitle: Text(count.toString() + ' من 4 خدمات تم ضبط عناوينها'),
      )),
      const SizedBox(height: 18),
      const Text('وحدات Nexora', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
      for (final m in Module.values)
        Card(child: ListTile(
          onTap: () => onOpen(m),
          leading: Icon(m.icon, color: m.accent, size: 30),
          title: Text(m.title, style: const TextStyle(fontWeight: FontWeight.w800)),
          subtitle: Text(m.upstream + ((urls[m.keyName] ?? '').isEmpty ? ' · غير مربوط' : ' · مربوط')),
          trailing: Icon((urls[m.keyName] ?? '').isEmpty ? Icons.link_off : Icons.check_circle, color: (urls[m.keyName] ?? '').isEmpty ? Colors.orange : teal),
        )),
      const Text('الخوادم لا تعمل داخل الهاتف. انشر الخدمات على خادم آمن ثم أضف روابط HTTPS من الإعدادات.', style: TextStyle(color: muted, fontSize: 11)),
    ]);
  }
}

class ServicePage extends StatefulWidget {
  const ServicePage({required this.module, required this.url, super.key});
  final Module module;
  final String url;
  @override
  State<ServicePage> createState() => _ServicePageState();
}

class _ServicePageState extends State<ServicePage> {
  WebViewController? controller;
  bool loading = false;
  String? error;
  bool local(String host) => host == 'localhost' || host == '127.0.0.1' || host == '10.0.2.2';

  @override
  void initState() {
    super.initState();
    final uri = Uri.tryParse(widget.url);
    if (uri == null || uri.host.isEmpty || (uri.scheme != 'https' && !(uri.scheme == 'http' && local(uri.host)))) return;
    loading = true;
    final c = WebViewController();
    controller = c;
    c
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onPageStarted: (_) { if (mounted) setState(() { loading = true; error = null; }); },
        onPageFinished: (_) { if (mounted) setState(() => loading = false); },
        onWebResourceError: (e) { if (mounted && e.isForMainFrame == true) setState(() { loading = false; error = e.description; }); },
        onNavigationRequest: (r) {
          final target = Uri.tryParse(r.url);
          if (target == null || (target.scheme != 'https' && !(target.scheme == 'http' && local(target.host)))) return NavigationDecision.prevent;
          return NavigationDecision.navigate;
        },
      ))
      ..loadRequest(uri);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.url.isEmpty) return Center(child: Padding(
      padding: const EdgeInsets.all(26),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(widget.module.icon, color: widget.module.accent, size: 48),
        const SizedBox(height: 12),
        Text(widget.module.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        const Text('الخدمة غير مربوطة. افتح الإعدادات وأدخل رابط HTTPS للخادم.', textAlign: TextAlign.center, style: TextStyle(color: muted)),
      ]),
    ));
    if (controller == null) return Center(child: Text(error ?? 'رابط HTTPS غير صالح.'));
    return Column(children: [
      if (loading) const LinearProgressIndicator(color: teal),
      if (error != null) Text(error!, style: const TextStyle(color: Colors.orange)),
      Expanded(child: WebViewWidget(controller: controller!)),
    ]);
  }
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({required this.initial, super.key});
  final Map<String, String> initial;
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late final Map<String, TextEditingController> fields;
  final prefs = SharedPreferencesAsync();
  String? error;

  @override
  void initState() {
    super.initState();
    fields = {for (final m in Module.values) m.keyName: TextEditingController(text: widget.initial[m.keyName] ?? '')};
  }

  @override
  void dispose() {
    for (final c in fields.values) { c.dispose(); }
    super.dispose();
  }

  Future<void> save() async {
    final values = <String, String>{};
    for (final m in Module.values) {
      final raw = fields[m.keyName]!.text.trim();
      if (raw.isEmpty) { values[m.keyName] = ''; continue; }
      final uri = Uri.tryParse(raw);
      final ok = uri != null && uri.host.isNotEmpty && (uri.scheme == 'https' || (uri.scheme == 'http' && (uri.host == 'localhost' || uri.host == '127.0.0.1' || uri.host == '10.0.2.2')));
      if (!ok) { setState(() => error = 'رابط ' + m.upstream + ' غير صالح. استخدم HTTPS.'); return; }
      values[m.keyName] = raw.replaceFirst(RegExp(r'/$'), '');
    }
    for (final m in Module.values) {
      final value = values[m.keyName]!;
      if (value.isEmpty) { await prefs.remove('service.' + m.keyName); }
      else { await prefs.setString('service.' + m.keyName, value); }
    }
    if (mounted) Navigator.pop(context, values);
  }

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(title: const Text('اتصالات الخدمات')),
      body: ListView(padding: const EdgeInsets.all(18), children: [
        const Text('أدخل عناوين HTTPS لخدماتك. تسجيل الدخول والصلاحيات تديرها الأنظمة الأصلية.', style: TextStyle(color: muted)),
        for (final m in Module.values) ...[
          const SizedBox(height: 14),
          Text(m.upstream, style: TextStyle(color: m.accent, fontWeight: FontWeight.w800)),
          TextField(controller: fields[m.keyName], textDirection: TextDirection.ltr, keyboardType: TextInputType.url, decoration: const InputDecoration(hintText: 'https://service.example.com')),
        ],
        if (error != null) Text(error!, style: const TextStyle(color: Colors.red)),
        const SizedBox(height: 18),
        FilledButton(onPressed: save, child: const Text('حفظ الاتصالات')),
        const SizedBox(height: 12),
        const Text('لا تحفظ كلمات المرور أو مفاتيح API في هذه الإعدادات.', style: TextStyle(color: muted, fontSize: 11)),
      ]),
    ),
  );
}

class LegalPage extends StatelessWidget {
  const LegalPage({required this.file, required this.title, super.key});
  final String file;
  final String title;
  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(title: Text(title)),
      body: FutureBuilder<String>(
        future: DefaultAssetBundle.of(context).loadString('assets/legal/' + file),
        builder: (context, s) {
          if (!s.hasData) return const Center(child: CircularProgressIndicator());
          return ListView(padding: const EdgeInsets.all(18), children: [
            const Text('مسودة تحتاج إلى استكمال بيانات المشغّل ومراجعة قانونية قبل النشر.', style: TextStyle(color: Colors.orange)),
            const SizedBox(height: 12),
            SelectableText(s.data!, style: const TextStyle(height: 1.6)),
          ]);
        },
      ),
    ),
  );
}

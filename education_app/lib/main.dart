import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const _orange = Color(0xFFE97824);
const _charcoal = Color(0xFF202020);
const _gold = Color(0xFFE7C779);
const _paper = Color(0xFFF7F7F7);
const _supabaseUrl = String.fromEnvironment('SUPABASE_URL');
const _supabaseKey = String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const EducationApp());
}

class SetupErrorApp extends StatelessWidget {
  const SetupErrorApp({super.key});
  @override
  Widget build(BuildContext context) => const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(body: Center(child: Padding(
      padding: EdgeInsets.all(24),
      child: Text('إعداد الاتصال بقاعدة البيانات غير مكتمل.', textDirection: TextDirection.rtl),
    ))),
  );
}

class EducationApp extends StatelessWidget {
  const EducationApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'التربية الاجتماعية',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: _paper,
      colorScheme: ColorScheme.fromSeed(seedColor: _orange, primary: _orange, secondary: _gold),
      appBarTheme: const AppBarTheme(backgroundColor: _charcoal, foregroundColor: Colors.white, centerTitle: true),
      inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    ),
    home: const PreviewHomePage(),
  );
}

final _client = Supabase.instance.client;


class PreviewHomePage extends StatelessWidget {
  const PreviewHomePage({super.key});

  static const _sections = [
    ('التمويل والدعم', Icons.volunteer_activism_rounded, 'متابعة طلبات الدعم والمساعدات المالية'),
    ('رعاية الأيتام', Icons.child_care_rounded, 'ملفات الأيتام وأوجه الرعاية المقدمة'),
    ('الدمج', Icons.diversity_3_rounded, 'متابعة حالات الدمج والخدمات التعليمية'),
    ('الفئات المعفاة', Icons.assignment_turned_in_rounded, 'تسجيل ومراجعة حالات الإعفاء'),
  ];

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(
        title: const Text('التربية الاجتماعية'),
        actions: const [Padding(padding: EdgeInsets.symmetric(horizontal: 14), child: Icon(Icons.school_rounded, color: _gold))],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: _charcoal, borderRadius: BorderRadius.circular(22)),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.account_balance_rounded, color: _gold, size: 38),
              SizedBox(height: 12),
              Text('إدارة التربية الاجتماعية', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
              SizedBox(height: 7),
              Text('إدارة المدارس ومتابعة ملفات الطلاب في الأقسام الأربعة.', style: TextStyle(color: Colors.white70, height: 1.5)),
            ]),
          ),
          const SizedBox(height: 18),
          const Text('المدارس', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _charcoal)),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              leading: const CircleAvatar(backgroundColor: Color(0xFFFFE8D6), child: Icon(Icons.school, color: _orange)),
              title: const Text('مدرسة تجريبية للمعاينة', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('المنيا • اضغط لاستعراض الأقسام'),
              trailing: const Icon(Icons.arrow_back_ios_new, size: 17),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PreviewSchoolPage())),
            ),
          ),
          const SizedBox(height: 18),
          const Text('الأقسام الرئيسية', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _charcoal)),
          const SizedBox(height: 10),
          ..._sections.map((s) => Card(
            margin: const EdgeInsets.only(bottom: 9),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: const Color(0xFFFFE8D6), child: Icon(s.$2, color: _orange)),
              title: Text(s.$1, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(s.$3),
              trailing: const Icon(Icons.chevron_left),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PreviewSectionPage(title: s.$1, description: s.$3, icon: s.$2))),
            ),
          )),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFFFF2E8), borderRadius: BorderRadius.circular(14)),
            child: const Text('وضع المعاينة: يمكنك استعراض شكل التطبيق والأقسام بدون تسجيل. البيانات المعروضة تجريبية ولا تُحفظ في قاعدة البيانات.', style: TextStyle(height: 1.5)),
          ),
        ],
      ),
    ),
  );
}

class PreviewSchoolPage extends StatelessWidget {
  const PreviewSchoolPage({super.key});
  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(title: const Text('ملف المدرسة')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('مدرسة تجريبية للمعاينة', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 5),
              Text('المنيا • بيانات عرض توضيحي'),
            ]),
          ),
          const SizedBox(height: 14),
          ...PreviewHomePage._sections.map((s) => Card(
            child: ListTile(
              leading: CircleAvatar(backgroundColor: const Color(0xFFFFE8D6), child: Icon(s.$2, color: _orange)),
              title: Text(s.$1, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(s.$3),
              trailing: const Icon(Icons.arrow_back_ios_new, size: 16),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PreviewSectionPage(title: s.$1, description: s.$3, icon: s.$2))),
            ),
          )),
        ],
      ),
    ),
  );
}

class PreviewSectionPage extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  const PreviewSectionPage({super.key, required this.title, required this.description, required this.icon});
  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: _charcoal, borderRadius: BorderRadius.circular(18)),
            child: Row(children: [
              Icon(icon, color: _gold, size: 34),
              const SizedBox(width: 12),
              Expanded(child: Text(description, style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.5))),
            ]),
          ),
          const SizedBox(height: 18),
          const Text('نماذج توضيحية', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Card(child: ListTile(leading: Icon(Icons.folder_open, color: _orange), title: Text('ملف حالة طالب تجريبي'), subtitle: Text('نموذج استعراض فقط'))),
          const Card(child: ListTile(leading: Icon(Icons.description_outlined, color: _orange), title: Text('بيانات الحالة'), subtitle: Text('الاسم • الصف الدراسي • الفصل • بيانات ولي الأمر'))),
          const Card(child: ListTile(leading: Icon(Icons.note_alt_outlined, color: _orange), title: Text('الملاحظات والمتابعة'), subtitle: Text('عرض توضيحي لسجل المتابعة'))),
          const SizedBox(height: 12),
          const Text('هذه شاشة معاينة؛ لن يتم حفظ أو تعديل بيانات فعلية حتى تفعيل تسجيل الدخول لاحقًا.', style: TextStyle(color: Colors.black54, height: 1.5)),
        ],
      ),
    ),
  );
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});
  @override
  Widget build(BuildContext context) => StreamBuilder<AuthState>(
    stream: _client.auth.onAuthStateChange,
    builder: (context, snapshot) {
      if (_client.auth.currentSession != null) return const SchoolsPage();
      return const LoginPage();
    },
  );
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _busy = false;
  String? _error;

  Future<void> _signInWithGoogle() async {
    if (_busy) return;
    setState(() { _busy = true; _error = null; });
    try {
      await _client.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: 'com.dughry.education_social_app://login-callback',
        authScreenLaunchMode: LaunchMode.externalApplication,
        queryParams: const {'prompt': 'select_account'},
      );
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (_) {
      if (mounted) {
        setState(() => _error = 'تعذر بدء تسجيل الدخول باستخدام Google. تأكد من إعداد خدمة Google وحاول مرة أخرى.');
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    height: 100,
                    decoration: BoxDecoration(
                      color: _charcoal,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Center(
                      child: Icon(Icons.school_rounded, color: _gold, size: 52),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'التربية الاجتماعية',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900, color: _charcoal),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'اضغط للمتابعة باستخدام حساب Google الموجود على هاتفك',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54, height: 1.5),
                  ),
                  const SizedBox(height: 26),
                  if (_error != null) ...[
                    Text(_error!, style: const TextStyle(color: Colors.red), textAlign: TextAlign.center),
                    const SizedBox(height: 14),
                  ],
                  SizedBox(
                    height: 54,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: _charcoal,
                        side: const BorderSide(color: Color(0xFFDADCE0)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: _busy ? null : _signInWithGoogle,
                      icon: _busy
                          ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                          : const Icon(Icons.g_mobiledata_rounded, size: 30, color: _orange),
                      label: Text(
                        _busy ? 'جاري فتح Google...' : 'الدخول باستخدام Google',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class SchoolsPage extends StatefulWidget {
  const SchoolsPage({super.key});
  @override
  State<SchoolsPage> createState() => _SchoolsPageState();
}

class _SchoolsPageState extends State<SchoolsPage> {
  late Future<List<Map<String, dynamic>>> _schools;
  @override
  void initState() { super.initState(); _refresh(); }
  void _refresh() => _schools = _client.schema('education').from('schools').select().order('created_at');

  Future<void> _addSchool() async {
    final name = TextEditingController(), governorate = TextEditingController(), address = TextEditingController();
    final ok = await showDialog<bool>(context: context, builder: (ctx) => Directionality(textDirection: TextDirection.rtl, child: AlertDialog(
      title: const Text('إضافة مدرسة جديدة'),
      content: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: name, decoration: const InputDecoration(labelText: 'اسم المدرسة *')),
        const SizedBox(height: 10),
        TextField(controller: governorate, decoration: const InputDecoration(labelText: 'المحافظة')),
        const SizedBox(height: 10),
        TextField(controller: address, decoration: const InputDecoration(labelText: 'العنوان')),
      ])),
      actions: [TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('إلغاء')),
        FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('حفظ المدرسة'))],
    )));
    if (ok != true || name.text.trim().length < 2) return;
    try {
      await _client.schema('education').from('schools').insert({
        'name': name.text.trim(), 'governorate': governorate.text.trim(), 'address': address.text.trim(),
      });
      if (mounted) { setState(_refresh); _message('تمت إضافة المدرسة بنجاح'); }
    } catch (_) { if (mounted) _message('تعذر حفظ المدرسة. حاول مرة أخرى.'); }
  }

  void _message(String value) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(value)));

  @override
  Widget build(BuildContext context) => Directionality(textDirection: TextDirection.rtl, child: Scaffold(
    appBar: AppBar(title: const Text('إدارة المدارس'), actions: [
      IconButton(tooltip: 'تسجيل الخروج', onPressed: () => _client.auth.signOut(), icon: const Icon(Icons.logout))
    ]),
    floatingActionButton: FloatingActionButton.extended(
      backgroundColor: _orange, foregroundColor: Colors.white, onPressed: _addSchool,
      icon: const Icon(Icons.add), label: const Text('إضافة مدرسة')),
    body: FutureBuilder<List<Map<String, dynamic>>>(
      future: _schools,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
        if (snapshot.hasError) return Center(child: Padding(padding: const EdgeInsets.all(24), child: Text('تعذر تحميل المدارس: ${snapshot.error}')));
        final schools = snapshot.data ?? [];
        return RefreshIndicator(onRefresh: () async => setState(_refresh), child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(
              color: _charcoal, borderRadius: BorderRadius.circular(22)),
              child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.account_balance, color: _gold, size: 32),
                SizedBox(height: 10),
                Text('إدارة تعليمية واحدة', style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
                SizedBox(height: 4),
                Text('أضف مدرسة أو أكثر، وتابع ملفات كل مدرسة بشكل مستقل.', style: TextStyle(color: Colors.white70)),
              ]),
            ),
            const SizedBox(height: 20),
            Row(children: [const Text('المدارس المسجلة', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
              const Spacer(), Chip(label: Text('${schools.length} مدرسة'), backgroundColor: const Color(0xFFFFE8D6))]),
            if (schools.isEmpty) const Padding(padding: EdgeInsets.only(top: 55), child: Column(children: [
              Icon(Icons.domain_add, size: 58, color: _gold),
              SizedBox(height: 12), Text('لسه مفيش مدارس مضافة', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text('اضغط «إضافة مدرسة» لبدء العمل'),
            ])),
            ...schools.map((s) => Card(
              elevation: 1, margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: CircleAvatar(backgroundColor: const Color(0xFFFFE8D6), child: const Icon(Icons.school, color: _orange)),
                title: Text(s['name'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text((s['governorate'] ?? '').toString().isEmpty ? 'اضغط لفتح ملف المدرسة' : s['governorate']),
                trailing: const Icon(Icons.arrow_back_ios_new, size: 17),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SchoolDetailsPage(school: s))),
              ),
            )),
            const SizedBox(height: 80),
          ],
        ));
      },
    ),
  ));
}

class SchoolDetailsPage extends StatefulWidget {
  final Map<String, dynamic> school;
  const SchoolDetailsPage({super.key, required this.school});
  @override
  State<SchoolDetailsPage> createState() => _SchoolDetailsPageState();
}

class _SchoolDetailsPageState extends State<SchoolDetailsPage> {
  late Future<List<Map<String, dynamic>>> _categories;
  String? _category;
  @override
  void initState() { super.initState(); _categories = _client.schema('education').from('case_categories').select().eq('is_active', true).order('sort_order'); }
  Future<List<Map<String, dynamic>>> _cases() async {
    var q = _client.schema('education').from('student_cases').select().eq('school_id', widget.school['id']);
    if (_category != null) q = q.eq('category_id', _category!);
    return await q.order('created_at', ascending: false);
  }

  Future<void> _addCase(List<Map<String, dynamic>> categories) async {
    final student = TextEditingController(), grade = TextEditingController(), className = TextEditingController(), guardian = TextEditingController(), phone = TextEditingController(), notes = TextEditingController();
    String? selected = _category ?? (categories.isNotEmpty ? categories.first['id'] as String : null);
    final ok = await showDialog<bool>(context: context, builder: (ctx) => StatefulBuilder(builder: (ctx, setDialog) => Directionality(textDirection: TextDirection.rtl, child: AlertDialog(
      title: const Text('إضافة حالة طالب'),
      content: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: student, decoration: const InputDecoration(labelText: 'اسم الطالب *')),
        const SizedBox(height: 9),
        DropdownButtonFormField<String>(value: selected, decoration: const InputDecoration(labelText: 'القسم'),
          items: categories.map((c) => DropdownMenuItem(value: c['id'] as String, child: Text(c['name_ar']))).toList(),
          onChanged: (v) => setDialog(() => selected = v)),
        const SizedBox(height: 9),
        TextField(controller: grade, decoration: const InputDecoration(labelText: 'الصف الدراسي')),
        const SizedBox(height: 9),
        TextField(controller: className, decoration: const InputDecoration(labelText: 'الفصل')),
        const SizedBox(height: 9),
        TextField(controller: guardian, decoration: const InputDecoration(labelText: 'اسم ولي الأمر')),
        const SizedBox(height: 9),
        TextField(controller: phone, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'هاتف ولي الأمر')),
        const SizedBox(height: 9),
        TextField(controller: notes, maxLines: 3, decoration: const InputDecoration(labelText: 'ملاحظات')),
      ])),
      actions: [TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('إلغاء')),
        FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('حفظ الحالة'))],
    ))));
    if (ok != true || student.text.trim().length < 2 || selected == null) return;
    try {
      await _client.schema('education').from('student_cases').insert({
        'school_id': widget.school['id'], 'category_id': selected, 'student_name': student.text.trim(),
        'grade': grade.text.trim(), 'class_name': className.text.trim(), 'guardian_name': guardian.text.trim(),
        'guardian_phone': phone.text.trim(), 'notes': notes.text.trim(),
      });
      if (mounted) setState(() {}); 
    } catch (_) { if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تعذر حفظ الحالة. راجع الاتصال وحاول مجددًا.'))); }
  }

  @override
  Widget build(BuildContext context) => Directionality(textDirection: TextDirection.rtl, child: Scaffold(
    appBar: AppBar(title: Text(widget.school['name'] ?? 'ملف المدرسة')),
    body: FutureBuilder<List<Map<String, dynamic>>>(
      future: _categories,
      builder: (context, cats) {
        if (!cats.hasData) return const Center(child: CircularProgressIndicator());
        final categories = cats.data!;
        return Column(children: [
          Container(width: double.infinity, margin: const EdgeInsets.all(16), padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(widget.school['name'] ?? '', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text(widget.school['governorate'] ?? 'مدرسة تابعة للإدارة التعليمية', style: const TextStyle(color: Colors.black54)),
            ])),
          SingleChildScrollView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(children: [
              _CategoryChip(label: 'الكل', selected: _category == null, onTap: () => setState(() => _category = null)),
              ...categories.map((c) => _CategoryChip(label: c['name_ar'], selected: _category == c['id'], onTap: () => setState(() => _category = c['id']))),
            ])),
          const SizedBox(height: 8),
          Expanded(child: FutureBuilder<List<Map<String, dynamic>>>(
            future: _cases(),
            builder: (context, cases) {
              if (cases.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
              if (cases.hasError) return const Center(child: Text('تعذر تحميل الحالات'));
              final rows = cases.data ?? [];
              if (rows.isEmpty) return const Center(child: Text('لا توجد حالات مسجلة في هذا القسم بعد'));
              return ListView.builder(padding: const EdgeInsets.all(14), itemCount: rows.length, itemBuilder: (_, i) {
                final r = rows[i];
                final category = categories.where((c) => c['id'] == r['category_id']).firstOrNull;
                return Card(child: ListTile(
                  leading: const CircleAvatar(backgroundColor: Color(0xFFFFE8D6), child: Icon(Icons.person_outline, color: _orange)),
                  title: Text(r['student_name'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${category?['name_ar'] ?? ''} • ${r['grade'] ?? ''} ${r['class_name'] ?? ''}'),
                ));
              });
            },
          )),
          Padding(padding: const EdgeInsets.fromLTRB(16, 8, 16, 18), child: SizedBox(width: double.infinity,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: _orange, padding: const EdgeInsets.all(14)),
              onPressed: () => _addCase(categories), icon: const Icon(Icons.person_add_alt_1), label: const Text('إضافة حالة طالب')))),
        ]);
      },
    ),
  ));
}

class _CategoryChip extends StatelessWidget {
  final String label; final bool selected; final VoidCallback onTap;
  const _CategoryChip({required this.label, required this.selected, required this.onTap});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.symmetric(horizontal: 4),
    child: ChoiceChip(label: Text(label), selected: selected, onSelected: (_) => onTap(),
      selectedColor: const Color(0xFFFFE0C5), labelStyle: TextStyle(color: selected ? _charcoal : Colors.black87, fontWeight: FontWeight.w600)));
}



import 'package:flutter/material.dart';



void main() {

runApp(const MyApp());

}



// ==================== هوية وتصميم تطبيق سبارتا (Sparta Theme) ====================



class SpartaTheme {

static const Color bronze = Color(0xFFA67C52);

static const Color gold = Color(0xFFD4AF37);

static const Color darkBronze = Color(0xFF634B35);

static const Color deepEspresso = Color(0xFF332316);

static const Color slateCharcoal = Color(0xFF3D4246);

static const Color crimson = Color(0xFF851C24);

static const String backgroundAsset = 'assets/images/sparta_shield.jpg';



static ThemeData get darkTheme => ThemeData(

brightness: Brightness.dark,

scaffoldBackgroundColor: const Color(0xFF1A120B),

primaryColor: bronze,

colorScheme: const ColorScheme.dark(

primary: bronze,

secondary: crimson,

surface: deepEspresso,

onPrimary: Colors.white,

onSurface: Colors.white,

),

appBarTheme: const AppBarTheme(

backgroundColor: Color(0xE61A120B),

foregroundColor: gold,

elevation: 0,

centerTitle: true,

),

elevatedButtonTheme: ElevatedButtonThemeData(

style: ElevatedButton.styleFrom(

backgroundColor: bronze,

foregroundColor: Colors.white,

padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 28),

shape: RoundedRectangleBorder(

borderRadius: BorderRadius.circular(28),

side: const BorderSide(color: gold, width: 1.2),

),

textStyle: const TextStyle(

fontSize: 16,

fontWeight: FontWeight.bold,

letterSpacing: 1.1,

),

),

),

inputDecorationTheme: InputDecorationTheme(

filled: true,

fillColor: const Color(0xCC241911),

labelStyle: const TextStyle(color: Color(0xFFE5C9A8)),

hintStyle: const TextStyle(color: Color(0xFF9C7A4A)),

enabledBorder: OutlineInputBorder(

borderRadius: BorderRadius.circular(14),

borderSide: const BorderSide(color: bronze, width: 1.2),

),

focusedBorder: OutlineInputBorder(

borderRadius: BorderRadius.circular(14),

borderSide: const BorderSide(color: crimson, width: 1.8),

),

border: OutlineInputBorder(

borderRadius: BorderRadius.circular(14),

),

),

);



static Widget buildBackground({required Widget child, double overlayOpacity = 0.45}) {

return Container(

width: double.infinity,

height: double.infinity,

decoration: const BoxDecoration(

image: DecorationImage(

image: AssetImage(backgroundAsset),

fit: BoxFit.cover,

),

),

child: Container(

decoration: BoxDecoration(

gradient: LinearGradient(

begin: Alignment.topCenter,

end: Alignment.bottomCenter,

colors: \[

Colors.black.withOpacity(overlayOpacity \* 0.8),

const Color(0xFF1A120B).withOpacity(overlayOpacity + 0.15),

\],

),

),

child: child,

),

);

}

}



class MyApp extends StatelessWidget {

const MyApp({super.key});



@override

Widget build(BuildContext context) {

return MaterialApp(

title: 'Sparta',

debugShowCheckedModeBanner: false,

theme: SpartaTheme.darkTheme,

home: const MainScreen(),

);

}

}



class MainScreen extends StatefulWidget {

const MainScreen({super.key});



@override

State\<MainScreen> createState() => _MainScreenState();

}



class _MainScreenState extends State\<MainScreen> {

@override

Widget build(BuildContext context) {

return Directionality(

textDirection: TextDirection.rtl,

child: Scaffold(

body: SpartaTheme.buildBackground(

overlayOpacity: 0.30,

child: SafeArea(

child: Padding(

padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),

child: Column(

mainAxisAlignment: MainAxisAlignment.spaceBetween,

children: \[

const Column(

children: \[

SizedBox(height: 16),

Text(

'مَرْحَبًا بِكُمْ فِي خِدْمَاتِ صُبَارْتَا',

textAlign: TextAlign.center,

style: TextStyle(

fontSize: 22,

fontWeight: FontWeight.bold,

color: Color(0xFFE5C9A8),

shadows: \[

Shadow(

color: Colors.black87,

blurRadius: 8,

offset: Offset(0, 2),

),

\],

),

),

SizedBox(height: 8),

Text(

'Sparta',

style: TextStyle(

fontSize: 48,

fontWeight: FontWeight.w900,

color: SpartaTheme.gold,

letterSpacing: 3,

shadows: \[

Shadow(

color: Colors.black,

blurRadius: 12,

offset: Offset(0, 3),

),

\],

),

),

\],

),

Column(

children: \[

SizedBox(

width: double.infinity,

child: ElevatedButton(

onPressed: () {

Navigator.push(

context,

MaterialPageRoute(builder: (context) => const LoginScreen()),

);

},

child: const Text('ابدأ الآن / تسجيل الدخول'),

),

),

const SizedBox(height: 12),

SizedBox(

width: double.infinity,

child: OutlinedButton(

style: OutlinedButton.styleFrom(

foregroundColor: const Color(0xFFE5C9A8),

side: const BorderSide(color: SpartaTheme.bronze, width: 1.4),

padding: const EdgeInsets.symmetric(vertical: 14),

shape: RoundedRectangleBorder(

borderRadius: BorderRadius.circular(28),

),

),

onPressed: () {

Navigator.push(

context,

MaterialPageRoute(builder: (context) => const RegisterScreen()),

);

},

child: const Text('إنشاء حساب جديد'),

),

),

\],

),

\],

),

),

),

),

),

);

}

}



class LoginScreen extends StatelessWidget {

const LoginScreen({super.key});



@override

Widget build(BuildContext context) {

return Directionality(

textDirection: TextDirection.rtl,

child: Scaffold(

extendBodyBehindAppBar: true,

appBar: AppBar(

backgroundColor: Colors.transparent,

elevation: 0,

),

body: SpartaTheme.buildBackground(

overlayOpacity: 0.55,

child: SafeArea(

child: SingleChildScrollView(

padding: const EdgeInsets.all(24.0),

child: Column(

mainAxisAlignment: MainAxisAlignment.center,

children: \[

const SizedBox(height: 36),

GestureDetector(

onTap: () {

Navigator.pushReplacement(

context,

MaterialPageRoute(

builder: (context) => HomeDashboardScreen(store: appStore),

),

);

},

child: const Text(

'Sparta',

style: TextStyle(

fontSize: 44,

fontWeight: FontWeight.w900,

color: SpartaTheme.gold,

letterSpacing: 2.5,

shadows: \[

Shadow(

color: Colors.black,

blurRadius: 10,

offset: Offset(0, 2),

),

\],

),

),

),

const SizedBox(height: 8),

const Text(

'تسجيل الدخول',

style: TextStyle(

fontSize: 20,

color: Color(0xFFE5C9A8),

fontWeight: FontWeight.w600,

),

),

const SizedBox(height: 32),

const TextField(

style: TextStyle(color: Colors.white),

decoration: InputDecoration(

labelText: 'اسم المستخدم أو البريد الإلكتروني أو رقم الهاتف',

prefixIcon: Icon(Icons.person_outline, color: SpartaTheme.bronze),

),

),

const SizedBox(height: 16),

const TextField(

obscureText: true,

style: TextStyle(color: Colors.white),

decoration: InputDecoration(

labelText: 'كلمة المرور',

prefixIcon: Icon(Icons.lock_outline, color: SpartaTheme.bronze),

),

),

const SizedBox(height: 24),

SizedBox(

width: double.infinity,

child: ElevatedButton(

onPressed: () {

Navigator.pushReplacement(

context,

MaterialPageRoute(

builder: (context) => HomeDashboardScreen(store: appStore),

),

);

},

child: const Text('دخول'),

),

),

const SizedBox(height: 12),

TextButton(

onPressed: () {

Navigator.push(

context,

MaterialPageRoute(

builder: (context) => const RegisterScreen(),

),

);

},

child: const Text(

'تسجيل حساب جديد',

style: TextStyle(

color: Color(0xFFE5C9A8),

fontWeight: FontWeight.w600,

),

),

),

\],

),

),

),

),

),

);

}

}



enum RegistrationMethod { phone, email, username }



class RegisterScreen extends StatefulWidget {

const RegisterScreen({super.key});



@override

State\<RegisterScreen> createState() => _RegisterScreenState();

}



class _RegisterScreenState extends State\<RegisterScreen> {

RegistrationMethod _selectedMethod = RegistrationMethod.phone;

final TextEditingController _identifierController = TextEditingController();

final TextEditingController _passwordController = TextEditingController();



@override

void dispose() {

_identifierController.dispose();

_passwordController.dispose();

super.dispose();

}



String get _identifierLabel {

switch (_selectedMethod) {

case RegistrationMethod.phone:

return 'رقم الهاتف';

case RegistrationMethod.email:

return 'البريد الإلكتروني';

case RegistrationMethod.username:

return 'اسم المستخدم';

}

}



TextInputType get _keyboardType {

switch (_selectedMethod) {

case RegistrationMethod.phone:

return TextInputType.phone;

case RegistrationMethod.email:

return TextInputType.emailAddress;

case RegistrationMethod.username:

return TextInputType.text;

}

}



@override

Widget build(BuildContext context) {

return Scaffold(

appBar: AppBar(

title: const Text('تسجيل حساب جديد'),

),

body: Padding(

padding: const EdgeInsets.all(16.0),

child: Column(

mainAxisAlignment: MainAxisAlignment.center,

children: \[

Wrap(

spacing: 8,

children: \[

ChoiceChip(

label: const Text('رقم الهاتف'),

selected: _selectedMethod == RegistrationMethod.phone,

onSelected: (_) {

setState(() {

_selectedMethod = RegistrationMethod.phone;

_identifierController.clear();

});

},

),

ChoiceChip(

label: const Text('البريد الإلكتروني'),

selected: _selectedMethod == RegistrationMethod.email,

onSelected: (_) {

setState(() {

_selectedMethod = RegistrationMethod.email;

_identifierController.clear();

});

},

),

ChoiceChip(

label: const Text('اسم المستخدم'),

selected: _selectedMethod == RegistrationMethod.username,

onSelected: (_) {

setState(() {

_selectedMethod = RegistrationMethod.username;

_identifierController.clear();

});

},

),

\],

),

const SizedBox(height: 16),

TextField(

controller: _identifierController,

keyboardType: _keyboardType,

decoration: InputDecoration(

labelText: _identifierLabel,

border: const OutlineInputBorder(),

),

),

const SizedBox(height: 16),

TextField(

controller: _passwordController,

obscureText: true,

decoration: const InputDecoration(

labelText: 'كلمة المرور',

border: OutlineInputBorder(),

),

),

const SizedBox(height: 24),

ElevatedButton(

onPressed: () {

Navigator.pushReplacement(

context,

MaterialPageRoute(

builder: (context) => HomeDashboardScreen(store: appStore),

),

);

},

child: const Text('إنشاء الحساب'),

),

\],

),

),

);

}

}



// ==================== نماذج البيانات وإدارة الحالة ====================



class InventoryItem {

final String id;

String name;

String category;

int quantity;

double price;



InventoryItem({

required this.id,

required this.name,

required this.category,

required this.quantity,

required this.price,

});

}



class SaleRecord {

final String id;

final String itemId;

final String itemName;

final int quantity;

final double unitPrice;

final DateTime date;



SaleRecord({

required this.id,

required this.itemId,

required this.itemName,

required this.quantity,

required this.unitPrice,

required this.date,

});



double get total => quantity \* unitPrice;

}



enum MaintenanceStatus { pending, inProgress, completed }



class MaintenanceTicket {

final String id;

String customerName;

String deviceName;

String issue;

double estimatedCost;

MaintenanceStatus status;

final DateTime createdAt;



MaintenanceTicket({

required this.id,

required this.customerName,

required this.deviceName,

required this.issue,

required this.estimatedCost,

this.status = MaintenanceStatus.pending,

required this.createdAt,

});

}



class AppStore extends ChangeNotifier {

final List\<InventoryItem> inventory = \[

InventoryItem(id: 'INV-1', name: 'شاشة هاتف أصلية', category: 'قطع غيار', quantity: 12, price: 8500),

InventoryItem(id: 'INV-2', name: 'بطارية قياسية', category: 'قطع غيار', quantity: 25, price: 3200),

InventoryItem(id: 'INV-3', name: 'شاحن سريع 65W', category: 'إكسسوارات', quantity: 18, price: 2800),

InventoryItem(id: 'INV-4', name: 'ذاكرة RAM 16GB', category: 'حاسوب', quantity: 6, price: 9500),

\];



final List\<SaleRecord> sales = \[\];



final List\<MaintenanceTicket> tickets = \[

MaintenanceTicket(

id: 'MNT-1',

customerName: 'أحمد بن علي',

deviceName: 'حاسوب محمول Dell',

issue: 'توقف الشاشة عن العمل',

estimatedCost: 4500,

status: MaintenanceStatus.inProgress,

createdAt: DateTime.now().subtract(const Duration(days: 1)),

),

MaintenanceTicket(

id: 'MNT-2',

customerName: 'سارة محمد',

deviceName: 'هاتف ذكي Samsung',

issue: 'تغيير البطارية',

estimatedCost: 3000,

status: MaintenanceStatus.pending,

createdAt: DateTime.now(),

),

\];



double get totalSalesAmount => sales.fold(0.0, (sum, s) => sum + s.total);

int get totalInventoryUnits => inventory.fold(0, (sum, i) => sum + i.quantity);

int get activeTicketsCount =>

tickets.where((t) => t.status \!= MaintenanceStatus.completed).length;



// وظائف إدارة المخزون

void addInventoryItem(String name, String category, int quantity, double price) {

inventory.add(

InventoryItem(

id: 'INV-${DateTime.now().millisecondsSinceEpoch}',

name: name,

category: category,

quantity: quantity,

price: price,

),

);

notifyListeners();

}



void adjustStock(String itemId, int delta) {

final idx = inventory.indexWhere((i) => i.id == itemId);

if (idx == -1) return;

final nextQty = inventory\[idx\].quantity + delta;

inventory\[idx\].quantity = nextQty \< 0 ? 0 : nextQty;

notifyListeners();

}



void deleteInventoryItem(String itemId) {

inventory.removeWhere((i) => i.id == itemId);

notifyListeners();

}



// وظائف المبيعات (تخصم الكمية تلقائياً من المخزون)

String? recordSale(String itemId, int quantity) {

final idx = inventory.indexWhere((i) => i.id == itemId);

if (idx == -1) return 'الصنف غير موجود في المخزون';

final item = inventory\[idx\];

if (quantity \<= 0) return 'الكمية يجب أن تكون أكبر من صفر';

if (item.quantity \< quantity) return 'الكمية المتوفرة في المخزون غير كافية';



item.quantity -= quantity;

sales.insert(

0,

SaleRecord(

id: 'SAL-${DateTime.now().millisecondsSinceEpoch}',

itemId: item.id,

itemName: item.name,

quantity: quantity,

unitPrice: item.price,

date: DateTime.now(),

),

);

notifyListeners();

return null;

}



void deleteSale(String saleId) {

final idx = sales.indexWhere((s) => s.id == saleId);

if (idx == -1) return;

final sale = sales.removeAt(idx);

final invIdx = inventory.indexWhere((i) => i.id == sale.itemId);

if (invIdx \!= -1) {

inventory\[invIdx\].quantity += sale.quantity;

}

notifyListeners();

}



// وظائف الصيانة

void addTicket(String customer, String device, String issue, double cost) {

tickets.insert(

0,

MaintenanceTicket(

id: 'MNT-${DateTime.now().millisecondsSinceEpoch}',

customerName: customer,

deviceName: device,

issue: issue,

estimatedCost: cost,

createdAt: DateTime.now(),

),

);

notifyListeners();

}



void cycleTicketStatus(String ticketId) {

final idx = tickets.indexWhere((t) => t.id == ticketId);

if (idx == -1) return;

final current = tickets\[idx\].status;

if (current == MaintenanceStatus.pending) {

tickets\[idx\].status = MaintenanceStatus.inProgress;

} else if (current == MaintenanceStatus.inProgress) {

tickets\[idx\].status = MaintenanceStatus.completed;

} else {

tickets\[idx\].status = MaintenanceStatus.pending;

}

notifyListeners();

}



void deleteTicket(String ticketId) {

tickets.removeWhere((t) => t.id == ticketId);

notifyListeners();

}

}



final AppStore appStore = AppStore();



// ==================== لوحة التحكم الرئيسية بعد تسجيل الدخول ====================



class HomeDashboardScreen extends StatelessWidget {

final AppStore store;

const HomeDashboardScreen({super.key, required this.store});



@override

Widget build(BuildContext context) {

return Directionality(

textDirection: TextDirection.rtl,

child: AnimatedBuilder(

animation: store,

builder: (context, _) {

return Scaffold(

appBar: AppBar(

title: const Text('لوحة خدمات سبارتا - Sparta'),

actions: \[

IconButton(

tooltip: 'تسجيل الخروج',

icon: const Icon(Icons.logout),

onPressed: () {

Navigator.pushReplacement(

context,

MaterialPageRoute(builder: (_) => const LoginScreen()),

);

},

),

\],

),

body: Padding(

padding: const EdgeInsets.all(16.0),

child: Column(

crossAxisAlignment: CrossAxisAlignment.stretch,

children: \[

Row(

children: \[

_SummaryCard(

title: 'إجمالي المبيعات',

value: '${store.totalSalesAmount.toStringAsFixed(0)} دج',

color: Colors.green,

),

const SizedBox(width: 8),

_SummaryCard(

title: 'صيانة نشطة',

value: '${store.activeTicketsCount}',

color: Colors.orange,

),

const SizedBox(width: 8),

_SummaryCard(

title: 'قطع المخزون',

value: '${store.totalInventoryUnits}',

color: Colors.blue,

),

\],

),

const SizedBox(height: 20),

Expanded(

child: GridView.count(

crossAxisCount: 2,

crossAxisSpacing: 12,

mainAxisSpacing: 12,

children: \[

_ServiceTile(

title: 'المبيعات',

subtitle: '${store.sales.length} عملية بيع',

icon: Icons.point_of_sale,

color: Colors.green,

onTap: () => Navigator.push(

context,

MaterialPageRoute(

builder: (_) => SalesScreen(store: store),

),

),

),

_ServiceTile(

title: 'الصيانة',

subtitle: '${store.tickets.length} طلب صيانة',

icon: Icons.build_circle,

color: Colors.orange,

onTap: () => Navigator.push(

context,

MaterialPageRoute(

builder: (_) => MaintenanceScreen(store: store),

),

),

),

_ServiceTile(

title: 'إدارة المخزون',

subtitle: '${store.inventory.length} صنف مسجل',

icon: Icons.inventory_2,

color: Colors.blue,

onTap: () => Navigator.push(

context,

MaterialPageRoute(

builder: (_) => InventoryScreen(store: store),

),

),

),

\],

),

),

\],

),

),

);

},

),

);

}

}



class _SummaryCard extends StatelessWidget {

final String title;

final String value;

final Color color;



const _SummaryCard({

required this.title,

required this.value,

required this.color,

});



@override

Widget build(BuildContext context) {

return Expanded(

child: Container(

padding: const EdgeInsets.all(12),

decoration: BoxDecoration(

color: color.withOpacity(0.1),

borderRadius: BorderRadius.circular(12),

border: Border.all(color: color.withOpacity(0.3)),

),

child: Column(

children: \[

Text(title, style: const TextStyle(fontSize: 12)),

const SizedBox(height: 4),

Text(

value,

style: TextStyle(

fontSize: 16,

fontWeight: FontWeight.bold,

color: color,

),

),

\],

),

),

);

}

}



class _ServiceTile extends StatelessWidget {

final String title;

final String subtitle;

final IconData icon;

final Color color;

final VoidCallback onTap;



const _ServiceTile({

required this.title,

required this.subtitle,

required this.icon,

required this.color,

required this.onTap,

});



@override

Widget build(BuildContext context) {

return InkWell(

onTap: onTap,

borderRadius: BorderRadius.circular(16),

child: Card(

elevation: 3,

shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),

child: Padding(

padding: const EdgeInsets.all(16.0),

child: Column(

mainAxisAlignment: MainAxisAlignment.center,

children: \[

CircleAvatar(

radius: 28,

backgroundColor: color.withOpacity(0.15),

child: Icon(icon, size: 32, color: color),

),

const SizedBox(height: 12),

Text(

title,

style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),

),

const SizedBox(height: 4),

Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),

\],

),

),

),

);

}

}



// ==================== شاشة المبيعات ====================



class SalesScreen extends StatelessWidget {

final AppStore store;

const SalesScreen({super.key, required this.store});



void _showNewSaleDialog(BuildContext context) {

if (store.inventory.isEmpty) {

ScaffoldMessenger.of(context).showSnackBar(

const SnackBar(content: Text('أضف أصنافاً إلى المخزون أولاً قبل تسجيل البيع')),

);

return;

}

String selectedId = store.inventory.first.id;

final qtyCtrl = TextEditingController(text: '1');



showDialog(

context: context,

builder: (ctx) => StatefulBuilder(

builder: (ctx, setState) => Directionality(

textDirection: TextDirection.rtl,

child: AlertDialog(

title: const Text('تسجيل عملية بيع جديدة'),

content: Column(

mainAxisSize: MainAxisSize.min,

children: \[

DropdownButtonFormField\<String>(

value: selectedId,

decoration: const InputDecoration(labelText: 'اختر المنتج'),

items: store.inventory

.map((item) => DropdownMenuItem(

value: item.id,

child: Text('${item.name} (المتوفر: ${item.quantity})'),

))

.toList(),

onChanged: (v) {

if (v \!= null) setState(() => selectedId = v);

},

),

const SizedBox(height: 12),

TextField(

controller: qtyCtrl,

keyboardType: TextInputType.number,

decoration: const InputDecoration(

labelText: 'الكمية المباعة',

border: OutlineInputBorder(),

),

),

\],

),

actions: \[

TextButton(

onPressed: () => Navigator.pop(ctx),

child: const Text('إلغاء'),

),

ElevatedButton(

onPressed: () {

final qty = int.tryParse(qtyCtrl.text) ?? 0;

final error = store.recordSale(selectedId, qty);

if (error \!= null) {

ScaffoldMessenger.of(context).showSnackBar(

SnackBar(content: Text(error)),

);

return;

}

Navigator.pop(ctx);

},

child: const Text('تأكيد البيع'),

),

\],

),

),

),

);

}



@override

Widget build(BuildContext context) {

return Directionality(

textDirection: TextDirection.rtl,

child: AnimatedBuilder(

animation: store,

builder: (context, _) {

return Scaffold(

appBar: AppBar(title: const Text('المبيعات')),

floatingActionButton: FloatingActionButton.extended(

onPressed: () => _showNewSaleDialog(context),

icon: const Icon(Icons.add_shopping_cart),

label: const Text('بيع جديد'),

),

body: Column(

children: \[

Container(

width: double.infinity,

padding: const EdgeInsets.all(16),

color: Colors.green.withOpacity(0.1),

child: Text(

'إجمالي المبيعات: ${store.totalSalesAmount.toStringAsFixed(0)} دج',

style: const TextStyle(

fontSize: 18,

fontWeight: FontWeight.bold,

color: Colors.green,

),

textAlign: TextAlign.center,

),

),

Expanded(

child: store.sales.isEmpty

? const Center(child: Text('لا توجد مبيعات مسجلة بعد'))

: ListView.builder(

itemCount: store.sales.length,

itemBuilder: (context, index) {

final sale = store.sales\[index\];

return ListTile(

leading: const Icon(Icons.receipt_long, color: Colors.green),

title: Text('${sale.itemName} × ${sale.quantity}'),

subtitle: Text(

'الإجمالي: ${sale.total.toStringAsFixed(0)} دج',

),

trailing: IconButton(

icon: const Icon(Icons.delete_outline, color: Colors.red),

tooltip: 'إلغاء البيع وإرجاع الكمية للمخزون',

onPressed: () => store.deleteSale(sale.id),

),

);

},

),

),

\],

),

);

},

),

);

}

}



// ==================== شاشة الصيانة ====================



class MaintenanceScreen extends StatelessWidget {

final AppStore store;

const MaintenanceScreen({super.key, required this.store});



String _statusLabel(MaintenanceStatus status) {

switch (status) {

case MaintenanceStatus.pending:

return 'قيد الانتظار';

case MaintenanceStatus.inProgress:

return 'قيد الإصلاح';

case MaintenanceStatus.completed:

return 'مكتملة';

}

}



Color _statusColor(MaintenanceStatus status) {

switch (status) {

case MaintenanceStatus.pending:

return Colors.grey;

case MaintenanceStatus.inProgress:

return Colors.orange;

case MaintenanceStatus.completed:

return Colors.green;

}

}



void _showNewTicketDialog(BuildContext context) {

final customerCtrl = TextEditingController();

final deviceCtrl = TextEditingController();

final issueCtrl = TextEditingController();

final costCtrl = TextEditingController(text: '0');



showDialog(

context: context,

builder: (ctx) => Directionality(

textDirection: TextDirection.rtl,

child: AlertDialog(

title: const Text('إضافة طلب صيانة'),

content: SingleChildScrollView(

child: Column(

mainAxisSize: MainAxisSize.min,

children: \[

TextField(

controller: customerCtrl,

decoration: const InputDecoration(labelText: 'اسم الزبون'),

),

TextField(

controller: deviceCtrl,

decoration: const InputDecoration(labelText: 'اسم الجهاز'),

),

TextField(

controller: issueCtrl,

decoration: const InputDecoration(labelText: 'وصف العطل'),

),

TextField(

controller: costCtrl,

keyboardType: TextInputType.number,

decoration: const InputDecoration(labelText: 'التكلفة التقديرية (دج)'),

),

\],

),

),

actions: \[

TextButton(

onPressed: () => Navigator.pop(ctx),

child: const Text('إلغاء'),

),

ElevatedButton(

onPressed: () {

if (customerCtrl.text.trim().isEmpty ||

deviceCtrl.text.trim().isEmpty) return;

store.addTicket(

customerCtrl.text.trim(),

deviceCtrl.text.trim(),

issueCtrl.text.trim(),

double.tryParse(costCtrl.text) ?? 0,

);

Navigator.pop(ctx);

},

child: const Text('حفظ الطلب'),

),

\],

),

),

);

}



@override

Widget build(BuildContext context) {

return Directionality(

textDirection: TextDirection.rtl,

child: AnimatedBuilder(

animation: store,

builder: (context, _) {

return Scaffold(

appBar: AppBar(title: const Text('الصيانة')),

floatingActionButton: FloatingActionButton.extended(

onPressed: () => _showNewTicketDialog(context),

icon: const Icon(Icons.add),

label: const Text('طلب صيانة'),

),

body: store.tickets.isEmpty

? const Center(child: Text('لا توجد طلبات صيانة حالياً'))

: ListView.builder(

itemCount: store.tickets.length,

itemBuilder: (context, index) {

final ticket = store.tickets\[index\];

final color = _statusColor(ticket.status);

return Card(

margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

child: ListTile(

title: Text('${ticket.deviceName} - ${ticket.customerName}'),

subtitle: Text(

'${ticket.issue}\\nالتكلفة: ${ticket.estimatedCost.toStringAsFixed(0)} دج',

),

isThreeLine: true,

trailing: Row(

mainAxisSize: MainAxisSize.min,

children: \[

ActionChip(

label: Text(_statusLabel(ticket.status)),

backgroundColor: color.withOpacity(0.15),

labelStyle: TextStyle(color: color),

onPressed: () => store.cycleTicketStatus(ticket.id),

),

IconButton(

icon: const Icon(Icons.delete_outline, color: Colors.red),

onPressed: () => store.deleteTicket(ticket.id),

),

\],

),

),

);

},

),

);

},

),

);

}

}



// ==================== شاشة إدارة المخزون ====================



class InventoryScreen extends StatelessWidget {

final AppStore store;

const InventoryScreen({super.key, required this.store});



void _showAddItemDialog(BuildContext context) {

final nameCtrl = TextEditingController();

final catCtrl = TextEditingController(text: 'عام');

final qtyCtrl = TextEditingController(text: '1');

final priceCtrl = TextEditingController(text: '0');



showDialog(

context: context,

builder: (ctx) => Directionality(

textDirection: TextDirection.rtl,

child: AlertDialog(

title: const Text('إضافة صنف للمخزون'),

content: SingleChildScrollView(

child: Column(

mainAxisSize: MainAxisSize.min,

children: \[

TextField(

controller: nameCtrl,

decoration: const InputDecoration(labelText: 'اسم الصنف'),

),

TextField(

controller: catCtrl,

decoration: const InputDecoration(labelText: 'الفئة'),

),

TextField(

controller: qtyCtrl,

keyboardType: TextInputType.number,

decoration: const InputDecoration(labelText: 'الكمية'),

),

TextField(

controller: priceCtrl,

keyboardType: TextInputType.number,

decoration: const InputDecoration(labelText: 'سعر الوحدة (دج)'),

),

\],

),

),

actions: \[

TextButton(

onPressed: () => Navigator.pop(ctx),

child: const Text('إلغاء'),

),

ElevatedButton(

onPressed: () {

if (nameCtrl.text.trim().isEmpty) return;

store.addInventoryItem(

nameCtrl.text.trim(),

catCtrl.text.trim(),

int.tryParse(qtyCtrl.text) ?? 0,

double.tryParse(priceCtrl.text) ?? 0,

);

Navigator.pop(ctx);

},

child: const Text('إضافة'),

),

\],

),

),

);

}



@override

Widget build(BuildContext context) {

return Directionality(

textDirection: TextDirection.rtl,

child: AnimatedBuilder(

animation: store,

builder: (context, _) {

return Scaffold(

appBar: AppBar(title: const Text('إدارة المخزون')),

floatingActionButton: FloatingActionButton.extended(

onPressed: () => _showAddItemDialog(context),

icon: const Icon(Icons.add_box),

label: const Text('إضافة صنف'),

),

body: store.inventory.isEmpty

? const Center(child: Text('المخزون فارغ حالياً'))

: ListView.builder(

itemCount: store.inventory.length,

itemBuilder: (context, index) {

final item = store.inventory\[index\];

return Card(

margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

child: ListTile(

title: Text(item.name),

subtitle: Text(

'${item.category} | السعر: ${item.price.toStringAsFixed(0)} دج',

),

trailing: Row(

mainAxisSize: MainAxisSize.min,

children: \[

IconButton(

icon: const Icon(Icons.remove_circle_outline),

onPressed: () => store.adjustStock(item.id, -1),

),

Text(

'${item.quantity}',

style: const TextStyle(

fontWeight: FontWeight.bold,

fontSize: 16,

),

),

IconButton(

icon: const Icon(Icons.add_circle_outline),

onPressed: () => store.adjustStock(item.id, 1),

),

IconButton(

icon: const Icon(Icons.delete_outline, color: Colors.red),

onPressed: () => store.deleteInventoryItem(item.id),

),

\],

),

),

);

},

),

);

},

),

);

}

}

import 'package:flutter/material.dart';

void main() => runApp(const BikalnagarFoodApp());

const green = Color(0xFF167A45);
const orange = Color(0xFFFF8A26);

class Food {
  final String name, restaurant, category, description;
  final int price;
  final IconData icon;
  const Food(this.name, this.restaurant, this.category, this.description, this.price, this.icon);
}

const foods = [
  Food('চিকেন বিরিয়ানি', 'মা তারা হোটেল (ডেমো)', 'বিরিয়ানি', 'সুগন্ধি চাল ও মশলাদার চিকেন', 140, Icons.rice_bowl),
  Food('ভেজ ফ্রাইড রাইস', 'নিউ ফুড কর্নার (ডেমো)', 'চাইনিজ', 'সবজি দিয়ে তৈরি', 90, Icons.ramen_dining),
  Food('চিকেন রোল', 'টেস্টি স্ন্যাকস (ডেমো)', 'স্ন্যাকস', 'গরম ও মুচমুচে', 60, Icons.lunch_dining),
  Food('ডিমের কারি ও ভাত', 'ঘরোয়া রান্নাঘর (ডেমো)', 'ঘরোয়া খাবার', 'সাধারণ দুপুরের খাবার', 80, Icons.dinner_dining),
  Food('চা', 'মা তারা হোটেল (ডেমো)', 'পানীয়', 'দুধ চা', 15, Icons.local_cafe),
];

class BikalnagarFoodApp extends StatelessWidget {
  const BikalnagarFoodApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Bikalnagar Food',
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: green),
      scaffoldBackgroundColor: const Color(0xFFF7F8F6),
      useMaterial3: true,
      appBarTheme: const AppBarTheme(backgroundColor: green, foregroundColor: Colors.white),
    ),
    home: const HomePage(),
  );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Map<Food, int> cart = {};
  String category = 'সব';
  int tab = 0;
  String address = 'বিকলনগর';

  int get count => cart.values.fold(0, (a, b) => a + b);
  int get total => cart.entries.fold(0, (a, e) => a + e.key.price * e.value);

  void add(Food f) => setState(() => cart[f] = (cart[f] ?? 0) + 1);
  void remove(Food f) => setState(() {
    final n = (cart[f] ?? 0) - 1;
    if (n <= 0) { cart.remove(f); } else { cart[f] = n; }
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('BIKALNAGAR FOOD', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: .5)),
          Text('আপনার গ্রামের খাবার, আপনার হাতের মুঠোয়', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w400)),
        ]),
        actions: [IconButton(onPressed: () => _selectAddress(), icon: const Icon(Icons.location_on_outlined))],
      ),
      body: tab == 0 ? _home() : tab == 1 ? _cart() : _orders(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: [
          const NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'হোম'),
          NavigationDestination(icon: Badge(label: Text('$count'), isLabelVisible: count > 0, child: const Icon(Icons.shopping_bag_outlined)), label: 'কার্ট'),
          const NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'অর্ডার'),
        ],
      ),
    );
  }

  Widget _home() {
    final categories = ['সব', 'বিরিয়ানি', 'চাইনিজ', 'স্ন্যাকস', 'ঘরোয়া খাবার', 'পানীয়'];
    final visible = foods.where((f) => category == 'সব' || f.category == category).toList();
    return ListView(padding: const EdgeInsets.all(16), children: [
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: const Color(0xFFE4F3E9), borderRadius: BorderRadius.circular(18)),
        child: Row(children: [
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('ক্ষুধা পেয়েছে?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: green)),
            SizedBox(height: 4),
            Text('পছন্দের খাবার অর্ডার করুন। আমরা পৌঁছে দেব আপনার বাড়িতে।'),
          ])),
          const Icon(Icons.delivery_dining, size: 58, color: green),
        ]),
      ),
      const SizedBox(height: 16),
      Row(children: [const Icon(Icons.location_on, color: green), const SizedBox(width: 4), Text('ডেলিভারি লোকেশন: $address', style: const TextStyle(fontWeight: FontWeight.w700))]),
      const SizedBox(height: 16),
      TextField(
        decoration: InputDecoration(
          hintText: 'খাবার বা রেস্টুরেন্ট খুঁজুন',
          prefixIcon: const Icon(Icons.search),
          filled: true, fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
        ),
        onChanged: (q) => setState(() { _query = q; }),
      ),
      const SizedBox(height: 16),
      const Text('ক্যাটাগরি', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      SizedBox(height: 42, child: ListView(scrollDirection: Axis.horizontal, children: categories.map((c) => Padding(
        padding: const EdgeInsets.only(right: 8),
        child: ChoiceChip(label: Text(c), selected: category == c, onSelected: (_) => setState(() => category = c)),
      )).toList())),
      const SizedBox(height: 16),
      const Text('জনপ্রিয় খাবার', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      ...visible.where((f) => _query.isEmpty || f.name.contains(_query) || f.restaurant.contains(_query)).map(_foodCard),
      const SizedBox(height: 12),
      const Text('ডেমো সংস্করণ: এখানে দেখানো রেস্টুরেন্ট, খাবার ও দাম নমুনা। বাস্তব তথ্য দিয়ে বদলাতে হবে.', style: TextStyle(color: Colors.black54, fontSize: 12)),
    ]);
  }

  String _query = '';

  Widget _foodCard(Food f) => Card(
    color: Colors.white, elevation: 0, margin: const EdgeInsets.only(bottom: 10),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: const BorderSide(color: Color(0xFFE8ECE8))),
    child: Padding(padding: const EdgeInsets.all(12), child: Row(children: [
      Container(width: 72, height: 72, decoration: BoxDecoration(color: const Color(0xFFFFF0E1), borderRadius: BorderRadius.circular(14)), child: Icon(f.icon, size: 38, color: orange)),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(f.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        Text(f.restaurant, style: const TextStyle(color: Colors.black54, fontSize: 12)),
        Text(f.description, style: const TextStyle(fontSize: 12)),
        const SizedBox(height: 4),
        Text('₹${f.price}', style: const TextStyle(color: green, fontWeight: FontWeight.w800)),
      ])),
      _qtyControl(f),
    ])),
  );

  Widget _qtyControl(Food f) {
    final n = cart[f] ?? 0;
    if (n == 0) return FilledButton.tonal(onPressed: () => add(f), child: const Text('যোগ করুন'));
    return Row(mainAxisSize: MainAxisSize.min, children: [
      IconButton(onPressed: () => remove(f), icon: const Icon(Icons.remove_circle_outline), color: green, visualDensity: VisualDensity.compact),
      Text('$n', style: const TextStyle(fontWeight: FontWeight.bold)),
      IconButton(onPressed: () => add(f), icon: const Icon(Icons.add_circle), color: green, visualDensity: VisualDensity.compact),
    ]);
  }

  Widget _cart() {
    if (cart.isEmpty) return const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.shopping_bag_outlined, size: 64, color: Colors.black26), SizedBox(height: 12), Text('আপনার কার্ট খালি')]));
    final delivery = 20;
    return ListView(padding: const EdgeInsets.all(16), children: [
      const Text('আপনার কার্ট', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      ...cart.entries.map((e) => Card(color: Colors.white, child: ListTile(
        title: Text(e.key.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('₹${e.key.price} × ${e.value}'),
        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
          IconButton(onPressed: () => remove(e.key), icon: const Icon(Icons.remove_circle_outline)),
          Text('${e.value}'),
          IconButton(onPressed: () => add(e.key), icon: const Icon(Icons.add_circle_outline)),
        ]),
      ))),
      const Divider(height: 28),
      _priceRow('খাবারের দাম', total),
      _priceRow('ডেমো ডেলিভারি চার্জ', delivery),
      const Divider(),
      _priceRow('মোট', total + delivery, bold: true),
      const SizedBox(height: 18),
      FilledButton.icon(onPressed: _checkout, icon: const Icon(Icons.check_circle_outline), label: const Text('অর্ডার নিশ্চিত করুন'), style: FilledButton.styleFrom(backgroundColor: green, padding: const EdgeInsets.all(16))),
      const SizedBox(height: 8),
      const Text('ডেমো: COD নির্বাচন দেখানো হবে। প্রকৃত পেমেন্ট এখনো সংযুক্ত নয়।', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Colors.black54)),
    ]);
  }

  Widget _priceRow(String label, int amount, {bool bold = false}) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
      Text('₹$amount', style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
    ]),
  );

  void _checkout() {
    showDialog(context: context, builder: (ctx) => AlertDialog(
      title: const Text('অর্ডার নিশ্চিত করুন'),
      content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('ডেলিভারি ঠিকানা: $address'),
        const SizedBox(height: 8),
        Text('মোট: ₹${total + 20}'),
        const SizedBox(height: 8),
        const Text('পেমেন্ট: Cash on Delivery'),
      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('ফিরে যান')),
        FilledButton(onPressed: () {
          Navigator.pop(ctx);
          setState(() { cart.clear(); tab = 2; _hasOrder = true; });
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('ডেমো অর্ডার তৈরি হয়েছে!')));
        }, child: const Text('নিশ্চিত করুন')),
      ],
    ));
  }

  bool _hasOrder = false;
  Widget _orders() => Center(child: _hasOrder
    ? const Column(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.check_circle, color: green, size: 64), SizedBox(height: 12), Text('আপনার ডেমো অর্ডার গ্রহণ করা হয়েছে', style: TextStyle(fontWeight: FontWeight.bold)), Text('অর্ডার স্ট্যাটাস: রেস্টুরেন্টের নিশ্চিতকরণের অপেক্ষায়')])
    : const Column(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.receipt_long_outlined, size: 64, color: Colors.black26), SizedBox(height: 12), Text('এখনও কোনো অর্ডার নেই')]));

  void _selectAddress() {
    final controller = TextEditingController(text: address);
    showDialog(context: context, builder: (ctx) => AlertDialog(
      title: const Text('ডেলিভারি লোকেশন'),
      content: TextField(controller: controller, decoration: const InputDecoration(hintText: 'গ্রাম / পাড়া / ঠিকানা')),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('বাতিল')),
        FilledButton(onPressed: () { setState(() => address = controller.text.trim().isEmpty ? address : controller.text.trim()); Navigator.pop(ctx); }, child: const Text('সেভ করুন')),
      ],
    ));
  }
}

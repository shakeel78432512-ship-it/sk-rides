import 'package:flutter/material.dart';

void main() { runApp(const SKRidesApp()); }

class SKRidesApp extends StatelessWidget {
  const SKRidesApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SK Rides',
      theme: ThemeData(primarySwatch: Colors.green, useMaterial3: true),
      home: const LoginScreen(),
    );
  }
}

// 1. LOGIN SCREEN
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String phone = '';
  String city = 'حاصل پور';
  List<String> cities = ['حاصل پور','چشتیاں','بہاولنگر','ہارون آباد'];
  String adminNumber = '03000000000'; // اپنا نمبر یہاں لکھو

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SK Rides')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          TextField(decoration: const InputDecoration(labelText: 'نمبر یا ای میل'), onChanged: (v)=> phone=v),
          const SizedBox(height: 15),
          DropdownButton<String>(value: city, isExpanded: true, items: cities.map((c)=> DropdownMenuItem(value:c, child: Text(c))).toList(), onChanged:(v)=> setState(()=> city=v!)),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: (){
            bool isAdmin = phone == adminNumber;
            Navigator.push(context, MaterialPageRoute(builder: (_)=> RoleScreen(isAdmin: isAdmin, city: city)));
          }, child: const Text('لاگ ان کریں')),
        ]),
      ),
    );
  }
}

// 2. ROLE SCREEN - ADMIN KO 3, BAQI KO 2
class RoleScreen extends StatelessWidget {
  final bool isAdmin; final String city;
  const RoleScreen({super.key, required this.isAdmin, required this.city});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('شہر: $city')),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        if(isAdmin) ListTile(title: const Text('ایڈمن پینل'), subtitle: const Text('سب نظر آئے گا، بلاک کرو'), onTap: ()=> Navigator.push(context, MaterialPageRoute(builder: (_)=> const AdminScreen()))),
        ListTile(title: const Text('ڈرائیور بننا ہے'), subtitle: const Text('لائسنس لازمی + پہلے ریچارج'), onTap: ()=> Navigator.push(context, MaterialPageRoute(builder: (_)=> const DriverScreen()))),
        ListTile(title: const Text('سواری بننا ہے'), subtitle: const Text('بائیک / رکشہ / کار'), onTap: ()=> Navigator.push(context, MaterialPageRoute(builder: (_)=> const RiderScreen()))),
      ]));
  }
}

// 3. DRIVER - LICENSE + RECHARGE + 10%
class DriverScreen extends StatelessWidget {
  const DriverScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('ڈرائیور')),
      body: Padding(padding: const EdgeInsets.all(20), child: Column(children: [
        const TextField(decoration: InputDecoration(labelText: 'لائسنس نمبر - لازمی')),
        const TextField(decoration: InputDecoration(labelText: 'شناختی کارڈ نمبر')),
        const TextField(decoration: InputDecoration(labelText: 'ریچارج رقم - مثال 1000')),
        const SizedBox(height: 10),
        const Text('گاڑی: بائیک / رکشہ / کار'),
        const Text('10% کمیشن ایڈمن کو، 90% آپ کا'),
        const SizedBox(height: 20),
        ElevatedButton(onPressed: ()=> Navigator.push(context, MaterialPageRoute(builder: (_)=> const LiveScreen())), child: const Text('ریچارج کر کے رائیڈ شروع کریں')),
      ])));
  }
}

// 4. RIDER
class RiderScreen extends StatelessWidget {
  const RiderScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('سواری')),
      body: Padding(padding: const EdgeInsets.all(20), child: Column(children: [
        const TextField(decoration: InputDecoration(labelText: 'کہاں سے جانا ہے؟')),
        const TextField(decoration: InputDecoration(labelText: 'کہاں جانا ہے؟')),
        const SizedBox(height: 10),
        const Text('گاڑی چنیں: بائیک / رکشہ / کار'),
        const SizedBox(height: 20),
        ElevatedButton(onPressed: ()=> Navigator.push(context, MaterialPageRoute(builder: (_)=> const LiveScreen())), child: const Text('رائیڈ تلاش کریں')),
      ])));
  }
}

// 5. ADMIN PANEL
class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('ایڈمن پینل')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const Card(child: ListTile(title: Text('کل کمائی 10%'), subtitle: Text('0 روپے'))),
        Card(child: ListTile(title: const Text('ڈرائیور: علی - حاصل پور - بائیک'), trailing: ElevatedButton(onPressed: (){}, child: const Text('بلاک')))),
        Card(child: ListTile(title: const Text('سواری: احمد - چشتیاں'), trailing: ElevatedButton(onPressed: (){}, child: const Text('بلاک')))),
        Card(child: ListTile(title: const Text('ڈرائیور: بلال - بہاولنگر - رکشہ'), trailing: ElevatedButton(onPressed: (){}, child: const Text('بلاک')))),
      ]));
  }
}

// 6. LIVE LOCATION
class LiveScreen extends StatelessWidget {
  const LiveScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('لائیو رائیڈ')),
      body: const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text('ڈرائیور لائیو لوکیشن پر آ رہا ہے...', style: TextStyle(fontSize: 18)),
        SizedBox(height: 10),
        Text('کرایہ: 500 | کمیشن: 50'),
      ])));
  }
}

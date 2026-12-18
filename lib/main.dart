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
// ===== PAYMENT + RECHARGE + 10% COMMISSION =====

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});
  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int wallet = 0; // ڈرائیور کا بیلنس
  int myEarning = 0; // تمہاری کمائی 10%
  String method = 'JazzCash';

  void recharge(int amount) {
    setState(() {
      wallet += amount;
    });
  }

  void rideComplete(int fare) {
    int commission = (fare * 10) ~/ 100; // 10% تمہارا
    int driverShare = fare - commission; // 90% ڈرائیور کا
    setState(() {
      wallet -= commission; // کمیشن بیلنس سے کٹے گا
      myEarning += commission;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('رائیڈ مکمل! کرایہ: $fare | تمہارا کمیشن: $commission | ڈرائیور کو: $driverShare')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ریچارج + پیمنٹ')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          Text('تمہارا بیلنس: $wallet روپے', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text('ایڈمن کی کمائی (10%): $myEarning روپے', style: const TextStyle(color: Colors.green)),
          const SizedBox(height: 20),
          DropdownButton<String>(value: method, isExpanded: true, items: ['JazzCash','Easypaisa','Bank Transfer'].map((m)=> DropdownMenuItem(value:m, child: Text(m))).toList(), onChanged:(v)=> setState(()=> method=v!)),
          const SizedBox(height: 10),
          ElevatedButton(onPressed: ()=> recharge(500), child: const Text('500 ریچارج کریں')),
          ElevatedButton(onPressed: ()=> recharge(1000), child: const Text('1000 ریچارج کریں')),
          ElevatedButton(onPressed: ()=> recharge(2000), child: const Text('2000 ریچارج کریں')),
          const SizedBox(height: 20),
          const Text('نوٹ: جب بیلنس 0 ہو گا تو رائیڈ نہیں ملے گی، پہلے ریچارج لازمی ہے'),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: (){
            if(wallet <= 0){
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('پہلے ریچارج کرو، بیلنس ختم ہے!')));
            } else {
              rideComplete(500); // مثال 500 کی رائیڈ
            }
          }, child: const Text('رائیڈ مکمل کریں - ٹیسٹ')),
        ]),
      ),
    );
  }
}
// ===== LIVE LOCATION =====
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

class LiveLocationScreen extends StatefulWidget {
  const LiveLocationScreen({super.key});
  @override
  State<LiveLocationScreen> createState() => _LiveLocationScreenState();
}

class _LiveLocationScreenState extends State<LiveLocationScreen> {
  GoogleMapController? mapController;
  LatLng driverPos = const LatLng(30.4788, 73.5412); // حاصل پور
  LatLng riderPos = const LatLng(30.4800, 73.5450);

  Future<void> getMyLocation() async {
    LocationPermission p = await Geolocator.requestPermission();
    Position pos = await Geolocator.getCurrentPosition();
    setState(() {
      driverPos = LatLng(pos.latitude, pos.longitude);
    });
    mapController?.animateCamera(CameraUpdate.newLatLng(driverPos));
  }

  @override
  void initState() {
    super.initState();
    getMyLocation();
    // ہر 5 سیکنڈ بعد لوکیشن اپڈیٹ ہو گی
    Stream.periodic(const Duration(seconds: 5)).listen((_) => getMyLocation());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('لائیو لوکیشن - ڈرائیور کہاں ہے؟')),
      body: Column(children: [
        Expanded(
          child: GoogleMap(
            initialCameraPosition: CameraPosition(target: driverPos, zoom: 15),
            myLocationEnabled: true,
            onMapCreated: (c) => mapController = c,
            markers: {
              Marker(markerId: const MarkerId('driver'), position: driverPos, infoWindow: const InfoWindow(title: 'ڈرائیور یہاں ہے')),
              Marker(markerId: const MarkerId('rider'), position: riderPos, infoWindow: const InfoWindow(title: 'سواری یہاں ہے')),
            },
          ),
        ),
        Container(
          padding: const EdgeInsets.all(16),
          child: const Text('ڈرائیور لائیو آ رہا ہے... 5 منٹ میں پہنچے گا', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: ElevatedButton(
            onPressed: getMyLocation,
            child: const Text('لوکیشن اپڈیٹ کریں'),
          ),
        ),
      ]),
    );
  }
}

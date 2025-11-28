import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // --- ส่วนที่แก้ไข: ปิดป้าย Debug ---
      debugShowCheckedModeBanner: false,
      // -------------------------------
      title: 'Student Assignment App',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const MainScreen(),
    );
  }
}

// --- ส่วนหน้าจอหลักที่เชื่อมทุกหน้าเข้าด้วยกัน ---
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // รายชื่อหน้าต่าง ๆ ที่เราจะสร้าง
  final List<Widget> _pages = [
    const CounterPage(), // ข้อ 1: Counter
    const LoginPage(), // ข้อ 2: Login
    const TabContentPage(), // ข้อ 3: 3 Tabs & Long Content
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // แสดงผลหน้าตาม Index ที่เลือก
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.add), label: 'Counter'),
          BottomNavigationBarItem(icon: Icon(Icons.login), label: 'Login'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Tabs'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        onTap: _onItemTapped,
      ),
    );
  }
}

// --- 1. หน้า Counter App ---
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("1. Counter App")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('กดปุ่มเพื่อนับจำนวน:', style: TextStyle(fontSize: 18)),
            Text('$_counter', style: Theme.of(context).textTheme.displayLarge),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _resetCounter,
                  child: const Text("Reset"),
                ),
                const SizedBox(width: 20),
                FloatingActionButton(
                  onPressed: _incrementCounter,
                  tooltip: 'Increment',
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// --- 2. หน้า Login ด้วย TextField ---
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("2. Login Page")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.account_circle, size: 80, color: Colors.blue),
            const SizedBox(height: 20),
            // TextField สำหรับ Username
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Username',
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 15),
            // TextField สำหรับ Password
            TextField(
              controller: _passwordController,
              obscureText: true, // ปิดบังตัวอักษร
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Password',
                prefixIcon: Icon(Icons.lock),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // ตัวอย่างการกดปุ่ม
                  print("Login: ${_usernameController.text}");
                },
                child: const Text(
                  "เข้าสู่ระบบ",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- 3. หน้า Tab ที่มีเนื้อหายาวกว่าจอ (ใช้ Column) ---
class TabContentPage extends StatelessWidget {
  const TabContentPage({super.key});

  @override
  Widget build(BuildContext context) {
    // ใช้ DefaultTabController เพื่อจัดการ Tab ทั้ง 3
    return DefaultTabController(
      length: 3, // จำนวนแท็บ
      child: Scaffold(
        appBar: AppBar(
          title: const Text("3. Long Content Tabs"),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: "หน้าแรก"),
              Tab(icon: Icon(Icons.article), text: "บทความ"),
              Tab(icon: Icon(Icons.settings), text: "ตั้งค่า"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            LongContentWidget(title: "เนื้อหาหน้าแรก", color: Colors.blue),
            LongContentWidget(title: "เนื้อหาบทความ", color: Colors.green),
            LongContentWidget(title: "เนื้อหาการตั้งค่า", color: Colors.orange),
          ],
        ),
      ),
    );
  }
}

// Widget ช่วยสร้างเนื้อหายาวๆ
class LongContentWidget extends StatelessWidget {
  final String title;
  final Color color;

  const LongContentWidget({
    super.key,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    // *สำคัญ* ต้องห่อ Column ด้วย SingleChildScrollView เพื่อให้เลื่อนหน้าจอได้
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            color: color.withOpacity(0.2),
            child: Text(
              title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          // วนลูปสร้าง Text จำนวนมากเพื่อให้ยาวกว่าหน้าจอ
          for (int i = 1; i <= 30; i++)
            ListTile(
              leading: CircleAvatar(
                backgroundColor: color,
                child: Text('$i', style: const TextStyle(color: Colors.white)),
              ),
              title: Text('รายการข้อมูลบรรทัดที่ $i'),
              subtitle: const Text('รายละเอียดเนื้อหาโดยใช้โครงสร้าง Column'),
            ),
          const SizedBox(height: 50),
          const Text("--- สิ้นสุดเนื้อหา ---"),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}


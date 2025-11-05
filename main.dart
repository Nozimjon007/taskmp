import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// This widget is the root of your application.
class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: HomePage(
        isDark: isDark,
        onToggleTheme: () => setState(() => isDark = !isDark),
      ),
    );
  }
}

// ✅ Task 2: Custom Stateless Widget
class CustomTitle extends StatelessWidget {
  final String text;
  final Color color;

  const CustomTitle({
    super.key,
    required this.text,
    this.color = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: color,
      ),
    );
  }
}

// ✅ Task 3: Custom Stateful Counter Widget
class CustomCounter extends StatefulWidget {
  @override
  State<CustomCounter> createState() => _CustomCounterState();
}

class _CustomCounterState extends State<CustomCounter> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
            icon: Icon(Icons.remove), onPressed: () => setState(() => count--)),
        Text(count.toString(), style: TextStyle(fontSize: 24)),
        IconButton(
            icon: Icon(Icons.add), onPressed: () => setState(() => count++)),
      ],
    );
  }
}

// ✅ Task 6: Explicit Animation w/ Flutter Logo
class MovingLogo extends StatefulWidget {
  @override
  _MovingLogoState createState() => _MovingLogoState();
}

class _MovingLogoState extends State<MovingLogo>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> moveAnimation;

  @override
  void initState() {
    super.initState();
    controller =
        AnimationController(vsync: this, duration: Duration(seconds: 2));
    moveAnimation = Tween<double>(begin: 0, end: 200).animate(controller);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: () => controller.forward(from: 0),
          child: Text("Run Animation"),
        ),
        AnimatedBuilder(
          animation: controller,
          builder: (_, __) => Container(
            margin: EdgeInsets.only(left: moveAnimation.value),
            child: FlutterLogo(size: 50),
          ),
        ),
      ],
    );
  }
}

// ✅ Task 9: AnimatedList
class AnimatedListWidget extends StatefulWidget {
  @override
  State<AnimatedListWidget> createState() => _AnimatedListWidgetState();
}

class _AnimatedListWidgetState extends State<AnimatedListWidget> {
  final List<int> items = [];
  final GlobalKey<AnimatedListState> listKey = GlobalKey();

  void addItem() {
    final index = items.length;
    items.add(index);
    listKey.currentState?.insertItem(index);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(onPressed: addItem, child: Text("Add Item")),
        SizedBox(
          height: 120,
          child: AnimatedList(
            key: listKey,
            initialItemCount: items.length,
            itemBuilder: (_, i, animation) {
              return SizeTransition(
                sizeFactor: animation,
                child: ListTile(title: Text("Item ${items[i]}")),
              );
            },
          ),
        ),
      ],
    );
  }
}

// 🏠 ✅ Task 1,4,5,7,10 Combined Home UI
class HomePage extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  HomePage({required this.isDark, required this.onToggleTheme});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Color bgColor = Colors.white;
  bool tapped = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: CustomTitle(text: "MP Lab Project", color: Colors.purple),
        actions: [
          Switch(
              value: widget.isDark, onChanged: (_) => widget.onToggleTheme()),
        ],
      ),
      body: GestureDetector(
        onTap: () => setState(() => bgColor = Colors.yellow),
        onDoubleTap: () => setState(() => bgColor = Colors.green),
        onLongPress: () => setState(() => bgColor = Colors.red),
        child: Container(
          width: double.infinity,
          color: bgColor,
          padding: EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                CustomTitle(text: "Welcome"),
                CustomCounter(),
                SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: List.generate(
                    4,
                    (index) => Container(
                      height: 60,
                      width: 60,
                      color: Colors.primaries[index],
                    ),
                  ),
                ),
                SizedBox(height: 16),
                GestureDetector(
                  onTap: () => setState(() => tapped = !tapped),
                  child: AnimatedContainer(
                    duration: Duration(seconds: 1),
                    width: tapped ? 120 : 60,
                    height: tapped ? 120 : 60,
                    decoration: BoxDecoration(
                      color: tapped ? Colors.blue : Colors.orange,
                      borderRadius: BorderRadius.circular(tapped ? 30 : 0),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                MovingLogo(),
                AnimatedListWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

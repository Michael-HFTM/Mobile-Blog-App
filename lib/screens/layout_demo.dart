import 'package:flutter/material.dart';

class LayoutDemo extends StatefulWidget {
  const LayoutDemo({super.key});

  @override
  State<StatefulWidget> createState() => _LayoutDemoState();
}

class _LayoutDemoState extends State<LayoutDemo> {
  bool scrollable = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Layout-Widgets")),
      // Die ganze Seite ist selbst eine ListView: vertikales Scrolling
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Section(
            title: "Container",
            child: Center(
              child: SizedBox(
                width: 200,
                height: 100,
                child: DecoratedContainer(),
              ),
            ),
          ),

          Section(
            title: "Padding",
            child: Row(
              children: [
                ColoredBox(
                  color: Colors.orange,
                  child: const Text("ohne Padding"),
                ),
                const SizedBox(width: 16.0),
                ColoredBox(
                  color: Colors.orange,
                  child: const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text("mit Padding"),
                  ),
                ),
              ],
            ),
          ),

          const Section(
            title: "Row (horizontal)",
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Box(Colors.red), Box(Colors.green), Box(Colors.blue)],
            ),
          ),

          const Section(
            title: "Column (vertikal)",
            child: Column(
              children: [Box(Colors.red), Box(Colors.green), Box(Colors.blue)],
            ),
          ),

          Section(
            title: "Expanded (flex 1 : 2)",
            child: Row(
              children: [
                Expanded(child: Container(height: 50, color: Colors.green)),
                Expanded(
                  flex: 2,
                  child: Container(height: 50, color: Colors.blue),
                ),
              ],
            ),
          ),

          Section(
            title: "Stack (übereinander)",
            child: Center(
              child: SizedBox(
                width: 200,
                height: 120,
                child: Stack(
                  children: [
                    Container(color: Colors.blueGrey),
                    const Center(
                      child: Text(
                        "Bild",
                        style: TextStyle(color: Colors.white, fontSize: 24),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          "NEU",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Section(
            title: "Horizontales Scrolling",
            child: SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 20,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Chip(label: Text("Kategorie ${index + 1}")),
                ),
              ),
            ),
          ),

          Section(
            title: "Column vs. SingleChildScrollView",
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text("Scrollbar machen"),
                  value: scrollable,
                  onChanged: (value) => setState(() => scrollable = value),
                ),
                Container(
                  height: 150,
                  decoration: BoxDecoration(border: Border.all()),
                  // Ohne Scrolling: gelb-schwarzer Overflow-Streifen
                  child: scrollable
                      ? SingleChildScrollView(child: _manyLines())
                      : _manyLines(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _manyLines() => Column(
    children: List.generate(
      10,
      (index) => ListTile(title: Text("Zeile ${index + 1}")),
    ),
  );
}

class Section extends StatelessWidget {
  const Section({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(height: 12.0),
            child,
          ],
        ),
      ),
    );
  }
}

class DecoratedContainer extends StatelessWidget {
  const DecoratedContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Colors.purple, Colors.blue]),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(blurRadius: 16, color: Colors.black26)],
      ),
      child: const Text("Container", style: TextStyle(color: Colors.white)),
    );
  }
}

class Box extends StatelessWidget {
  const Box(this.color, {super.key});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(width: 50, height: 50, color: color);
  }
}

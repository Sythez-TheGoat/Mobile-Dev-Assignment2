import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pattama World',
      theme: ThemeData(
        fontFamily: 'maa',   // <-- add this line
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 107, 156, 146),
        ),
      ),
      home: const MyHomePage(title: 'Pattama Shop'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Controllers read what the user types
  var price = TextEditingController();
  var amount = TextEditingController();
  var change = TextEditingController(); // money received from the customer

  double _total = 0;
  double _change = 0;

  @override
  void dispose() {
    price.dispose();
    amount.dispose();
    change.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          shopNameText(),
          const SizedBox(height: 20),   
          showImage(),
          const SizedBox(height: 20),   
          priceTextField(),
          amountTextField(),
          calculateButton(),
          showTotalText(),
          const SizedBox(height: 20),   
          receiveMoneyTextField(),
          changeCalculateButton(),
          showChangeText(),
        ],
      ),
    );
  }

  // ---------- Price ----------
  Widget priceTextField() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: price,
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          labelText: "price per item",
        ),
        keyboardType: TextInputType.number,
        inputFormatters: <TextInputFormatter>[
          FilteringTextInputFormatter.digitsOnly,
        ],
      ),
    );
  }

  Widget amountTextField() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: amount,
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          labelText: "amount of items",
        ),
        keyboardType: TextInputType.number,
        inputFormatters: <TextInputFormatter>[
          FilteringTextInputFormatter.digitsOnly,
        ],
      ),
    );
  }

  // ---------- Total ----------
  Widget calculateButton() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
        onPressed: () {
          if (price.text.isNotEmpty && amount.text.isNotEmpty) {
            setState(() {
              _total = double.parse(price.text) * double.parse(amount.text);
            });
          }
        },
        child: const Text("Calculate Total"),
      ),
    );
  }

  Widget showTotalText() {
    return Text("total : $_total Baht");
  }

  Widget receiveMoneyTextField() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: change,
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          labelText: "get money",
        ),
        keyboardType: TextInputType.number,
        inputFormatters: <TextInputFormatter>[
          FilteringTextInputFormatter.digitsOnly,
        ],
      ),
    );
  }

  Widget changeCalculateButton() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
        onPressed: () {
          if (change.text.isEmpty) return;

          double money = double.parse(change.text);
          if (money < _total) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("money is not enough")),
            );
          } else {
            setState(() {
              _change = money - _total;
            });
          }
        },
        child: const Text("Calculate Change"),
      ),
    );
  }

  Widget showChangeText() {
    return Text("Change : $_change Baht");
  }

  Widget shopNameText() {
  return const Center(
    child: Text(
      "Pattama Shop",
      style: TextStyle(
        fontWeight: FontWeight.bold,   // bold
        fontStyle: FontStyle.italic,   // italic
        fontSize: 32,                  // bigger (default is about 14)
        color: Colors.blue,            // blue color
      ),
    ),
  );
}

Widget showImage() {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Image.asset(
      'assets/images/lisa.png',
      width: 150,
      height: 150,
    ),
  );
}
}
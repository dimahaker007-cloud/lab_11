import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'Provider.dart';
void main() => runApp(
    ChangeNotifierProvider(create: (_) => CounterProvider(), child: MyApp())
);

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Consumer<CounterProvider>(
        builder: (context, provider, child) {
          return Center(
            child: Column(
              children: <Widget>[
              Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: Color.fromRGBO(provider.red_color.toInt(), provider.green_color.toInt(), provider.blue_color.toInt(), 1),

              ),
              ),

                SizedBox(height: 20),
                
                Text(
                  'Green: ${provider.green_color.toInt()}',
                  style: TextStyle(fontSize: 18),
                ),
                Slider(
                  value: provider.green_color.toDouble(),
                  max: 255,
                  min: 0,
                  onChanged: (newValue) {
                    provider.updateGreen(newValue);
                  },
                ),

                Text(
                  'Blue: ${provider.blue_color.toInt()}',
                  style: TextStyle(fontSize: 18),
                ),
                Slider(
                  value: provider.blue_color,
                  max: 255,
                  min: 0,
                  onChanged: (newValue) {
                    provider.updateBlue(newValue);
                  },
                ),

                Text(
                  'Red: ${provider.red_color.toInt()}',
                  style: TextStyle(fontSize: 18),
                ),
                Slider(
                  value: provider.red_color.toDouble(),
                  max: 255,
                  min: 0,
                  onChanged: (newValue) {
                    provider.updateRed(newValue);
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
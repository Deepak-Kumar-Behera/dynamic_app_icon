import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dynamic App Icon Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  void _changeIcon(String iconName) async {
    const platform = MethodChannel('dynamic_icon');
    var resp = await platform.invokeMethod(
      'changeIcon',
      iconName,
    );
    print('Response from native: $resp');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: ListView(
          padding: EdgeInsets.all(16),
          children: <Widget>[
            SizedBox(height: 40),
            Text(
              'Tap an icon to change the app icon:',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 40),
            Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: [
                _button('IconDefault', 'assets/flutter.png'),
                _button('IconAlter', 'assets/alter.jpeg'),
                _button("IconButterfly", 'assets/butterfly.png'),
                _button('IconClassic', 'assets/classic.png'),
                _button('IconColor', 'assets/color.png'),
                _button('IconGradient', 'assets/gradient.png'),
                _button('IconNature', 'assets/nature.png'),
                _button('IconWater', 'assets/water.png'),  
               
              ],
            ),
            SizedBox(height: 450),
            Text(
              "Technical Issue Summary – Flutter Dynamic App Icon (Android)\n\nIn a Flutter Android application, dynamic app icon switching is implemented using `activity-alias` entries in AndroidManifest.xml. Each alias represents a launcher icon that is enabled or disabled at runtime using PackageManager.setComponentEnabledSetting().\n\nProblem:\nWhen configuring launcher activities, a conflict occurs between Flutter’s launch requirements and Android’s launcher behavior.\n\n- If both MainActivity and activity-alias entries declare android.intent.action.MAIN + android.intent.category.LAUNCHER, Android treats them as separate launcher entry points, resulting in multiple app icons appearing on the device launcher.\n\n- If only activity-alias entries declare the launcher intent and MainActivity does not, Flutter tooling (flutter run / flutter build) fails with the error: \"package identifier or launch activity not found\".\n\nRoot Cause:\nFlutter requires MainActivity itself to be a launcher activity for build and run detection. Flutter does not fully support resolving the launch activity via activity-alias, while Android requires activity-alias to have launcher intent filters for dynamic icon switching.\n\nConclusion:\nThere is no single AndroidManifest configuration that simultaneously:\n1) Shows only one launcher icon at a time\n2) Allows dynamic app icon switching\n3) Satisfies Flutter’s launcher activity detection\n\nThis is a structural limitation of Flutter + Android launcher handling, not a runtime code issue.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
      // This trailing comma makes auto-formatting nicer for build methods.
    );
  }

  InkWell _button(String iconName, String assetPath) {
    return InkWell(
                onTap: () => _changeIcon(iconName),
                child: Image.asset(
                  assetPath,
                  width: 100,
                  height: 100,
                ),
              );
  }
}

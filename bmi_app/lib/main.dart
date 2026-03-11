import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: MyHomePage());
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var wtController = TextEditingController();
  var ftController = TextEditingController();
  var inchController = TextEditingController();
  var result = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('yourBMi'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: Container(
          width: 300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'BMI',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 21),

              TextField(
                controller: wtController,
                decoration: InputDecoration(
                  labelText: 'Enter Your Weight in KG',
                  prefix: Icon(Icons.line_weight),
                ),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 10),
              TextField(
                controller: ftController,
                decoration: InputDecoration(
                  labelText: 'Enter Your height in Fit',
                  prefix: Icon(Icons.height),
                ),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 10),
              TextField(
                controller: inchController,
                decoration: InputDecoration(
                  labelText: 'Enter Your height in inch',
                  prefix: Icon(Icons.height),
                ),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 25),
              ElevatedButton(
                onPressed: () {
                  var wt = wtController.text.toString();
                  var ft = ftController.text.toString();
                  var inch = inchController.text.toString();

                  if (wt != "" && ft != "" && inch != "") {
                    var iWt = int.parse(wt);
                    var iFt = int.parse(ft);
                    var iinch = int.parse(inch);

                    var tinch = (iFt * 12) + iinch;
                    var tcm = tinch * 2.54;
                    var tM = tcm / 100;

                    var bmi = iWt / (tM * tM);

                    result = "Your BMi is : ${bmi.toStringAsFixed(2)}";
                    setState(() {});
                  } else {
                    setState(() {
                      result = "Please Fill All the required blanks!";
                    });
                  }
                },

                child: Text(
                  'Calculate',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 17),
              Text(result, style: TextStyle(fontSize: 19)),
            ],
          ),
        ),
      ),
    );
  }
}

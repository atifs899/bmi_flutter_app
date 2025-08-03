import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:  MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget{
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var weightController = TextEditingController();
  var ftController = TextEditingController();
  var inController = TextEditingController();
  var result = '';
  var bmi;
  var bgcolor = Colors.white;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: bgcolor,
        child: Center(
          child: Container(
            width: 300,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Let's Examine Your Health",
                    style: TextStyle(fontSize: 21,fontWeight:FontWeight.bold),),
                TextField(
                  keyboardType: TextInputType.number,
                  maxLines: 1,
                  maxLength: 3,
                  controller:weightController,
                  decoration: InputDecoration(
                    label: Text('Enter Your Weight ',style: TextStyle(fontSize: 18),),
                    suffix: Text('KG',style: TextStyle(fontSize: 16,),)

                  ),
                ),
              Text('Enter Your Height',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),

                  TextField(
                        keyboardType: TextInputType.number,
                        maxLines: 1,
                        maxLength: 3,
                        controller:ftController,
                        decoration: InputDecoration(
                            label: Text('FEET ',style: TextStyle(fontSize: 18,),),
                            suffix: Text('FEET',style: TextStyle(fontSize: 16),)

                        ),
                      ),
                        TextField(
                          keyboardType: TextInputType.number,
                          maxLines: 1,
                          maxLength: 3,
                          controller:inController,
                          decoration: InputDecoration(
                              label: Text('INCH ',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                              suffix: Text('INCH',style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),)

                          ),
                        ),
                  Center(child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white
                      ),
                      onPressed: (){
                    var weight = double.parse(weightController.text);
                    var ft = double.parse(ftController.text);
                    var inch = double.parse(inController.text);

                    if(weight!=null && ft!=null && inch!=null){
                     // result="BMI =${(weight/(ft*12+inch)*703).toStringAsFixed(2)}"
                      var totalInch = (ft*12)+inch;
                      var totalCm = totalInch*2.54;
                      var totalM = totalCm/100;
                       bmi = weight/(totalM*totalM);

                    }
                    else {
                      result="Invalid Input";

                    }
                    if(bmi<18.5){
                      result="Underweight";
                      bgcolor=Colors.yellow;
                    }
                    else if(bmi>=18.5 && bmi<25){
                      result="Normal";
                      bgcolor=Colors.green;
                    }
                    else if(bmi>=25 && bmi<30){
                      result="Overweight";
                      bgcolor=Colors.orange;
                    }
                    else{
                      result="Obese";
                    bgcolor=Colors.red;
                    }
                            setState(() {});
                  }, child: Text('Calculate',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),))),
                  Text(
                    bmi == null
                        ? ""
                        : "You are $result and your BMI is ${bmi.toStringAsFixed(2)}",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
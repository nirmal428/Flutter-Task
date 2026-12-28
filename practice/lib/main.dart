
import 'package:material_ui/material_ui.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: "Myapp",
      
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.blue
      ),
      home: const MyWidget(),
    );
  }  
}

class MyWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title:const Text('MyApp' , style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.red,
            fontSize:25
          ),),
          centerTitle: true,
        ),
        body: const Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Text("Welcome"),
              Text("data"),
            ],
          ),
        )  
      );
  }
}
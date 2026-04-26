import 'package:flutter/material.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';

class TestDisposed extends StatefulWidget {
  const TestDisposed({super.key});
  static final String keytestdisposed = '/test_disposed';

  @override
  State<TestDisposed> createState() => _TestDisposedState();
}

class _TestDisposedState extends State<TestDisposed> {
  bool isfinished = true;
  List<int> thenum=[1, 2, 3, 4, 5];
  int? shownumber;
  void viewNumbers(){
    int counter=0;
    Future.doWhile(()async{
     await Future.delayed(Duration(seconds: 1));
     if(!isfinished){
        return false;
     }
     setState(() {
         if(counter>thenum.length-1)
         counter=0;
           
         
        shownumber=thenum[counter];
        counter++;
        

     });
     return true;
    });
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    viewNumbers();
  }
  @override
  void dispose() {
    // TODO: implement dispose
    isfinished=false;
    
    super.dispose();
  }  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Test Disposed'), centerTitle: true),
      body: Center(
        child: CircleAvatar(radius: 70, 
          child: Text('${shownumber.toString()}'),),
      ),
    );
  }
}

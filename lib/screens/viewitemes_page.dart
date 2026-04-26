import 'package:flutter/material.dart';
import 'package:local_market/widgets/seller_item.dart';
class ViewitemesPage extends StatefulWidget {
   ViewitemesPage({super.key});
   static final String keyviewitemespage = '/viewitemespage';

  @override
  State<ViewitemesPage> createState() => _ViewitemesPageState();
}

class _ViewitemesPageState extends State<ViewitemesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('View Items'),centerTitle: true,
    ),
    body:ListView(children: [
      sellerItem('Product Name', 'images/market2.png'),
    ],),
    ) ;
  }
}
import 'package:flutter/material.dart';
Widget sellerItem(String name, String imageurl){
  String? name;
  String? imageurl;
  return Padding(
        padding: const EdgeInsets.all(8.0),
        child: SizedBox(width: double.infinity, height: 200.0,
          child: Card(clipBehavior: Clip.antiAlias,
            borderOnForeground: true,
            elevation: 20, shadowColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 5),
              child: Column(
                children: [
                  Row(
                    children: [
                      Image.asset(
                        imageurl!,
                        width: 130,
                        height: 130,
                      ),
          
                      Spacer(),
                      Column(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(maxLines: 1, 'Product Name'),
                          Text(maxLines: 1, 'Product Price'),
                          Text(
                            maxLines: 2,
                            name!,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Spacer(),
                      IconButton(onPressed:(){}, icon:Icon(Icons.edit,color:  Colors.green,)),
                      Spacer(),
                      IconButton(onPressed:(){}, icon:Icon(Icons.delete,color:  Colors.red,)),
                      Spacer(),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
}

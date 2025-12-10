import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hungry_app/features/cart/widgets/cart_items.dart';
import 'package:hungry_app/features/checkout/view/checkout_view.dart';
import 'package:hungry_app/shared/custom_button.dart';
import 'package:hungry_app/shared/custom_text.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});
 

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  final int itemCount=4;
  late List<int> quantities;

@override
  void initState() {
    quantities=List.generate(itemCount, (_)=>1);
    super.initState();
  }

   void onAdd(int index){
     setState(() {
        quantities[index]++;
     });
   }
   void onMin(int index){
     setState(() {
        if(quantities[index]>1){
          quantities[index]--;
        }
     });
   }
   void onRemove(int index){
    setState(() {
        if(quantities[index]>1){
          quantities[index]--;
        }
    });
   }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        backgroundColor: Colors.white,
        scrolledUnderElevation:0
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: ListView.builder(
          padding: EdgeInsets.only(bottom: 120, top: 16),
          itemCount: itemCount,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: CartItems(
                image: "assets/test/test.png",
                text: "Hamburger ",
                desc: "Veggie Burger ",
                number: quantities[index],
                onAdd: (){
                  onAdd(index);
                },
                onMin: (){
                  onMin(index);
                },
                onRemove: (){
                  onRemove(index);
                },
              ),
            );
          },
        ),
      ),

      bottomSheet: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30)
          ),
       boxShadow: [
        BoxShadow(
          blurRadius: 20,
          offset: Offset(0, 0),
          color: Colors.grey.shade800
        )
       ]
        ),
        padding: EdgeInsets.all(20),
        width: double.infinity,
        height: 100,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(text: "Total", size: 16),
                CustomText(text: "\$12.00", size: 24),
              ],
            ),

            CustomButton(text: "Checkout",onTap: () {
           Navigator.push(context, MaterialPageRoute(builder: (_){
            return CheckoutView();
           }));


            }),
          ],
        ),
      ),
    );
  }
}

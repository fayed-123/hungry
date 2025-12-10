import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry_app/core/constants/app_color.dart';
import 'package:hungry_app/features/checkout/widgets/order_details_widget.dart';
import 'package:hungry_app/shared/custom_button.dart';
import 'package:hungry_app/shared/custom_text.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  String seletedMehtod = 'Cash';
  bool selectedCheckBox = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation:0,
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back, color: Colors.black),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
          
            children: [
              CustomText(
                text: "Order Summary",
                size: 20,
                fontWeight: FontWeight.w500,
              ),
              Gap(10),
              OrderDetailsWidget(
                order: "19.5",
                taxex: "2.5",
                fees: "4.1",
                total: "100",
              ),
              Gap(80),
              CustomText(
                text: "Payment methods",
                size: 20,
                fontWeight: FontWeight.w500,
              ),
              Gap(15),
          
              Gap(15),
              ListTile(
                contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                title: CustomText(text: "Cash on Delivery", color: Colors.white),
                tileColor: Color(0xff3C2F2F),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                leading: Image.asset("assets/icons/cash.png", width: 50),
                trailing: Radio<String>(
                  activeColor: Colors.white,
                  value: "Cash",
                  groupValue: seletedMehtod,
                  onChanged: (v) {
                    setState(() => seletedMehtod = v!);
                  },
                ),
                onTap: () => setState(() => seletedMehtod = "Cash"),
              ),
              Gap(10),
              ListTile(
                contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 16),
                title: CustomText(text: "Debit card", color: Colors.white),
                subtitle: CustomText(text: "**** **** 1235", color: Colors.white),
                tileColor: Colors.blue.shade900,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                leading: Image.asset(
                  "assets/icons/visa-removebg-preview.png",
                  width: 50,
                ),
                trailing: Radio<String>(
                  activeColor: Colors.white,
                  value: "Visa",
                  groupValue: seletedMehtod,
                  onChanged: (v) {
                    setState(() => seletedMehtod = v!);
                  },
                ),
                onTap: () => setState(() => seletedMehtod = "Visa"),
              ),
              Gap(5),
              Row(
                children: [
                  Checkbox(
                    activeColor: Color(0xffEF2A39),
                    value: selectedCheckBox,
                    onChanged: (v) {
                      setState(() {
                        selectedCheckBox = v!;
                      });
                    },
                  ),
                  CustomText(text: "Save card details for future payments"),
                  
                ],
              ),
            ],
          ),
        ),
      ),
      bottomSheet: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(30),
            topLeft: Radius.circular(30),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade800,
              blurRadius: 10,
              offset: Offset(0, 0),
            ),
          ],
        ),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        width: double.infinity,
        height: 120,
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

            CustomButton(
              text: "Pay Now",
              onTap: () {
                showDialog(context: context, builder:(_){
                  return Dialog(
                    backgroundColor: Colors.transparent,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0 ,vertical: 230),
                      child: Container(
                        width: 300,
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                           color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                             color: Colors.grey.shade800,
                             blurRadius: 15,
                             offset: Offset(0, 0)
                              
                            )
                          ]
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 40,
                              backgroundColor: AppColors.primary,
                              child: Icon(CupertinoIcons.check_mark , 
                              color: Colors.white,
                              size: 20,
                              ),
                            ),
                            Gap(10),

                            CustomText(text: "Success!" , fontWeight: FontWeight.bold,size: 25,color: AppColors.primary,),
                            CustomText(text: "Your payment was successful.\nA receipt for this purchase has\n been sent to your email.",
                            color: Colors.grey.shade400,
                            size: 12,
                            ),
                            Gap(20),
                            CustomButton(text: "Close", width: 200, onTap: () => Navigator.pop(context),)
                          ],
                        ),
                      ),
                    ),

                  );

                });
              
              },
            ),



          ],
          
        ),
      
      ),
      
    );
  }
}

Widget checkoutWidget(title, price, isBold, isSmall) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      CustomText(
        text: title,
        fontWeight: isBold ? FontWeight.bold : FontWeight.w400,
        size: isSmall ? 13 : 15,
        color: isBold ? Colors.black : Colors.grey.shade600,
      ),
      CustomText(
        text: price,
        fontWeight: isBold ? FontWeight.bold : FontWeight.w400,
        size: isSmall ? 13 : 15,
        color: isBold ? Colors.black : Colors.grey.shade600,
      ),
    ],
  );
}

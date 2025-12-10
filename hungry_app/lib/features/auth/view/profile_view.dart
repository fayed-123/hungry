import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:hungry_app/core/constants/app_color.dart';
import 'package:hungry_app/core/network/api_error.dart';
import 'package:hungry_app/features/auth/data/auth_repo.dart';
import 'package:hungry_app/features/auth/data/user_model.dart';
import 'package:hungry_app/features/auth/view/login_view.dart';
import 'package:hungry_app/features/auth/widgets/custom_user_textfeild.dart';
import 'package:hungry_app/shared/custom_button.dart';
import 'package:hungry_app/shared/custom_text.dart';
import 'package:image_picker/image_picker.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfileView extends StatefulWidget {
  ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _address = TextEditingController();
  final TextEditingController _visa = TextEditingController();

  AuthRepo authRepo = AuthRepo();
  UserModel? userModel;
  String? selectedImage;
  bool isLoading = false;

  Future<void> getProfileData() async {
    try {
      final user = await authRepo.getProfileData();
      setState(() {
        userModel = user;
      });
    } catch (e) {
      String errMsg = "Error in Profile Data";
      if (e is ApiError) {
        errMsg = e.message;
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(errMsg)));
    }
  }

  Future<void> updateProfileDate() async {
    try {
      setState(() {
        isLoading = true;
      });
      final user = await authRepo.updateProfileDate(
        name: _name.text.trim(),
        email: _email.text.trim(),
        address: _address.text.trim(),
        visa: _visa.text.trim(),
        imagepath: selectedImage,
      );
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Profile updated successfully")));
      setState(() {
        userModel = user;
      });
      await getProfileData();
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      String errMsg = "Fail to update profile";
      if (e is ApiError) {
        errMsg = e.message;
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(errMsg)));
    }
  }
 

  Future<void>logout()async{
    await authRepo.logout();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginView()),
    );
  }


  Future<void> pickimage() async {
    final pickimage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickimage != null) {
      setState(() {
        selectedImage = pickimage.path;
      });
    }
  }

  @override
  void initState() {
    getProfileData().then((value) {
      _name.text = userModel?.name.toString() ?? 'Mohamed';
      _email.text = userModel?.email.toString() ?? 'mfayed646@gmail.com';
      print(userModel?.address.toString());
      _address.text = userModel?.address == null
          ? "55Dubai, UAE"
          : userModel!.address!;
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () {
        return getProfileData();
      },
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          backgroundColor: AppColors.primary,
          appBar: AppBar(
            backgroundColor: AppColors.primary,
            scrolledUnderElevation: 0,
            leading: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Icon(Icons.arrow_back, color: Colors.white),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: SvgPicture.asset(
                  "assets/icons/settings.svg",
                  color: Colors.white,
                ),
              ),
            ],
          ),

          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: SingleChildScrollView(
              child: Skeletonizer(
                enabled: userModel == null,
                child: Column(
                  children: [
                    Center(
                      child: Container(
                        height: 120,
                        width: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(width: 5, color: Colors.white),
                          color: Colors.grey.shade100,
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: selectedImage != null
                            ? Image.file(
                                File(selectedImage!),
                                fit: BoxFit.cover,
                              )
                            : (userModel?.image != null &&
                                  userModel!.image!.isNotEmpty)
                            ? Image.network(
                                userModel!.image!,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, builder) =>
                                    Icon(Icons.person),
                              )
                            : Icon(Icons.person, size: 80),
                      ),
                    ),

                    Gap(10),
                    CustomButton(
                      onTap: pickimage,
                      width: 150,
                      radis: 50,
                      text: 'Upload image',
                      color: Colors.black,
                    ),
                    Gap(30),
                    CustomUserTextfeild(controller: _name, text: "Name"),
                    Gap(25),
                    CustomUserTextfeild(controller: _email, text: "Emai"),
                    Gap(25),
                    CustomUserTextfeild(controller: _address, text: "Address"),
                    Gap(20),
                    Divider(),
                    Gap(10),
                    userModel?.visa == null
                        ? CustomUserTextfeild(
                            controller: _visa,
                            textInputType: TextInputType.number,
                            text: "Add Debit Card",
                          )
                        : ListTile(
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 16,
                            ),
                            title: CustomText(
                              text: "Debit card",
                              color: Colors.black,
                            ),
                            subtitle: CustomText(
                              text: userModel?.visa ?? "**** **** **** 1234",
                              color: Colors.black,
                            ),
                            tileColor: Color(0xffF3F4F6),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            leading: Image.asset(
                              "assets/icons/visaprofile.png",
                              width: 50,
                            ),
                            trailing: CustomText(
                              text: "Default",
                              color: Colors.black,
                            ),
                          ),

                    Gap(400),
                  ],
                ),
              ),
            ),
          ),

          bottomSheet: Container(
            height: 70,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.grey.shade800, blurRadius: 20),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child:isLoading 
                    ? CupertinoActivityIndicator(color: Colors.white,) 
                    : GestureDetector(
                      onTap: updateProfileDate,
                      child: Row(
                        children: [
                          CustomText(
                            text: "Edit Profile",
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),

                          Gap(5),
                          Icon(CupertinoIcons.pencil, color: Colors.white),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: AppColors.primary),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap:logout,
                          child: CustomText(
                            text: "Logout",
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        Gap(5),
                        Icon(Icons.logout, color: AppColors.primary),
                      ],
                    ),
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

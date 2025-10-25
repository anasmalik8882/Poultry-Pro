import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:io';

class ProfileController extends GetxController {
  final user = FirebaseAuth.instance.currentUser;
  String email = '';
  final ImagePicker _picker = ImagePicker();
  RxString profileImagePath = ''.obs;
  RxString profileImageUrl = ''.obs;
  RxString profileName = ''.obs;

  @override
  void onInit() {
    super.onInit();
    if (user != null) {
      email = user!.email!;
      fetchProfileImage();
    }
    fetchProfileName();
  }

  // Fetch Image URL from Firestore
  Future<void> fetchProfileImage() async {
    try {
      DocumentSnapshot doc =
          await FirebaseFirestore.instance.collection('Users').doc(email).get();

      if (doc.exists && doc['image'] != null) {
        profileImageUrl.value = doc['image'];
      }
    } catch (e) {
          //
    }
  }

  // Fetch Image URL from Firestore
  Future fetchProfileName() async {
    await FirebaseFirestore.instance
        .collection('Users')
        .doc(email)
        .get()
        .then((value) {
      if (value.exists) {
        profileName.value = value['name'];
      }
    });
  }

  // Image Picker
  Future<void> pickImage({bool shouldUpload = false}) async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      cropImage(pickedFile.path, shouldUpload);
    }
  }

  // Image Cropper
  Future<void> cropImage(String filePath, shouldUpload) async {
    final croppedFile = await ImageCropper().cropImage(
      sourcePath: filePath,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: Colors.blue,
          toolbarWidgetColor: Colors.white,
          lockAspectRatio: true,
          cropStyle: CropStyle.circle,
          aspectRatioPresets: [CropAspectRatioPreset.square],
        ),
        IOSUiSettings(
          title: 'Crop Image',
        ),
      ],
    );

    if (croppedFile != null) {
      profileImagePath.value = croppedFile.path;
      if (shouldUpload) {
        uploadImage(email);
      }
    }
  }

  setUser(userEmail, {bool? isEmployee, String? name}) {
    FirebaseFirestore.instance
        .collection('Users')
        .doc(userEmail)
        .set({'email': userEmail, 'name': name, 'isEmployee': isEmployee}).then(
            (value) {
      fetchProfileImage();
    });
  }

  //Upload the Image to Firebase Storage
  Future<void> uploadImage(userEmail, {bool isSingUp = false}) async {
    try {
      File file = File(profileImagePath.value);

      // Upload image to Firebase Storage
      UploadTask uploadTask = FirebaseStorage.instance
          .ref('Profile Pics')
          .child(userEmail)
          .putFile(file);

      // Get the Download URL
      TaskSnapshot taskSnapshot = await uploadTask;
      String? url;
      try {
        url = await taskSnapshot.ref.getDownloadURL();
      } catch (e) {
        debugPrint(e.toString());
      }

      // Store Image URL to Firestore Database
      if (isSingUp) {
        FirebaseFirestore.instance.collection('Users').doc(userEmail).set({
          'image': url,
        }).then((value) {
          fetchProfileImage();
        });
      } else {
        FirebaseFirestore.instance
            .collection('Users')
            .doc(userEmail)
            .set({'email': userEmail, 'image': url}).then((value) {
          fetchProfileImage();
        });
      }
    } catch (e) {
      //
    }
  }
}

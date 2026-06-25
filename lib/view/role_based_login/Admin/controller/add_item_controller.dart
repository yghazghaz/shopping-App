import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shopping_app_new/view/role_based_login/Admin/model/add_item_model.dart';

final addItemProvider = StateNotifierProvider<AddItemNotifier, AddItemState>((
  ref,
) {
  return AddItemNotifier();
});

class AddItemNotifier extends StateNotifier<AddItemState> {
  AddItemNotifier() : super(AddItemState()) {
    fetchCategory();
  }

  final CollectionReference items = FirebaseFirestore.instance.collection(
    "items",
  );

  final CollectionReference categories = FirebaseFirestore.instance.collection(
    "categories",
  );

  void pickImage() async {
    try {
      final pickedImage = await ImagePicker().pickImage(
        source: ImageSource.gallery,
      );
      if (pickedImage != null) {
        state = state.copyWith(imagePath: pickedImage.path);
      }
    } catch (e) {
      throw Exception("Erorr saving photo$e");

      // TODO
    }
  }

  void setSelectedCategory(String? category) {
    state = state.copyWith(selectedCategory: category);
  }

  void addSize(String size) {
    state = state.copyWith(size: [...state.size, size]);
  }

  removeSize(String size) {
    state = state.copyWith(size: state.size.where((s) => s != size).toList());
  }

  void addColor(String color) {
    state = state.copyWith(colors: [...state.colors, color]);
  }

  removeColor(String color) {
    state = state.copyWith(
      colors: state.colors.where((s) => s != color).toList(),
    );
  }

  void discount(bool? isDiscount) {
    state = state.copyWith(isDiscounted: isDiscount ?? false);
  }

  void setDiscount(String percent) {
    state = state.copyWith(discountPrice: percent);
  }

  setLoading(bool isLoading) {
    state = state.copyWith(isLoading: isLoading);
  }

  Future<void> fetchCategory() async {
    try {
      QuerySnapshot snapshot = await categories.get();
      List<String> categoryList = snapshot.docs
          .map((doc) => doc["name"] as String)
          .toList();

      state = state.copyWith(categories: categoryList);
    } catch (e) {
      throw Exception("Error saving item :$e");
    }
  }

  Future<void> uploodAndSaveItem(String name, String price) async {
    if (name.isEmpty ||
        price.isEmpty ||
        state.imagePath == null ||
        state.selectedCategory == null ||
        state.size.isEmpty ||
        state.colors.isEmpty ||
        (state.isDiscounted && state.discountPrice == null)) {
      throw Exception("please fill all fields");
    }

    state = state.copyWith(isLoading: true);

    try {
      final fileName = DateTime.now().microsecondsSinceEpoch.toString();
      final referance = FirebaseStorage.instance.ref().child("image/$fileName");
      await referance.putFile(File(state.imagePath!));

      final imageUrl = await referance.getDownloadURL();
      final String uid = FirebaseAuth.instance.currentUser!.uid;
      await items.add({
        "name": name,
        "price": int.tryParse(price),
        "image": imageUrl,
        "uploadedBy": uid,
        "category": state.selectedCategory,
        "size": state.size,
        "color": state.colors,
        "isDiscount": state.isDiscounted,
        "discountPercentage": state.discountPrice != null
            ? int.tryParse(state.discountPrice!)
            : 0,
      });

      state = AddItemState();
    } catch (e) {
      throw Exception("error saving item $e");
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }
}

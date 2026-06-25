import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_app_new/view/role_based_login/Admin/controller/add_item_controller.dart';
import 'package:shopping_app_new/widgets/my_button.dart';
import 'package:shopping_app_new/widgets/show_snack_bar.dart';

class AddItem extends ConsumerWidget {
  AddItem({super.key});
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _sizeController = TextEditingController();
  final TextEditingController _colorController = TextEditingController();
  final TextEditingController _discountController = TextEditingController();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(addItemProvider);
    final notifire = ref.read(addItemProvider.notifier);
    return GestureDetector(
      onTap: FocusScope.of(context).unfocus,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          leading: null,
          backgroundColor: Colors.white,
          centerTitle: true,
          title: Text(
            "Add New Item",
            style: TextStyle(color: Colors.blue, fontSize: 24),
          ),
        ),
        body: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: .start,
              children: [
                Center(
                  child: Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: state.imagePath != null
                        ? ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(12),
                            child: Image.file(
                              File(state.imagePath!),
                              fit: BoxFit.cover,
                            ),
                          )
                        : state.isLoading!
                        ? CircularProgressIndicator()
                        : GestureDetector(
                            onTap: () {
                              notifire.pickImage();
                            },
                            child: Icon(Icons.camera_alt, size: 30),
                          ),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: "Name",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: _priceController,
                  decoration: InputDecoration(
                    labelText: "Price",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    labelText: "selected category",
                    border: OutlineInputBorder(),
                  ),
                  value: state.selectedCategory,
                  onChanged: notifire.setSelectedCategory,
                  items: state.categories.map((String category) {

                    return DropdownMenuItem<String>(
                      value: category,
                      child: Text(category),
                    );
                  }).toList(),
                ),
                SizedBox(height: 10),
                TextField(
                  onSubmitted: (value) {
                    notifire.addSize(value);
                    _sizeController.clear();
                  },
                  controller: _sizeController,
                  decoration: InputDecoration(
                    labelText: "Size (Separa ted by Comma )",
                    border: OutlineInputBorder(),
                  ),
                ),
                Wrap(
                  spacing: 8,
                  children: state.size
                      .map(
                        (size) => Chip(
                          onDeleted: () => notifire.removeSize(size),
                          label: Text(size),
                        ),
                      )
                      .toList(),
                ),
                SizedBox(height: 10),
                TextField(
                  onSubmitted: (value) {
                    notifire.addColor(value);
                    _colorController.clear();
                  },
                  controller: _colorController,
                  decoration: InputDecoration(
                    labelText: "Colors (Separated by Comma )",
                    border: OutlineInputBorder(),
                  ),
                ),
                Wrap(
                  spacing: 8,
                  children: state.colors
                      .map(
                        (color) => Chip(
                          onDeleted: () => notifire.removeColor(color),
                          label: Text(color),
                        ),
                      )
                      .toList(),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Checkbox(
                      value: state.isDiscounted,
                      onChanged: notifire.discount,
                    ),
                    SizedBox(width: 8),
                    Text("is Discounted"),
                  ],
                ),
                state.isDiscounted
                    ? TextField(
                        controller: _discountController,
                        decoration: InputDecoration(
                          labelText: "Discount  (By %)",
                          border: OutlineInputBorder(),
                        ),
                      )
                    : SizedBox.shrink(),
                SizedBox(
                  height: 10,
                ),

                state.isLoading == true
                    ? CircularProgressIndicator()
                    : Center(
                        child: MyButton(onTap: () async{
                          try{
                            await notifire .uploodAndSaveItem(_nameController.text, _priceController.text);
                            showSnackBar(context, "Item Added");
                            Navigator.pop(context);
                          }catch (e){
                             showSnackBar(context, "error $e");
                          }


                        }, bText: "Save"),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

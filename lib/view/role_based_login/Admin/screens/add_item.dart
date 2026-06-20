import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AddItem extends StatelessWidget {
   AddItem({super.key});
   final TextEditingController _nameController =TextEditingController();
   final TextEditingController _priceController =TextEditingController();
   final TextEditingController _sizeController =TextEditingController();
   final TextEditingController _colorController =TextEditingController();
   final TextEditingController _discountController =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: null,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text("Add New Item",style: TextStyle(
          color: Colors.blue,
          fontSize: 24,
        ),),
      ),
      body: Padding(padding: EdgeInsetsGeometry.all(16),
      child: SingleChildScrollView(
        child:
        Column(
          mainAxisAlignment: .start,
          children: [
            Center(
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  border: Border.all(

                  ),
                  borderRadius: BorderRadius.circular(12),
                ),

              ),
            ),
            SizedBox(
              height: 20,
            ),
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                  labelText: "Name",
                  border: OutlineInputBorder()
              ),
            ),
            SizedBox(
              height: 10,
            ),
            TextField(
              controller: _priceController,
              decoration: InputDecoration(
                  labelText: "Price",
                  border: OutlineInputBorder()
              ),

            ),
            SizedBox(
              height: 10,
            ),TextField(
              controller: _sizeController,
              decoration: InputDecoration(
                  labelText: "Size (Separa ted by Comma )",
                  border: OutlineInputBorder()
              ),
            ),
            SizedBox(
              height: 10,
            ),TextField(
              controller: _colorController,
              decoration: InputDecoration(
                  labelText: "Colors (Separated by Comma )",
                  border: OutlineInputBorder()
              ),
            ),
            SizedBox(
              height: 10,
            ),TextField(
              controller: _discountController,
              decoration: InputDecoration(
                  labelText: "Discount  (By %)",
                  border: OutlineInputBorder()
              ),
            ),

          ],
        ),
      ),

      ),
    );
  }
}

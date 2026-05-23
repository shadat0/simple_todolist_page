import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AddTask extends StatelessWidget {
  const AddTask({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Add Task", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 24)),
        centerTitle: true,
      ),

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
                child: Column(
                  children: [
                    // Task Group Card (Using labelText to replace the header Text widget)
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 18.0, vertical: 8.0),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(color: Colors.pinkAccent.withAlpha(30), borderRadius: BorderRadius.circular(12)),
                            child: Icon(Icons.business_center, color: Colors.pink, size: 24),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              initialValue: "Work",
                              style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
                              decoration: InputDecoration(
                                labelText: "Task Group", // Replaces your entire Column + Text header!
                                labelStyle: TextStyle(color: Colors.black54, fontSize: 16),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                     SizedBox(height: 20),

                    // Description using hint text (stateless form)
                    Container(
                      padding: EdgeInsets.all(18.0),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                      child: TextFormField(
                        maxLines: null,
                        style: TextStyle(color: Colors.black87, fontSize: 15, height: 1.4),
                        decoration: InputDecoration(
                          hintText: "This application is designed for super shops. By using this application they can enlist all their products in one place and can deliver. Customers will get a one-stop solution for their daily shopping.", // Replaces description header layout entirely
                          hintStyle: TextStyle(color: Colors.grey, fontSize: 15),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Fixed button at the bottom
            Padding(
              padding: EdgeInsets.all(20.0),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: () {
                    //button action didnt implemented so using this for pop to main page
                    Navigator.of(context).pop();
                  },
                  child: Text("Add", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
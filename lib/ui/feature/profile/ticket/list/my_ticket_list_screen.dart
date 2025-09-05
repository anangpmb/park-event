import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mvvm/utils/res/colors.dart';
import 'package:go_router/go_router.dart';

class MyTicketListScreen extends StatelessWidget {
  const MyTicketListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Use a Stack to position the back button and the centered content
            Stack(
              alignment: Alignment.center, // Align children to the center
              children: [
                // Centered Segmented Control
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(4.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: MyColors.blue_light,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min, // Make the row shrink-wrap its children
                      children: [
                        // "Akan Datang" button
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: Colors.white,
                          ),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                            child: Text("Akan Datang"),
                          ),
                        ),

                        // "Selesai" button
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: Colors.transparent, // Unselected state
                          ),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                            child: Text("Selesai"),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Positioned back button on the left
                Positioned(
                  left: 16,
                  child: GestureDetector(
                    onTap: () {
                      context.pop();
                    },
                    child: const Icon(Icons.arrow_back),
                  ),
                ),
              ],
            ),
            // Other content of the screen goes here
          ],
        ),
      ),
    );
  }
}

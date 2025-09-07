import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:go_router/go_router.dart';
import 'package:park_navigate/config/core/base_state.dart';
import 'package:park_navigate/routing/routes.dart';
import 'package:park_navigate/ui/feature/profile/event/add_event_state.dart';
import 'package:park_navigate/ui/feature/profile/event/add_event_view_model.dart';
import 'package:park_navigate/utils/helper/date.dart';
import 'package:park_navigate/utils/res/colors.dart';

class AddEventScreen extends StatelessWidget {
  const AddEventScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<AddEventViewModel>();

    final TextEditingController _eventNameController = TextEditingController();
    final TextEditingController _dateController = TextEditingController();
    final TextEditingController _startTimeController = TextEditingController();
    final TextEditingController _endTimeController = TextEditingController();
    final TextEditingController _promotorController = TextEditingController();
    final TextEditingController _venueNameController = TextEditingController();
    final TextEditingController _priceController = TextEditingController();

    final _formKey = GlobalKey<FormState>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: BlocListener<AddEventViewModel, BaseState<AddEventState>>(
        listener: (context, state) {
          if (state is BaseSuccess<AddEventState>){
            _dateController.text = state.data.selectedDate != null ? DateUtil().setFormatDate(state.data.selectedDate!, "dd MMMM yyyy") : "";
            _startTimeController.text = state.data.startTime != null ? DateUtil().setFormatDate(state.data.startTime!, "hh:mm") : "";
            _endTimeController.text = state.data.endTime != null ? DateUtil().setFormatDate(state.data.endTime!, "hh:mm") : "";
          }
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: BlocBuilder<AddEventViewModel, BaseState>(
            builder: (context, state) {
              if (state is BaseSuccess) {
                final successState = state as BaseSuccess<AddEventState>;
                final data = successState.data;
                return Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Image Picker Section
                      GestureDetector(
                        onTap: () {
                          viewModel.pickImage(context);
                        },
                        child: Container(
                          width: double.infinity,
                          height: 180,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.grey[300]!),
                          ),
                          child: state.data.selectedImage != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.file(
                                    File(data.selectedImage!),
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                    height: double.infinity,
                                  ),
                                )
                              : Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.image,
                                      size: 48,
                                      color: Colors.grey[400],
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      'Tap to add image',
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                      SizedBox(height: 20),

                      // Event Name
                      TextFormField(
                        controller: _eventNameController,
                        decoration: InputDecoration(
                          labelText: 'Event Name',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          filled: true,
                         
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter event name';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16),

                      // Date
                      TextFormField(
                        controller: _dateController,
                        readOnly: true,
                        onTap: () {
                          viewModel.selectDate(context);
                        },
                        decoration: InputDecoration(
                          labelText: 'Date',
                          suffixIcon: Icon(Icons.calendar_today),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          filled: true,
                         
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please select a date';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16),

                      // Start and End Time
                      Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: TextFormField(
                              controller: _startTimeController,
                              readOnly: true,
                              onTap: () {
                                viewModel.selectTime(context, true);
                              },
                              decoration: InputDecoration(
                                labelText: 'Start',
                                suffixIcon: Icon(Icons.access_time),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                filled: true,

                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Select start time';
                                }
                                return null;
                              },
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            flex: 1,
                            child: TextFormField(
                              controller: _endTimeController,
                              readOnly: true,
                              onTap: () {
                                viewModel.selectTime(context, false);
                              },
                              decoration: InputDecoration(
                                labelText: 'End',
                                suffixIcon: Icon(Icons.access_time),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                filled: true,
                               
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Select end time';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),

                      // Promotor
                      TextFormField(
                        controller: _promotorController,
                        decoration: InputDecoration(
                          labelText: 'Promotor',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          filled: true,
                         
                        ),
                      ),
                      SizedBox(height: 16),

                      // Venue Name
                      TextFormField(
                        controller: _venueNameController,
                        decoration: InputDecoration(
                          labelText: 'Venue Name',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          filled: true,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter venue name';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16),

                      // Location Picker (Map)
                      GestureDetector(
                        onTap: () {
                          viewModel.showLocationPicker(context);
                        },
                        child: Container(
                          width: double.infinity,
                          height: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.grey[300]!),
                          ),
                          child: data.selectedLocation != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: FlutterMap(
                                    options: MapOptions(
                                      initialCenter: data.selectedLocation!,
                                      initialZoom: 15.0,
                                      interactionOptions: InteractionOptions(
                                        flags: InteractiveFlag.drag
                                      )
                                    ),
                                    children: [
                                      TileLayer(
                                        urlTemplate:
                                            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                        userAgentPackageName: 'com.anang.park_navigate',
                                      ),
                                      MarkerLayer(
                                        markers: [
                                          Marker(
                                            width: 80.0,
                                            height: 80.0,
                                            point: data.selectedLocation!,
                                            child: Container(
                                              child: Icon(
                                                Icons.location_pin,
                                                color: Colors.red,
                                                size: 40,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                )
                              : Container(
                                  decoration: BoxDecoration(
                                    color: Colors.teal[700],
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Center(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.location_on,
                                          color: Colors.white,
                                          size: 48,
                                        ),
                                        SizedBox(height: 8),
                                        Text(
                                          'Tap to select location',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                        ),
                      ),
                      if (data.selectedLocationName != null) ...[
                        SizedBox(height: 8),
                        Text(
                          'Selected: ${data.selectedLocationName}',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                        ),
                      ],
                      SizedBox(height: 16),

                      Container(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            viewModel.showLocationPicker(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: MyColors.primary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Pilih ulang lokasi',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 16,),
                      // Price
                      TextFormField(
                        controller: _priceController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Price',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          filled: true,
                         
                        ),
                      ),
                      SizedBox(height: 30),

                      // Submit Button
                      Container(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            _submitEvent(context, _formKey);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal[700],
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Submit Event',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }
              return Container();
            },
          ),
        ),
      ),
    );
  }

  void _submitEvent(BuildContext context, GlobalKey<FormState> _formKey) {
    if (_formKey.currentState!.validate()) {
      // Handle form submission here
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Event Berhasil dibuat!'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('Tunggu konfirmasi dari admin.')],
          ),
          actions: [
            TextButton(
              onPressed: () => context.go(Routes.home),
              child: Text('OK'),
            ),
          ],
        ),
      );
    }
  }
}

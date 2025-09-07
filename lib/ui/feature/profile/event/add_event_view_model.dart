import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';
import 'package:park_navigate/config/core/base_cubit.dart';
import 'package:park_navigate/ui/feature/profile/event/add_event_state.dart';
import 'package:park_navigate/ui/feature/profile/event/component/location_picker_screen.dart';
import 'package:park_navigate/utils/helper/date.dart';

class AddEventViewModel extends BaseCubit<AddEventState> {
  AddEventViewModel() {
    load();
  }

  AddEventState uiState = AddEventState();
  final ImagePicker _picker = ImagePicker();

  Future<void> load() async {
    try {
      uiState = uiState.copyWith();
      emitSuccess(uiState);
    } catch (error) {
      emitError(error.toString());
    }
  }

  Future<void> pickImage(BuildContext context) async {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.photo_library),
                title: Text('Choose from Gallery'),
                onTap: () async {
                  Navigator.pop(context);
                  final XFile? image = await _picker.pickImage(
                    source: ImageSource.gallery,
                    imageQuality: 80,
                  );
                  if (image != null) {
                    uiState = uiState.copyWith(selectedImage: image.path);
                    emitSuccess(uiState);
                  }
                },
              ),
              if (uiState.selectedImage != null)
                ListTile(
                  leading: Icon(Icons.delete, color: Colors.red),
                  title: Text(
                    'Remove Image',
                    style: TextStyle(color: Colors.red),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    uiState = uiState.copyWith(selectedImage: null);
                    emitSuccess(uiState);
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: uiState.selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );
    if (picked != null && picked != uiState.selectedDate) {
      uiState = uiState.copyWith(selectedDate: picked);
      emitSuccess(uiState);

      // _dateController.text = "${picked.day}/${picked.month}/${picked.year}";
    }
  }

  Future<void> selectTime(BuildContext context, bool isStartTime) async {
    TimeOfDay startTime = TimeOfDay.now();
    TimeOfDay endTime = TimeOfDay.now();
    if (uiState.startTime != null) {
      startTime = TimeOfDay(
        hour: uiState.startTime!.hour,
        minute: uiState.startTime!.minute,
      );
    }
    if (uiState.endTime != null) {
      endTime = TimeOfDay(
        hour: uiState.endTime!.hour,
        minute: uiState.endTime!.minute,
      );
    }
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: isStartTime ? startTime : endTime,
    );


    if (picked != null) {
      if (isStartTime) {
        uiState = uiState.copyWith(
          startTime: DateUtil().convertToDateTime(picked),
        );
        emitSuccess(uiState);
        // _startTimeController.text = picked.format(context);
      } else {
        uiState = uiState.copyWith(
          endTime: DateUtil().convertToDateTime(picked),
        );
        emitSuccess(uiState);
        // _endTimeController.text = picked.format(context);
      }
    }
  }

  void showLocationPicker(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LocationPickerScreen(
          onLocationSelected: (LatLng location, String locationName) {
            uiState = uiState.copyWith(
              selectedLocation: location,
              selectedLocationName: locationName,
            );
            emitSuccess(uiState);
          },
          initialLocation: uiState.selectedLocation,
        ),
      ),
    );
  }
}

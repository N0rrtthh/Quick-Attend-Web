import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'my_schedules_widget.dart' show MySchedulesWidget;
import 'package:flutter/material.dart';

class MySchedulesModel extends FlutterFlowModel<MySchedulesWidget> {
  ///  Local state fields for this page.

  List<SchedsRecord> selectedSchedule = [];
  void addToSelectedSchedule(SchedsRecord item) => selectedSchedule.add(item);
  void removeFromSelectedSchedule(SchedsRecord item) =>
      selectedSchedule.remove(item);
  void removeAtIndexFromSelectedSchedule(int index) =>
      selectedSchedule.removeAt(index);
  void insertAtIndexInSelectedSchedule(int index, SchedsRecord item) =>
      selectedSchedule.insert(index, item);
  void updateSelectedScheduleAtIndex(
          int index, Function(SchedsRecord) updateFn) =>
      selectedSchedule[index] = updateFn(selectedSchedule[index]);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

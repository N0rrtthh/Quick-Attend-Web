import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'schedule_details_widget.dart' show ScheduleDetailsWidget;
import 'package:flutter/material.dart';

class ScheduleDetailsModel extends FlutterFlowModel<ScheduleDetailsWidget> {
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

import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'dash_board_widget.dart' show DashBoardWidget;
import 'package:flutter/material.dart';

class DashBoardModel extends FlutterFlowModel<DashBoardWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for SubName widget.
  FocusNode? subNameFocusNode1;
  TextEditingController? subNameTextController1;
  String? Function(BuildContext, String?)? subNameTextController1Validator;
  // State field(s) for SubName widget.
  FocusNode? subNameFocusNode2;
  TextEditingController? subNameTextController2;
  String? Function(BuildContext, String?)? subNameTextController2Validator;
  // State field(s) for SectionDD widget.
  String? sectionDDValue;
  FormFieldController<String>? sectionDDValueController;
  // State field(s) for YearDD widget.
  String? yearDDValue;
  FormFieldController<String>? yearDDValueController;
  DateTime? datePicked1;
  DateTime? datePicked2;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    subNameFocusNode1?.dispose();
    subNameTextController1?.dispose();

    subNameFocusNode2?.dispose();
    subNameTextController2?.dispose();
  }
}

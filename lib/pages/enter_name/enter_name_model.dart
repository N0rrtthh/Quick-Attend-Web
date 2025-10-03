import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'enter_name_widget.dart' show EnterNameWidget;
import 'package:flutter/material.dart';

class EnterNameModel extends FlutterFlowModel<EnterNameWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for NameInput widget.
  FocusNode? nameInputFocusNode;
  TextEditingController? nameInputTextController;
  String? Function(BuildContext, String?)? nameInputTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabBarController?.dispose();
    nameInputFocusNode?.dispose();
    nameInputTextController?.dispose();
  }
}

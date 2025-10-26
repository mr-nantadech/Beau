import '/flutter_flow/flutter_flow_util.dart';
import '/homepages/homee/homee_widget.dart';
import '/index.dart';
import 'home_page_widget.dart' show HomePageWidget;
import 'package:flutter/material.dart';

class HomePageModel extends FlutterFlowModel<HomePageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for homee component.
  late HomeeModel homeeModel;

  @override
  void initState(BuildContext context) {
    homeeModel = createModel(context, () => HomeeModel());
  }

  @override
  void dispose() {
    homeeModel.dispose();
  }
}

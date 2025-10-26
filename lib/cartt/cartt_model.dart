import '/components/item_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'cartt_widget.dart' show CarttWidget;
import 'package:flutter/material.dart';

class CarttModel extends FlutterFlowModel<CarttWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for item component.
  late ItemModel itemModel;

  @override
  void initState(BuildContext context) {
    itemModel = createModel(context, () => ItemModel());
  }

  @override
  void dispose() {
    itemModel.dispose();
  }
}

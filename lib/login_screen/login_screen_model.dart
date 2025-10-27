import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'login_screen_widget.dart' show LoginScreenWidget;
import 'package:flutter/material.dart';

class LoginScreenModel extends FlutterFlowModel<LoginScreenWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey2 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for TextFieldgmail widget.
  FocusNode? textFieldgmailFocusNode1;
  TextEditingController? textFieldgmailTextController1;
  String? Function(BuildContext, String?)?
      textFieldgmailTextController1Validator;
  String? _textFieldgmailTextController1Validator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Please enter your email address';
    }

    return null;
  }

  // State field(s) for TextFieldpass widget.
  FocusNode? textFieldpassFocusNode1;
  TextEditingController? textFieldpassTextController1;
  late bool textFieldpassVisibility1;
  String? Function(BuildContext, String?)?
      textFieldpassTextController1Validator;
  String? _textFieldpassTextController1Validator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Please enter your valid password';
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  String? _textController1Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Please enter your first name';
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  String? _textController2Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Please enter your last name';
    }

    return null;
  }

  // State field(s) for TextFieldgmail widget.
  FocusNode? textFieldgmailFocusNode2;
  TextEditingController? textFieldgmailTextController2;
  String? Function(BuildContext, String?)?
      textFieldgmailTextController2Validator;
  String? _textFieldgmailTextController2Validator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Please enter your email address';
    }

    return null;
  }

  // State field(s) for TextFieldgmailphone widget.
  FocusNode? textFieldgmailphoneFocusNode;
  TextEditingController? textFieldgmailphoneTextController;
  String? Function(BuildContext, String?)?
      textFieldgmailphoneTextControllerValidator;
  // State field(s) for TextFieldpass widget.
  FocusNode? textFieldpassFocusNode2;
  TextEditingController? textFieldpassTextController2;
  late bool textFieldpassVisibility2;
  String? Function(BuildContext, String?)?
      textFieldpassTextController2Validator;
  String? _textFieldpassTextController2Validator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Please enter valid password';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    textFieldgmailTextController1Validator =
        _textFieldgmailTextController1Validator;
    textFieldpassVisibility1 = false;
    textFieldpassTextController1Validator =
        _textFieldpassTextController1Validator;
    textController1Validator = _textController1Validator;
    textController2Validator = _textController2Validator;
    textFieldgmailTextController2Validator =
        _textFieldgmailTextController2Validator;
    textFieldpassVisibility2 = false;
    textFieldpassTextController2Validator =
        _textFieldpassTextController2Validator;
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    textFieldgmailFocusNode1?.dispose();
    textFieldgmailTextController1?.dispose();

    textFieldpassFocusNode1?.dispose();
    textFieldpassTextController1?.dispose();

    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();

    textFieldgmailFocusNode2?.dispose();
    textFieldgmailTextController2?.dispose();

    textFieldgmailphoneFocusNode?.dispose();
    textFieldgmailphoneTextController?.dispose();

    textFieldpassFocusNode2?.dispose();
    textFieldpassTextController2?.dispose();
  }
}

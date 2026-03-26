import '/components/appbar_component_widget.dart';
import '/components/side_menu_widget.dart';
import '/components/terms_section/terms_section_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'terms_screen_widget.dart' show TermsScreenWidget;
import 'package:flutter/material.dart';

class TermsScreenModel extends FlutterFlowModel<TermsScreenWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for AppbarComponent component.
  late AppbarComponentModel appbarComponentModel;
  // Model for TermsSection component.
  late TermsSectionModel termsSectionModel;
  // Model for SideMenu component.
  late SideMenuModel sideMenuModel;

  @override
  void initState(BuildContext context) {
    appbarComponentModel = createModel(context, () => AppbarComponentModel());
    termsSectionModel = createModel(context, () => TermsSectionModel());
    sideMenuModel = createModel(context, () => SideMenuModel());
  }

  @override
  void dispose() {
    appbarComponentModel.dispose();
    termsSectionModel.dispose();
    sideMenuModel.dispose();
  }
}

import '/components/appbar_component_widget.dart';
import '/components/side_menu_widget.dart';
import '/components/terms_section/terms_section_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'terms_screen_model.dart';
export 'terms_screen_model.dart';

class TermsScreenWidget extends StatefulWidget {
  const TermsScreenWidget({super.key});

  static String routeName = 'TermsScreen';
  static String routePath = '/termsScreen';

  @override
  State<TermsScreenWidget> createState() => _TermsScreenWidgetState();
}

class _TermsScreenWidgetState extends State<TermsScreenWidget> {
  late TermsScreenModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TermsScreenModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        endDrawer: Drawer(
          elevation: 16.0,
          child: wrapWithModel(
            model: _model.sideMenuModel,
            updateCallback: () => safeSetState(() {}),
            child: const SideMenuWidget(),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              wrapWithModel(
                model: _model.appbarComponentModel,
                updateCallback: () => safeSetState(() {}),
                child: AppbarComponentWidget(
                  pageTitle: 'Terms & Conditions',
                  menuActionButton: () async {
                    scaffoldKey.currentState!.openEndDrawer();
                  },
                ),
              ),
              wrapWithModel(
                model: _model.termsSectionModel,
                updateCallback: () => safeSetState(() {}),
                child: const TermsSectionWidget(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

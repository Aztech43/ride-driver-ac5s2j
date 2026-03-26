import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:that_bottom_bar_y134zt/app_state.dart'
    as that_bottom_bar_y134zt_app_state;
import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'appbar_component_model.dart';
export 'appbar_component_model.dart';

class AppbarComponentWidget extends StatefulWidget {
  const AppbarComponentWidget({
    super.key,
    required this.pageTitle,
    required this.menuActionButton,
  });

  final String? pageTitle;
  final Future Function()? menuActionButton;

  @override
  State<AppbarComponentWidget> createState() => _AppbarComponentWidgetState();
}

class _AppbarComponentWidgetState extends State<AppbarComponentWidget>
    with TickerProviderStateMixin {
  late AppbarComponentModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AppbarComponentModel());

    animationsMap.addAll({
      'containerOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          VisibilityEffect(duration: 1.ms),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 400.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 400.0.ms,
            begin: const Offset(0.0, -100.0),
            end: const Offset(0.0, 0.0),
          ),
        ],
      ),
    });
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();
    context.watch<that_bottom_bar_y134zt_app_state.FFAppState>();

    return Container(
      width: double.infinity,
      height: 150.0,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).alternate,
            valueOrDefault<Color>(
              Theme.of(context).brightness == Brightness.dark
                  ? FlutterFlowTheme.of(context).success
                  : FlutterFlowTheme.of(context).secondary,
              FlutterFlowTheme.of(context).success,
            ),
            valueOrDefault<Color>(
              Theme.of(context).brightness == Brightness.dark
                  ? FlutterFlowTheme.of(context).secondary
                  : FlutterFlowTheme.of(context).success,
              FlutterFlowTheme.of(context).secondary,
            ),
            valueOrDefault<Color>(
              Theme.of(context).brightness == Brightness.dark
                  ? FlutterFlowTheme.of(context).success
                  : FlutterFlowTheme.of(context).secondary,
              FlutterFlowTheme.of(context).success,
            ),
            FlutterFlowTheme.of(context).alternate
          ],
          stops: const [0.0, 0.25, 0.5, 0.75, 1.0],
          begin: const AlignmentDirectional(-1.0, -1.0),
          end: const AlignmentDirectional(1.0, 1.0),
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(8.0),
          bottomRight: Radius.circular(8.0),
          topLeft: Radius.circular(0.0),
          topRight: Radius.circular(0.0),
        ),
      ),
      child: Container(
        width: 100.0,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              valueOrDefault<Color>(
                Theme.of(context).brightness == Brightness.dark
                    ? const Color(0x00101518)
                    : const Color(0x00FFFFFF),
                const Color(0x00101518),
              ),
              FlutterFlowTheme.of(context).primaryBackground
            ],
            stops: const [0.0, 1.0],
            begin: const AlignmentDirectional(0.0, -1.0),
            end: const AlignmentDirectional(0, 1.0),
          ),
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(8.0),
            bottomRight: Radius.circular(8.0),
            topLeft: Radius.circular(0.0),
            topRight: Radius.circular(0.0),
          ),
          border: Border.all(
            color: const Color(0x196898AB),
          ),
        ),
        child: Align(
          alignment: const AlignmentDirectional(0.0, 1.0),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 20.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 0.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if (!((widget.pageTitle == 'Home') ||
                          (widget.pageTitle == 'Order History') ||
                          (widget.pageTitle == 'Profile')))
                        FlutterFlowIconButton(
                          borderRadius: 12.0,
                          icon: Icon(
                            Icons.chevron_left_rounded,
                            color: FlutterFlowTheme.of(context).secondaryText,
                            size: 30.0,
                          ),
                          onPressed: () async {
                            context.safePop();
                          },
                        ),
                      if (widget.pageTitle == 'Home')
                        Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                              26.0, 0.0, 0.0, 0.0),
                          child: Container(
                            width: 50.0,
                            height: 50.0,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  FlutterFlowTheme.of(context).primary,
                                  FlutterFlowTheme.of(context).secondary
                                ],
                                stops: const [0.0, 1.0],
                                begin: const AlignmentDirectional(0.0, -1.0),
                                end: const AlignmentDirectional(0, 1.0),
                              ),
                              borderRadius: BorderRadius.circular(24.0),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(1.0),
                              child: SizedBox(
                                width: 50.0,
                                height: 50.0,
                                child: Stack(
                                  children: [
                                    AuthUserStreamWidget(
                                      builder: (context) => ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(60.0),
                                        child: CachedNetworkImage(
                                          fadeInDuration:
                                              const Duration(milliseconds: 200),
                                          fadeOutDuration:
                                              const Duration(milliseconds: 200),
                                          imageUrl: valueOrDefault<String>(
                                            currentUserPhoto,
                                            'https://images.unsplash.com/photo-1499887142886-791eca5918cd?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxN3x8dXNlcnxlbnwwfHx8fDE2OTc4MjQ2MjZ8MA&ixlib=rb-4.0.3&q=80&w=400',
                                          ),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      Padding(
                        padding:
                            const EdgeInsetsDirectional.fromSTEB(26.0, 0.0, 0.0, 0.0),
                        child: AutoSizeText(
                          valueOrDefault<String>(
                            widget.pageTitle,
                            'Home',
                          ),
                          minFontSize: 20.0,
                          style: FlutterFlowTheme.of(context)
                              .headlineSmall
                              .override(
                                font: GoogleFonts.readexPro(
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontStyle,
                                ),
                                fontSize: 20.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineSmall
                                    .fontStyle,
                                shadows: [
                                  Shadow(
                                    color: FlutterFlowTheme.of(context).accent4,
                                    offset: const Offset(2.0, 2.0),
                                    blurRadius: 4.0,
                                  )
                                ],
                                lineHeight: 1.0,
                              ),
                          overflow: TextOverflow.fade,
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 0.0, 0.0),
                        child: Container(
                          width: 16.0,
                          height: 16.0,
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 4.0,
                                color: valueOrDefault<Color>(
                                  FFAppState().activeStatus
                                      ? FlutterFlowTheme.of(context).accent2
                                      : const Color(0x4DC4454D),
                                  FlutterFlowTheme.of(context).accent2,
                                ),
                                offset: const Offset(
                                  0.0,
                                  0.0,
                                ),
                                spreadRadius: 2.0,
                              )
                            ],
                            gradient: LinearGradient(
                              colors: [
                                valueOrDefault<Color>(
                                  FFAppState().activeStatus
                                      ? FlutterFlowTheme.of(context).accent2
                                      : const Color(0x4DC4454D),
                                  FlutterFlowTheme.of(context).accent2,
                                ),
                                valueOrDefault<Color>(
                                  FFAppState().activeStatus
                                      ? FlutterFlowTheme.of(context).secondary
                                      : FlutterFlowTheme.of(context).error,
                                  FlutterFlowTheme.of(context).secondary,
                                )
                              ],
                              stops: const [0.0, 1.0],
                              begin: const AlignmentDirectional(1.0, -1.0),
                              end: const AlignmentDirectional(-1.0, 1.0),
                            ),
                            borderRadius: BorderRadius.circular(24.0),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (widget.pageTitle != 'Create Profile')
                  Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 24.0, 0.0),
                    child: FlutterFlowIconButton(
                      borderRadius: 12.0,
                      fillColor: FlutterFlowTheme.of(context).primaryBackground,
                      icon: Icon(
                        Icons.menu_rounded,
                        color: FlutterFlowTheme.of(context).secondaryText,
                        size: 28.0,
                      ),
                      onPressed: () async {
                        await widget.menuActionButton?.call();
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    ).animateOnPageLoad(animationsMap['containerOnPageLoadAnimation']!);
  }
}

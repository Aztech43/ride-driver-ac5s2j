import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/appbar_component_widget.dart';
import '/components/empty/empty_widget.dart';
import '/components/side_menu_widget.dart';
import '/flutter_flow/driver_pool_orders.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:that_bottom_bar_y134zt/app_state.dart'
    as that_bottom_bar_y134zt_app_state;
import 'package:that_bottom_bar_y134zt/custom_code/widgets/index.dart'
    as that_bottom_bar_y134zt_custom_widgets;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'more_orders_model.dart';
export 'more_orders_model.dart';

class MoreOrdersWidget extends StatefulWidget {
  const MoreOrdersWidget({super.key});

  static String routeName = 'MoreOrders';
  static String routePath = '/moreOrders';

  @override
  State<MoreOrdersWidget> createState() => _MoreOrdersWidgetState();
}

class _MoreOrdersWidgetState extends State<MoreOrdersWidget> {
  late MoreOrdersModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MoreOrdersModel());

    getCurrentUserLocation(defaultLocation: const LatLng(0.0, 0.0), cached: true)
        .then((loc) => safeSetState(() => currentUserLocationValue = loc));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();
    context.watch<that_bottom_bar_y134zt_app_state.FFAppState>();
    if (currentUserLocationValue == null) {
      return Container(
        color: FlutterFlowTheme.of(context).primaryBackground,
        child: Center(
          child: SizedBox(
            width: 50.0,
            height: 50.0,
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(
                FlutterFlowTheme.of(context).primary,
              ),
            ),
          ),
        ),
      );
    }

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
        body: Stack(
          children: [
            Container(
              width: MediaQuery.sizeOf(context).width,
              height: MediaQuery.sizeOf(context).height,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    FlutterFlowTheme.of(context).primaryBackground,
                    FlutterFlowTheme.of(context).secondaryBackground
                  ],
                  stops: const [0.0, 1.0],
                  begin: const AlignmentDirectional(0.0, -1.0),
                  end: const AlignmentDirectional(0, 1.0),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    wrapWithModel(
                      model: _model.appbarComponentModel,
                      updateCallback: () => safeSetState(() {}),
                      child: AppbarComponentWidget(
                        pageTitle: 'Job Board',
                        menuActionButton: () async {
                          scaffoldKey.currentState?.openEndDrawer();
                        },
                      ),
                    ),
                    Padding(
                      padding:
                          const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 70.0),
                      child: StreamBuilder<List<DriverDataRecord>>(
                        stream: queryDriverDataRecord(
                          parent: currentUserReference,
                          singleRecord: true,
                        ),
                        builder: (context, driverSnap) {
                          if (driverSnap.hasError) {
                            return Center(
                              child: Text(
                                'Something went wrong.',
                                style: FlutterFlowTheme.of(context).bodySmall,
                              ),
                            );
                          }
                          if (!driverSnap.hasData) {
                            return Center(
                              child: SizedBox(
                                width: 50.0,
                                height: 50.0,
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    FlutterFlowTheme.of(context).primary,
                                  ),
                                ),
                              ),
                            );
                          }
                          final driverList = driverSnap.data!;
                          final driver = driverList.isNotEmpty
                              ? driverList.first
                              : null;
                          if (driver != null && !driver.isVerified) {
                            return Center(
                              child: SizedBox(
                                width: double.infinity,
                                height: 280.0,
                                child: EmptyWidget(
                                  icon: Icon(
                                    Icons.verified_user_outlined,
                                    size: 40.0,
                                    color:
                                        FlutterFlowTheme.of(context).primaryText,
                                  ),
                                  title: FFLocalizations.of(context)
                                      .getText('qaf_unvf_title'),
                                  description: FFLocalizations.of(context)
                                      .getText('qaf_unvf_desc'),
                                ),
                              ),
                            );
                          }
                          return TruckThenPoolOrdersBuilder(
                            driver: driver,
                            cacheScope: 'more',
                            orderQueryLimit: -1,
                            poolIntro: (context) => Padding(
                              padding: const EdgeInsetsDirectional.fromSTEB(
                                  8.0, 0.0, 16.0, 16.0),
                              child: Text(
                                FFLocalizations.of(context).getText(
                                  '9trhtool',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                              ),
                            ),
                            ordersChild: (context, snapshot,
                                {required eligibleForPool,
                                required truckVehicleSize}) {
                          if (snapshot.hasError) {
                            return Center(
                              child: Text('Something went wrong.',
                                  style: FlutterFlowTheme.of(context).bodySmall),
                            );
                          }
                          // Customize what your widget looks like when it's loading.
                          if (!snapshot.hasData) {
                            return Center(
                              child: SizedBox(
                                width: 50.0,
                                height: 50.0,
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    FlutterFlowTheme.of(context).primary,
                                  ),
                                ),
                              ),
                            );
                          }
                          List<OrdersRecord> listViewOrdersRecordList =
                              snapshot.data!;
                          if (listViewOrdersRecordList.isEmpty) {
                            return Center(
                              child: SizedBox(
                                width: double.infinity,
                                height: 170.0,
                                child: EmptyWidget(
                                  icon: Icon(
                                    eligibleForPool
                                        ? Icons.report
                                        : Icons.fire_truck,
                                    size: 40.0,
                                  ),
                                  title: eligibleForPool
                                      ? 'No New Orders'
                                      : FFLocalizations.of(context)
                                          .getText('qaf_pool_nv_title'),
                                  description: eligibleForPool
                                      ? 'there doesn\'t seem to be any new orders right now. Check back in later.'
                                      : FFLocalizations.of(context)
                                          .getText('qaf_pool_nv_desc'),
                                ),
                              ),
                            );
                          }

                          return ListView.builder(
                            padding: EdgeInsets.zero,
                            primary: false,
                            shrinkWrap: true,
                            scrollDirection: Axis.vertical,
                            itemCount: listViewOrdersRecordList.length,
                            itemBuilder: (context, listViewIndex) {
                              final listViewOrdersRecord =
                                  listViewOrdersRecordList[listViewIndex];
                              return Padding(
                                padding: const EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 16.0),
                                child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    boxShadow: const [
                                      BoxShadow(
                                        blurRadius: 4.0,
                                        color: Color(0x1A000000),
                                        offset: Offset(
                                          0.0,
                                          2.0,
                                        ),
                                      )
                                    ],
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    listViewOrdersRecord
                                                        .orderId,
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .titleMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryText,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 4.0,
                                                                0.0, 0.0),
                                                    child: Text(
                                                      '${functions.routeDistanceCalc(currentUserLocationValue, listViewOrdersRecord.coordinates.elementAtOrNull(0)).toString()} km away • ${functions.routeDurationCalculator(listViewOrdersRecord.coordinates.elementAtOrNull(0), listViewOrdersRecord.coordinates.elementAtOrNull(1)).toString()} min delivery',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                Text(
                                                  formatNumber(
                                                    listViewOrdersRecord
                                                        .paymentAmount,
                                                    formatType:
                                                        FormatType.decimal,
                                                    decimalType:
                                                        DecimalType.automatic,
                                                    currency: 'OMR ',
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .titleMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .success,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                                Padding(
                                                  padding: const EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 4.0, 0.0, 0.0),
                                                  child: Text(
                                                    listViewOrdersRecord
                                                        .requiredVehicle,
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodySmall
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        Padding(
                                          padding:
                                              const EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 12.0, 0.0, 0.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Icon(
                                                    Icons.schedule_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondary,
                                                    size: 16.0,
                                                  ),
                                                  Text(
                                                    valueOrDefault<String>(
                                                      listViewOrdersRecord
                                                                  .scheduleType ==
                                                              'Now'
                                                          ? 'Ready Now'
                                                          : listViewOrdersRecord
                                                              .scheduleFor
                                                              ?.toString(),
                                                      'n/a',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodySmall
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondary,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodySmall
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ].divide(const SizedBox(width: 8.0)),
                                              ),
                                              FFButtonWidget(
                                                onPressed: () async {
                                                  final confirmed =
                                                      await showDialog<bool>(
                                                    context: context,
                                                    builder: (dialogCtx) =>
                                                        AlertDialog(
                                                      title: const Text(
                                                          'Accept Order?'),
                                                      content: const Text(
                                                          'Are you sure you want to accept this delivery?'),
                                                      actions: [
                                                        TextButton(
                                                          onPressed: () =>
                                                              Navigator.pop(
                                                                  dialogCtx,
                                                                  false),
                                                          child: const Text(
                                                              'Cancel'),
                                                        ),
                                                        ElevatedButton(
                                                          onPressed: () =>
                                                              Navigator.pop(
                                                                  dialogCtx,
                                                                  true),
                                                          child: const Text(
                                                              'Accept'),
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                  if (confirmed != true) return;
                                                  if (!context.mounted) return;
                                                  if (!functions
                                                      .orderRequiredVehicleMatchesTruck(
                                                    listViewOrdersRecord
                                                        .requiredVehicle,
                                                    truckVehicleSize,
                                                  )) {
                                                    ScaffoldMessenger.of(context)
                                                        .showSnackBar(
                                                      const SnackBar(
                                                        content: Text(
                                                          'This order requires a different vehicle category than your active truck.',
                                                        ),
                                                      ),
                                                    );
                                                    return;
                                                  }
                                                  await listViewOrdersRecord
                                                      .reference
                                                      .update(
                                                          createOrdersRecordData(
                                                    assignedDriverId:
                                                        currentUserReference,
                                                    status: 'Accepted',
                                                    isDriverAssigned: true,
                                                    driverLocation: FFAppState()
                                                        .defaultLocation,
                                                  ));
                                                  if (!context.mounted) return;
                                                  context.pushNamed(
                                                    OrderReceiptWidget
                                                        .routeName,
                                                    queryParameters: {
                                                      'rideRef': serializeParam(
                                                        listViewOrdersRecord
                                                            .reference,
                                                        ParamType
                                                            .DocumentReference,
                                                      ),
                                                    }.withoutNulls,
                                                  );
                                                },
                                                text:
                                                    FFLocalizations.of(context)
                                                        .getText(
                                                  '641fsdhn' /* Accept */,
                                                ),
                                                options: FFButtonOptions(
                                                  height: 32.0,
                                                  padding: const EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 0.0, 16.0, 0.0),
                                                  iconPadding:
                                                      const EdgeInsetsDirectional
                                                          .fromSTEB(0.0, 0.0,
                                                              0.0, 0.0),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                  textStyle: FlutterFlowTheme
                                                          .of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .info,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                  elevation: 0.0,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20.0),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Align(
              alignment: const AlignmentDirectional(0.0, 1.0),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 100),
                curve: Curves.easeInOutQuint,
                width: MediaQuery.sizeOf(context).width,
                height: 70.0,
                decoration: const BoxDecoration(
                  color: Color(0x00101518),
                ),
                child: Align(
                  alignment: const AlignmentDirectional(0.0, 1.0),
                  child: SizedBox(
                    width: MediaQuery.sizeOf(context).width,
                    height: 70.0,
                    child:
                        that_bottom_bar_y134zt_custom_widgets.ThatCurvedNavBar(
                      width: MediaQuery.sizeOf(context).width,
                      height: 70.0,
                      keyValue: 'page',
                      firstIcon: Icon(
                        Icons.home_rounded,
                        color: FlutterFlowTheme.of(context).primaryText,
                      ),
                      secondIcon: Icon(
                        Icons.person,
                        color: FlutterFlowTheme.of(context).primaryText,
                      ),
                      thirdIcon: Icon(
                        Icons.history,
                        color: FlutterFlowTheme.of(context).primaryText,
                      ),
                      color: FlutterFlowTheme.of(context).primaryBackground,
                      backgroundColor: const Color(0x00182026),
                      buttonBackgroundColor:
                          FlutterFlowTheme.of(context).secondary,
                      onTap: () async {
                        if (that_bottom_bar_y134zt_app_state.FFAppState()
                                .pageIndex
                                .toString() ==
                            '0') {
                          context.goNamed(
                            HomeWidget.routeName,
                            extra: <String, dynamic>{
                              '__transition_info__': const TransitionInfo(
                                hasTransition: true,
                                transitionType: PageTransitionType.fade,
                                duration: Duration(milliseconds: 300),
                              ),
                            },
                          );

                          return;
                        } else {
                          if (that_bottom_bar_y134zt_app_state.FFAppState()
                                  .pageIndex
                                  .toString() ==
                              '1') {
                            context.goNamed(
                              ProfileScreenWidget.routeName,
                              extra: <String, dynamic>{
                                '__transition_info__': const TransitionInfo(
                                  hasTransition: true,
                                  transitionType: PageTransitionType.fade,
                                  duration: Duration(milliseconds: 300),
                                ),
                              },
                            );

                            return;
                          } else {
                            if (that_bottom_bar_y134zt_app_state.FFAppState()
                                    .pageIndex
                                    .toString() ==
                                '2') {
                              context.goNamed(
                                OrderHistoryWidget.routeName,
                                extra: <String, dynamic>{
                                  '__transition_info__': const TransitionInfo(
                                    hasTransition: true,
                                    transitionType: PageTransitionType.fade,
                                    duration: Duration(milliseconds: 300),
                                  ),
                                },
                              );

                              return;
                            } else {
                              return;
                            }
                          }
                        }
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

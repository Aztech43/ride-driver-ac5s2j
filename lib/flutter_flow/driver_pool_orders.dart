import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';

/// True when the driver may run the pool-orders Firestore query (verified, linked truck, known size).
bool driverCanQueryPoolOrders({
  required DriverDataRecord? driver,
  required TrucksRecord? truck,
}) {
  if (driver == null || !driver.isVerified) return false;
  if (driver.vehicleID == null) return false;
  final size = truck?.vehicleSize.trim() ?? '';
  return size.isNotEmpty;
}

/// Cached active unassigned orders for the driver's vehicle category (or empty stream if ineligible).
Stream<List<OrdersRecord>> poolOrdersStreamForDriver({
  required String cacheScope,
  required bool eligibleForPool,
  required String truckVehicleSize,
  required String? preferredDeliveryMode,
  int limit = 3,
}) {
  if (!eligibleForPool) {
    return Stream<List<OrdersRecord>>.value(const <OrdersRecord>[]);
  }
  return FFAppState().store(
    uniqueQueryKey:
        '${valueOrDefault<String>(currentUserReference?.id, '-')}_${cacheScope}_$truckVehicleSize',
    requestFn: () => queryOrdersRecord(
      queryBuilder: (ordersRecord) {
        var q = ordersRecord
            .where('is_driver_assigned', isEqualTo: false)
            .where('status', isEqualTo: 'Active');
        if (preferredDeliveryMode != null &&
            preferredDeliveryMode.isNotEmpty) {
          q = q.where('order_type', isEqualTo: preferredDeliveryMode);
        }
        q = q.where('required_vehicle', isEqualTo: truckVehicleSize);
        return q;
      },
      limit: limit < 0 ? -1 : limit,
    ),
  );
}

/// Resolves truck → eligibility → pool stream in one widget (shared by Home and Job Board).
class TruckThenPoolOrdersBuilder extends StatelessWidget {
  const TruckThenPoolOrdersBuilder({
    super.key,
    required this.driver,
    required this.cacheScope,
    this.orderQueryLimit = 3,
    this.poolIntro,
    required this.ordersChild,
  });

  final DriverDataRecord? driver;
  final String cacheScope;
  final int orderQueryLimit;
  /// Shown only when the driver can query the pool (verified, truck, size).
  final Widget Function(BuildContext context)? poolIntro;
  final Widget Function(
    BuildContext context,
    AsyncSnapshot<List<OrdersRecord>> ordersSnap, {
    required bool eligibleForPool,
    required String truckVehicleSize,
  }) ordersChild;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<TrucksRecord?>(
      stream: driver?.vehicleID != null
          ? TrucksRecord.getDocument(driver!.vehicleID!)
              .map((t) => t as TrucksRecord?)
          : Stream<TrucksRecord?>.value(null),
      builder: (context, truckSnap) {
        if (driver?.vehicleID != null && !truckSnap.hasData) {
          return const SizedBox(
            height: 200.0,
            child: Center(child: CircularProgressIndicator()),
          );
        }
        final truck = truckSnap.data;
        final truckVehicleSize = truck?.vehicleSize.trim() ?? '';
        final eligibleForPool =
            driverCanQueryPoolOrders(driver: driver, truck: truck);
        final mode = driver?.preferredDeliveryModes ?? '';
        final preferred = mode.isNotEmpty ? mode : null;
        final ordersStream = StreamBuilder<List<OrdersRecord>>(
          stream: poolOrdersStreamForDriver(
            cacheScope: cacheScope,
            eligibleForPool: eligibleForPool,
            truckVehicleSize: truckVehicleSize,
            preferredDeliveryMode: preferred,
            limit: orderQueryLimit,
          ),
          builder: (context, ordersSnap) => ordersChild(
            context,
            ordersSnap,
            eligibleForPool: eligibleForPool,
            truckVehicleSize: truckVehicleSize,
          ),
        );
        if (poolIntro != null && eligibleForPool) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              poolIntro!(context),
              ordersStream,
            ],
          );
        }
        return ordersStream;
      },
    );
  }
}

import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/empty/empty_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';

/// Blocks [child] until a [DriverDataRecord] exists and [DriverDataRecord.isVerified] is true.
class DriverVerifiedAccess extends StatelessWidget {
  const DriverVerifiedAccess({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<DriverDataRecord>>(
      stream: queryDriverDataRecord(
        parent: currentUserReference,
        singleRecord: true,
      ),
      builder: (context, snap) {
        if (snap.hasError) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Center(
              child: Text(
                'Something went wrong.',
                style: FlutterFlowTheme.of(context).bodySmall,
              ),
            ),
          );
        }
        if (!snap.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Center(
              child: SizedBox(
                width: 50,
                height: 50,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    FlutterFlowTheme.of(context).primary,
                  ),
                ),
              ),
            ),
          );
        }
        final list = snap.data!;
        final dr = list.isNotEmpty ? list.first : null;
        final missingDoc = dr == null;
        final blocked = missingDoc || !dr.isVerified;
        if (!blocked) return child;

        return Scaffold(
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          appBar: AppBar(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            foregroundColor: FlutterFlowTheme.of(context).primaryText,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => context.safePop(),
            ),
          ),
          body: Center(
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(24, 0, 24, 24),
              child: EmptyWidget(
                icon: Icon(
                  Icons.verified_user_outlined,
                  size: 40,
                  color: FlutterFlowTheme.of(context).primaryText,
                ),
                title: FFLocalizations.of(context).getText(
                  missingDoc ? 'qaf_nodrv_title' : 'qaf_unvf_title',
                ),
                description: FFLocalizations.of(context).getText(
                  missingDoc ? 'qaf_nodrv_desc' : 'qaf_unvf_desc',
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

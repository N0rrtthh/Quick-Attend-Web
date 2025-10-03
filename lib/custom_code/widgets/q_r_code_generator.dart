// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'dart:html' as html;
import 'dart:ui' as ui;
import 'package:flutter/rendering.dart';
import 'dart:typed_data';

class QRCodeGenerator extends StatefulWidget {
  const QRCodeGenerator({
    super.key,
    this.width,
    this.height,
    required this.data,
    this.cornersColor,
    this.course,
    this.section,
    this.subjname,
    this.year,
    this.startdate,
    this.enddate,
  });

  final double? width;
  final double? height;
  final String data;
  final Color? cornersColor;
  final String? course;
  final String? section;
  final String? subjname;
  final String? year;
  final DateTime? startdate;
  final DateTime? enddate;

  @override
  State<QRCodeGenerator> createState() => _QRCodeGeneratorState();
}

class _QRCodeGeneratorState extends State<QRCodeGenerator> {
  String? subjname;
  final GlobalKey _globalKey = GlobalKey();
  bool isHovering = false;

  @override
  void initState() {
    super.initState();
    _fetchSubjname();
  }

  Future<void> _fetchSubjname() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        throw Exception('User not authenticated.');
      }

      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      if (!userDoc.exists) {
        throw Exception('User document not found.');
      }

      setState(() {
        subjname = userDoc['subjname'] ?? 'N/A';
      });
    } catch (e) {
      print('Failed to fetch subjname: $e');
      setState(() {
        subjname = 'N/A';
      });
    }
  }

  Future<void> _downloadQRCode() async {
    try {
      final boundary = _globalKey.currentContext!.findRenderObject()
          as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);

      if (byteData != null) {
        final pngBytes = byteData.buffer.asUint8List();
        final blob = html.Blob([pngBytes]);
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", "qr_code.png")
          ..click();
        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      print('Failed to save QR code: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final qrData = '''
      subject name: ${widget.subjname ?? 'N/A'}
      code: ${widget.data}
      course: ${widget.course ?? 'N/A'}
      section: ${widget.section ?? 'N/A'}
      year: ${widget.year ?? 'N/A'}
      startdate: ${widget.startdate ?? 'N/A'}
      enddate: ${widget.enddate ?? 'N/A'}
    ''';

    final dimension = widget.width ?? widget.height ?? 200.0;

    return Center(
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.8,
          maxHeight: MediaQuery.of(context).size.height * 0.8,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            MouseRegion(
              cursor: SystemMouseCursors.click,
              onEnter: (_) => setState(() => isHovering = true),
              onExit: (_) => setState(() => isHovering = false),
              child: GestureDetector(
                onTap: _downloadQRCode,
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 200),
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(isHovering ? 0.5 : 0.3),
                        spreadRadius: isHovering ? 4 : 2,
                        blurRadius: isHovering ? 8 : 5,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: RepaintBoundary(
                    key: _globalKey,
                    child: Container(
                      width: dimension,
                      height: dimension,
                      child: QrImageView(
                        data: qrData,
                        version: QrVersions.auto,
                        size: dimension,
                        backgroundColor: Colors.white,
                        eyeStyle: QrEyeStyle(
                          color: widget.cornersColor ?? Colors.black,
                        ),
                        gapless: false,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Click QR code to view',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final AppLinks _appLinks = AppLinks();
  StreamSubscription<Uri>? _subscription;
  Uri? _initialLink;
  Uri? _latestLink;

  @override
  void initState() {
    super.initState();
    _initLinks();
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  Future<void> _initLinks() async {
    final Uri? initialLink = await _appLinks.getInitialLink();
    final Uri? latestLink = await _appLinks.getLatestLink();

    _subscription = _appLinks.uriLinkStream.listen((Uri uri) {
      if (!mounted) {
        return;
      }
      setState(() => _latestLink = uri);
    });

    if (!mounted) {
      return;
    }

    setState(() {
      _initialLink = initialLink;
      _latestLink = latestLink;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('App Links Example')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('Initial link: ${_initialLink ?? '-'}'),
              const SizedBox(height: 12),
              Text('Latest link: ${_latestLink ?? '-'}'),
            ],
          ),
        ),
      ),
    );
  }
}

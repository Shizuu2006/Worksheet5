import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'lab.dart';
import 'providers/course_provider.dart';
import 'responsive_shell.dart';

const bool useLab = false;

void main() => runApp(const CourseExplorerApp());

class CourseExplorerApp extends StatelessWidget {
  const CourseExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => FavoritesProvider())],
      child: MaterialApp(
        title: 'Course Explorer',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
        home: useLab ? const LabPage() : const ResponsiveShell(),
      ),
    );
  }
}

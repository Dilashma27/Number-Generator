import 'package:material_ui/material_ui.dart';
import 'package:number_generator/pages/number_generator_page.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Number Generator',
      home: const NumberGeneratorPage()
    );
  }
}
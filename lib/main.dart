import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'data/db.dart';
import 'sensors/gps.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final profile = await Profile.load();
  runApp(FhmApp(db: AppDb.open(), profile: profile, location: GeolocatorSource()));
}

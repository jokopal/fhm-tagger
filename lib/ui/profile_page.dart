import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../l10n/gen/app_localizations.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _c = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.appTitle)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(l.observerName, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(l.observerHint),
          const SizedBox(height: 16),
          TextField(controller: _c, autofocus: true, textCapitalization: TextCapitalization.words),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () {
              if (_c.text.trim().isNotEmpty) AppScope.of(context).profile.save(_c.text);
            },
            child: Text(l.save),
          ),
        ]),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../../../core/capture/thought_capture.dart';
import '../../../../core/storage/key_value_store.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/widgets/surface_card.dart';

class ParkingLot extends StatefulWidget {
  const ParkingLot({super.key, required this.store});

  final KeyValueStore store;

  @override
  State<ParkingLot> createState() => _ParkingLotState();
}

class _ParkingLotState extends State<ParkingLot> {
  final _input = TextEditingController();
  bool _parked = false;

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  Future<void> _park() async {
    final saved = await captureThought(widget.store, _input.text);
    if (!saved || !mounted) return;
    setState(() {
      _parked = true;
      _input.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SurfaceCard(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('A thought popped up?', style: text.titleMedium),
          const SizedBox(height: Spacing.xs),
          Text('Park it here. You stay in this session.', style: text.bodySmall),
          const SizedBox(height: Spacing.sm),
          Row(children: [
            Expanded(
              child: TextField(
                controller: _input,
                maxLength: 200,
                decoration: const InputDecoration(labelText: 'Thought'),
              ),
            ),
            const SizedBox(width: Spacing.sm),
            FilledButton.tonal(onPressed: _park, child: const Text('Park')),
          ]),
          if (_parked)
            Padding(
              padding: const EdgeInsets.only(top: Spacing.sm),
              child: Text('Parked in Brain Dump.', style: text.bodySmall),
            ),
        ]),
      ),
    );
  }
}

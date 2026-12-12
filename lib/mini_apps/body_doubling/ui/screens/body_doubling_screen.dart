import 'package:material_ui/material_ui.dart';

import '../../../../core/mini_app/app_scope.dart';
import '../../../../core/storage/key_value_store.dart';
import '../../data/body_double_repository.dart';
import '../../logic/body_double_controller.dart';
import '../../logic/partner_state.dart';
import '../widgets/body_double_active_view.dart';
import '../widgets/body_double_finished_view.dart';
import '../widgets/body_double_setup_view.dart';

class BodyDoublingScreen extends StatefulWidget {
  const BodyDoublingScreen({super.key, this.store, this.clock});

  final KeyValueStore? store;
  final DateTime Function()? clock;

  @override
  State<BodyDoublingScreen> createState() => _BodyDoublingScreenState();
}

class _BodyDoublingScreenState extends State<BodyDoublingScreen> {
  BodyDoubleController? _controller;
  final _taskController = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    final store = widget.store ?? AppScope.of(context).store;
    final c = BodyDoubleController(
      BodyDoubleRepository(store),
      clock: widget.clock,
    );
    _controller = c;
    c.load();
  }

  @override
  void dispose() {
    _taskController.dispose();
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller!;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Body Doubling',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListenableBuilder(
        listenable: c,
        builder: (context, _) {
          if (c.state == PartnerState.idle || c.state == PartnerState.waiting) {
            return BodyDoubleSetupView(
              controller: c,
              taskController: _taskController,
            );
          }
          if (c.state == PartnerState.finished) {
            return BodyDoubleFinishedView(controller: c);
          }
          return BodyDoubleActiveView(controller: c);
        },
      ),
    );
  }
}

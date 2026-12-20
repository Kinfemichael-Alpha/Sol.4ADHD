import 'package:flutter/foundation.dart';

import '../data/bill.dart';
import '../data/bills_repository.dart';
import 'bill_rules.dart';

class BillsController extends ChangeNotifier {
  BillsController(this._repo, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final BillsRepository _repo;
  final DateTime Function() _clock;

  List<Bill> _items = const [];
  List<Bill> get items => sortedBills(_items);
  int get openCount => totalOpenCount(_items);

  Future<void> load() async {
    _items = await _repo.load();
    notifyListeners();
  }

  Future<void> add({
    required String name,
    required DateTime due,
    String? amount,
    int reminderDays = 3,
  }) async {
    final clean = name.trim();
    if (clean.isEmpty || clean.length > 80) return;
    final now = _clock();
    final id = '${now.microsecondsSinceEpoch}-${_items.length}';
    _items = [
      ..._items,
      Bill(
        id: id,
        name: clean,
        due: due,
        amount: amount?.trim().isEmpty ?? true ? null : amount?.trim(),
        reminderDays: reminderDays.clamp(0, 30),
      ),
    ];
    await _repo.save(_items);
    notifyListeners();
  }

  Future<void> togglePaid(String id) async {
    _items = [
      for (final b in _items)
        if (b.id == id)
          b.copyWith(paid: !b.paid, paidAt: b.paid ? null : _clock())
        else
          b,
    ];
    await _repo.save(_items);
    notifyListeners();
  }

  Future<void> setProof(String id, String? note) async {
    final clean = note?.trim() ?? '';
    _items = [
      for (final b in _items)
        if (b.id == id) b.copyWith(proofNote: clean.isEmpty ? null : clean) else b,
    ];
    await _repo.save(_items);
    notifyListeners();
  }

  Future<void> remove(String id) async {
    _items = _items.where((b) => b.id != id).toList();
    await _repo.save(_items);
    notifyListeners();
  }

  BillState state(Bill bill) => billState(bill, _clock());

  int days(Bill bill) => daysUntil(bill, _clock());
}

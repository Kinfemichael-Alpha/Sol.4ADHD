import 'package:flutter/foundation.dart';

import '../data/bill.dart';
import '../data/bill_repository.dart';
import 'bill_status.dart';

class BillsController extends ChangeNotifier {
  BillsController(this._repo);

  final BillRepository _repo;
  List<Bill> _bills = [];

  /// Unpaid first, soonest due first; paid ones at the end.
  List<Bill> get bills {
    final list = [..._bills];
    list.sort((a, b) {
      if (a.paid != b.paid) return a.paid ? 1 : -1;
      return a.due.compareTo(b.due);
    });
    return list;
  }

  Future<void> load() async {
    _bills = await _repo.load();
    notifyListeners();
  }

  Future<void> add(String name, DateTime due, {String note = '', bool monthly = false}) async {
    final clean = name.trim();
    if (clean.isEmpty) return;
    final id = _bills.fold<int>(0, (m, b) => b.id > m ? b.id : m) + 1;
    _bills = [..._bills, Bill(id: id, name: clean, due: due, note: note.trim(), monthly: monthly)];
    await _commit();
  }

  /// A monthly bill rolls to next month and stays open; others become paid.
  Future<void> markPaid(int id) async {
    _bills = [
      for (final b in _bills)
        if (b.id != id)
          b
        else if (b.monthly)
          b.copyWith(due: nextMonth(b.due))
        else
          b.copyWith(paid: true),
    ];
    await _commit();
  }

  Future<void> delete(int id) async {
    _bills = [for (final b in _bills) if (b.id != id) b];
    await _commit();
  }

  Future<void> _commit() async {
    await _repo.save(_bills);
    notifyListeners();
  }
}

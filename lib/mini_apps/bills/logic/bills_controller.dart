import 'package:flutter/foundation.dart';

import '../data/bill.dart';
import '../data/bill_repository.dart';

class BillsController extends ChangeNotifier {
  BillsController(this._repository, {DateTime Function()? clock})
      : _clock = clock ?? DateTime.now;

  final BillRepository _repository;
  final DateTime Function() _clock;
  List<Bill> _bills = const [];
  int _idSeq = 0;

  Future<void> load() async {
    _bills = await _repository.load();
    _resetMonthlyIfNeeded();
    notifyListeners();
  }

  List<Bill> get bills {
    final sorted = List<Bill>.from(_bills);
    sorted.sort((a, b) => a.dueDay.compareTo(b.dueDay));
    return sorted;
  }

  List<Bill> get unpaidBills => bills.where((b) => !b.paidThisMonth).toList();
  List<Bill> get paidBills => bills.where((b) => b.paidThisMonth).toList();
  List<Bill> get overdueBills =>
      bills.where((b) => b.isOverdue(_clock())).toList();
  List<Bill> get dueSoonBills =>
      bills.where((b) => b.isDueSoon(_clock()) && !b.isOverdue(_clock())).toList();

  double get totalMonthlyAmount => _bills.fold(0.0, (sum, b) => sum + b.amount);
  double get unpaidAmount =>
      unpaidBills.fold(0.0, (sum, b) => sum + b.amount);

  Future<void> addBill({
    required String name,
    required double amount,
    required int dueDay,
    String notes = '',
    bool isRecurring = true,
  }) async {
    final bill = Bill(
      id: _newId(),
      name: name.trim(),
      amount: amount,
      dueDay: dueDay,
      notes: notes.trim(),
      isRecurring: isRecurring,
    );
    _bills = [..._bills, bill];
    await _repository.save(_bills);
    notifyListeners();
  }

  Future<void> markPaid(Bill bill) async {
    _bills = _bills
        .map((b) => b.id == bill.id
            ? b.copyWith(paidThisMonth: true, lastPaidAt: _clock())
            : b)
        .toList();
    await _repository.save(_bills);
    notifyListeners();
  }

  Future<void> markUnpaid(Bill bill) async {
    _bills = _bills
        .map((b) => b.id == bill.id ? b.copyWith(paidThisMonth: false) : b)
        .toList();
    await _repository.save(_bills);
    notifyListeners();
  }

  Future<void> deleteBill(int id) async {
    _bills = _bills.where((b) => b.id != id).toList();
    await _repository.save(_bills);
    notifyListeners();
  }

  void _resetMonthlyIfNeeded() {
    final now = _clock();
    final currentMonth = DateTime(now.year, now.month);
    bool changed = false;
    _bills = _bills.map((b) {
      if (!b.isRecurring && b.paidThisMonth) {
        // For non-recurring, check if we need to reset (new month)
        if (b.lastPaidAt != null) {
          final paidMonth =
              DateTime(b.lastPaidAt!.year, b.lastPaidAt!.month);
          if (paidMonth.isBefore(currentMonth)) {
            changed = true;
            return b.copyWith(paidThisMonth: false);
          }
        }
      } else if (b.isRecurring && b.paidThisMonth && b.lastPaidAt != null) {
        final paidMonth = DateTime(b.lastPaidAt!.year, b.lastPaidAt!.month);
        if (paidMonth.isBefore(currentMonth)) {
          changed = true;
          return b.copyWith(paidThisMonth: false);
        }
      }
      return b;
    }).toList();
    if (changed) {
      _repository.save(_bills);
    }
  }

  int _newId() {
    final base = (_clock().millisecondsSinceEpoch ~/ 1000) % 200000000;
    var id = base + _idSeq++;
    final used = _bills.map((b) => b.id).toSet();
    while (used.contains(id)) {
      id++;
    }
    return id;
  }
}

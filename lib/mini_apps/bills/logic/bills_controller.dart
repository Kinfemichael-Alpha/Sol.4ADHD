import 'package:flutter/foundation.dart';

import '../../../core/ids/unique_id.dart';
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
    await _resetMonthlyIfNeeded();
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
      bills.where((b) => b.isDueSoon(_clock())).toList();

  /// Unpaid bills not already shown as overdue or due soon.
  List<Bill> get otherUnpaidBills {
    final now = _clock();
    return bills.where((b) =>
        !b.paidThisMonth && !b.isOverdue(now) && !b.isDueSoon(now)).toList();
  }

  double get totalMonthlyAmount => _bills.fold(0.0, (sum, b) => sum + b.amount);
  double get unpaidAmount => unpaidBills.fold(0.0, (sum, b) => sum + b.amount);

  Future<bool> addBill({
    required String name,
    required double amount,
    required int dueDay,
    String notes = '',
    bool isRecurring = true,
  }) async {
    final clean = name.trim();
    if (clean.isEmpty ||
        clean.length > 100 ||
        !amount.isFinite ||
        amount <= 0 ||
        dueDay < 1 ||
        dueDay > 31) {
      return false;
    }
    final bill = Bill(
      id: _newId(),
      name: clean,
      amount: amount,
      dueDay: dueDay,
      notes: notes.trim(),
      isRecurring: isRecurring,
    );
    _bills = [..._bills, bill];
    await _repository.save(_bills);
    notifyListeners();
    return true;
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
        .map((b) => b.id == bill.id
            ? b.copyWith(paidThisMonth: false, clearLastPaidAt: true)
            : b)
        .toList();
    await _repository.save(_bills);
    notifyListeners();
  }

  Future<void> deleteBill(int id) async {
    _bills = _bills.where((b) => b.id != id).toList();
    await _repository.save(_bills);
    notifyListeners();
  }

  Future<void> _resetMonthlyIfNeeded() async {
    final now = _clock();
    final currentMonth = DateTime(now.year, now.month);
    var changed = false;
    _bills = _bills.map((b) {
      if (!b.isRecurring || !b.paidThisMonth || b.lastPaidAt == null) {
        return b;
      }
      final paidMonth = DateTime(b.lastPaidAt!.year, b.lastPaidAt!.month);
      if (!paidMonth.isBefore(currentMonth)) return b;
      changed = true;
      return b.copyWith(paidThisMonth: false, clearLastPaidAt: true);
    }).toList();
    if (changed) await _repository.save(_bills);
  }

  int _newId() => nextUniqueId(_clock(), _idSeq++, _bills.map((b) => b.id));
}

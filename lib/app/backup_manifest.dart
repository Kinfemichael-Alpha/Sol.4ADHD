import '../core/backup/backup_manifest.dart';
import '../core/mini_app/nest_controller.dart';
import '../core/settings/app_settings.dart';
import '../mini_apps/bills/data/bill_repository.dart';
import '../mini_apps/body_doubling/data/body_double_repository.dart';
import '../mini_apps/brain_dump/data/thought_repository.dart';
import '../mini_apps/first_step/data/first_step_repository.dart';
import '../mini_apps/focus_session/data/focus_session_repository.dart';
import '../mini_apps/habits/data/checkin_repository.dart';
import '../mini_apps/habits/data/habit_repository.dart';
import '../mini_apps/move/data/move_repository.dart';
import '../mini_apps/reminders/data/reminder_repository.dart';
import '../mini_apps/reset/data/reset_repository.dart';
import '../mini_apps/today/data/today_repository.dart';
import '../mini_apps/wins/data/win_repository.dart';

/// The app layer owns this list because `core/` must not import mini apps.
BackupManifest buildBackupManifest() => const BackupManifest(
      [
        BackupEntry(NestController.installedKey, BackupEntryKind.list),
        BackupEntry(NestController.onboardedKey, BackupEntryKind.bool),
        BackupEntry(AppSettings.themeModeKey, BackupEntryKind.string),
        BackupEntry(ThoughtRepository.key, BackupEntryKind.list),
        BackupEntry(FirstStepRepository.taskKey, BackupEntryKind.string),
        BackupEntry(FirstStepRepository.stepsKey, BackupEntryKind.list),
        BackupEntry(FirstStepRepository.indexKey, BackupEntryKind.string),
        BackupEntry(FirstStepRepository.startedKey, BackupEntryKind.bool),
        BackupEntry(HabitRepository.itemsKey, BackupEntryKind.list),
        BackupEntry(HabitRepository.logKey, BackupEntryKind.list),
        BackupEntry(CheckinRepository.key, BackupEntryKind.string),
        BackupEntry(MoveRepository.key, BackupEntryKind.list),
        BackupEntry(ReminderRepository.key, BackupEntryKind.list),
        BackupEntry(WinRepository.key, BackupEntryKind.list),
        BackupEntry(BillRepository.key, BackupEntryKind.list),
        BackupEntry(BodyDoubleRepository.key, BackupEntryKind.list),
        BackupEntry(FocusSessionRepository.key, BackupEntryKind.list),
        BackupEntry(ResetRepository.key, BackupEntryKind.list),
        BackupEntry(TodayRepository.key, BackupEntryKind.list),
      ],
      schemaVersion: 1,
    );

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:izin_app/src/features/app_update/application/app_update_service.dart';
import 'package:izin_app/src/features/student_profile/application/student_profile_service.dart';
import 'package:izin_app/src/features/student_profile/domain/models/saved_student_profile_model.dart';

void main() {
  group('AppUpdateService Tests', () {
    test('isRemoteVersionNewer correctly detects newer versions', () {
      expect(
        AppUpdateService.isRemoteVersionNewer(
          remoteTag: 'v1.1.2',
          localVersion: '1.1.1',
        ),
        isTrue,
      );
      expect(
        AppUpdateService.isRemoteVersionNewer(
          remoteTag: 'v1.0.0',
          localVersion: '1.1.2',
        ),
        isFalse,
      );
      expect(
        AppUpdateService.isRemoteVersionNewer(
          remoteTag: 'v1.1.2',
          localVersion: '1.1.2',
        ),
        isFalse,
      );
    });

    test('checkIsForceUpdate correctly detects urgent releases', () {
      expect(
        AppUpdateService.checkIsForceUpdate(
          title: '[URGENT] Release v1.1.2',
          body: 'Pembaruan ini wajib',
        ),
        isTrue,
      );
      expect(
        AppUpdateService.checkIsForceUpdate(
          title: 'Release v1.1.2',
          body: 'Fitur baru tanpa kata kunci darurat',
        ),
        isFalse,
      );
    });
  });

  group('StudentProfileService Tests', () {
    test('getActiveProfile returns null when no profile saved yet', () async {
      SharedPreferences.setMockInitialValues({});
      final service = StudentProfileService();
      final profile = await service.getActiveProfile();

      expect(profile, isNull);
    });

    test('saveProfile and setActiveProfileId persist user profile', () async {
      SharedPreferences.setMockInitialValues({});
      final service = StudentProfileService();
      const userProfile = SavedStudentProfileModel(
        id: 'profile_1',
        nama: 'Budi Santoso',
        nim: '260558301234',
        prodi: 'TRPL',
        noHp: '08123456789',
        isDefault: true,
      );
      await service.saveProfile(userProfile);
      await service.setActiveProfileId(userProfile.id);

      final loaded = await service.getActiveProfile();
      expect(loaded, isNotNull);
      expect(loaded!.nama, 'Budi Santoso');
      expect(loaded.noHp, '08123456789');
    });
  });
}

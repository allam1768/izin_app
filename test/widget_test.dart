import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:izin_app/src/features/app_update/application/app_update_service.dart';
import 'package:izin_app/src/features/student_profile/application/student_profile_service.dart';

void main() {
  group('AppUpdateService Tests', () {
    test('isRemoteVersionNewer correctly detects newer versions', () {
      expect(
        AppUpdateService.isRemoteVersionNewer(
          remoteTag: 'v1.1.1',
          localVersion: '1.0.0',
        ),
        isTrue,
      );
      expect(
        AppUpdateService.isRemoteVersionNewer(
          remoteTag: 'v1.0.0',
          localVersion: '1.1.1',
        ),
        isFalse,
      );
      expect(
        AppUpdateService.isRemoteVersionNewer(
          remoteTag: 'v1.1.1',
          localVersion: '1.1.1',
        ),
        isFalse,
      );
    });

    test('checkIsForceUpdate correctly detects urgent releases', () {
      expect(
        AppUpdateService.checkIsForceUpdate(
          title: '[URGENT] Release v1.1.1',
          body: 'Pembaruan ini wajib',
        ),
        isTrue,
      );
      expect(
        AppUpdateService.checkIsForceUpdate(
          title: 'Release v1.1.1',
          body: 'Fitur baru tanpa kata kunci darurat',
        ),
        isFalse,
      );
    });
  });

  group('StudentProfileService Tests', () {
    test('getActiveProfile creates default profile without recursion', () async {
      SharedPreferences.setMockInitialValues({});
      final service = StudentProfileService();
      final profile = await service.getActiveProfile();

      expect(profile, isNotNull);
      expect(profile!.nama, 'Allam Permata Putra');
      expect(profile.prodi, 'TRPL');
    });
  });
}

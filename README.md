
NOTICE BOARD
Flutter Assessment - "Notice 101"
==============================================

A single-screen school notice board built in Flutter. Students see notices, unread ones stand out, 
and tapping a notice opens it in place and marks it read straight away. If the save fails, the notice goes back to unread and a
snackbar offers Retry(Retry Snackbar will not disappear automatically because we need to test retry button working or not). 
Keep setting button to work in English and Bangla language, in light and dark mode.

CONTENTS
------------------------------------
1. How to run
2. Trying each state
3. Features
4. Project structure
5. Key decisions
6. What I cut
7. With more time
8. AI usage log

1. HOW TO RUN
------------------------------------
Prerequisites:
- Flutter 3.44.8 (Dart 3.12.2) or any later stable release.
- A connected Android/iOS physical device or emulator/simulator

First clone the project in your device and then
Step 1. Get the packages
flutter pub get

Step 2. Run the app
flutter run

Notes:
- No API keys, .env files, or external backend are required. Dio requests are intercepted locally by MockNoticesApi 
- (lib/features/notices/data/mock_notices_api.dart) and served from assets/mock/notices.json.
- Keep internet enabled on the test device/emulator for normal loading; 
- MockNoticesApi checks NetworkInfo.isConnected() so user can test the error state by turning internet off.

2. TRYING EACH STATE


All debug switches are in: lib/core/debug/debug_flags.dart

LOADING
Start the app or pull to refresh. The mock API waits 5 seconds, so the
skeleton stays on screen(used simmer to show skeleton).

EMPTY
Set DebugFlags.emptyResponse = true and hot restart.
To see "You're all caught up", tap Mark all read, then choose the
Unread filter.

ERROR
Turn off Wi-Fi and mobile data, then hot restart. The error message and
Retry button appear. Turn the internet back on and tap Retry.
Another way: set DebugFlags.failNextLoad = true.

SAVE FAILED (ROLLBACK)
Set DebugFlags.failNextSave = true, then open an unread notice. It turns
read at once, then rolls back to unread with a Retry snackbar. Or user can turn off the internet connection 
and try to read it will roll back to unread and show a retry snackbar.





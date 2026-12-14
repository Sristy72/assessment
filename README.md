
NOTICE BOARD
Flutter Assessment - "Notice 101"
==============================================

A single-screen school notice board built in Flutter. Students see notices, unread ones stand out, 
and tapping a notice opens it in place and marks it read straight away. If the save fails, the notice goes back to unread and a
snackbar offers Retry(Retry Snackbar will not disappear automatically because we need to test retry button working or not). 
Keep setting button to work in English and Bangla language, in light and dark mode.

[screen recording](https://drive.google.com/file/d/1xR7T1dGqyFmhYkzJ1V5kN_nT62M-SsdH/view?usp=sharing)

[screenshots](https://drive.google.com/drive/folders/1peJjshWmA17u-O2-Z9nLmQFJF9S23Irk?usp=sharing)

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


Required Features
I have done all the required features.
    - Showing Notices list, Unread notices first.
    - All and Unread filter chips(with unread count badge).
    - Tap a notice to expand it in place. There is no detail screen.
    - Opening an unread notice marks it read at once.
    - Mark all read, also optimistic. On failure it rolls back only the
      notices it changed.
    - Failed saves roll back and show a snackbar with Retry.
    - Double taps are ignored while a save is in progress.
    - Pull to refresh, skeleton loading, empty state, error state with Retry.
    - Read state survives an app restart because of local storage.
    - In Settings i keep English and Bangla, light and dark theme.

Bonus Features
    - Category filter chips: Classes, Exams, General.
    - Swipe a card to mark it read or unread, with Undo(swipe work horizontally from left or right side).
    - "Open link" attachment chip when a notice has a link.

Key Decisions

1) Riverpod with codegen, kept small.Small providers handle the selected filter, the open card, the failed ids, the
   unread count and the visible list. AsyncValue gives loading, error and data states.

2) Screens never import the data layer. The domain declares noticeRepositoryProvider, and main.dart overrides it
   with NoticeRepositoryImpl. The presentation layer only knows the interface.

3) Mock API as a Dio interceptor
   MockNoticesApi answers the brief's endpoints from
   assets/mock/notices.json:
   GET  /notices
   GET  /notices?filter=unread
   POST /notices/{id}/read
   POST /notices/read-all

4) One extra endpoint for Undo
   I added POST /notices/{id}/unread so swipe-to-unread and Undo can save.

5) The read status is saved in two places:
  i. Mock API: Keeps the updated read status in memory, so the next time we fetch the notices, it shows the latest status.
  ii. Local storage (Hive): Saves the read status on the device only after the API successfully updates it. 
       If the API update fails, nothing is saved locally. This prevents incorrect data from being stored.

6) Delays
   The brief mentions both 0.5 seconds and 5 seconds. Loads wait 5 seconds
   so the skeleton is easy to check. Saves wait 0.5 seconds.

7) Real offline check
   The mock data is local, so turning off the internet would change nothing on its own. 
   The mock API checks the connection first, so the error state appears when the device is offline, 
   as the brief describes.

8) Unread does not rely on colour alone. An unread notice has a "New" label, a bold title, a filled icon.

9) Used the mentioned colour

10) Built on my own core
    I kept my existing core folder (theme, ApiClient, Hive storage,
    snackbar, empty and error widgets) and adapted it instead of starting
    from scratch.

WHAT I CUT
 - Settings has only language and theme. Saving the language but not the theme. 
   By restarting app theme will be light.
 - Real dates. The mock JSON gives only a time ("09:45:00"), so every
   notice is shown as published today.
 - In the dark mode ui is not much user friendly
 - When swiping a notice in either direction, the same Mark as Read/Unread option appears. 
   I want to keep the Delete option on one side. 

WITH MORE TIME
 - Save the theme choice
 - Failed saves automatically when the connection comes back.
 - Add pagination.
 - I will make the UI more user friendly in the dark theme.
 - Keep delete and read or unread option when swiping

AI USAGE LOG
  - Read this assessment and describe me what to do
  - Make me UI so that i can use all the size, colour and text
  - I have worded with getx and bloc state management so describe me the riverpod state management that 
    i need to use in this project so that i can complete the project.
  - Make me the riverpod state management for my project and 
  - give me proper direction how i can implement this in my project.
  - Add the swipe feature in the notice
  - keep the unread notice first
  - add class, exams and general also in the filter
  - I have experience working with real server APIs, so how can I work efficiently with a mock API and 
    how i can organize the file and folder.


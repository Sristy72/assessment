/// The brief's debug switch: "makes the next load or save fail once".
///
/// Set one to true here, hot restart, and the next load or save fails once,
/// so you can see the error state or the rollback. Each "fail" flag turns
/// itself off after it fires. `emptyResponse` shows the empty state.
class DebugFlags {
  static bool failNextLoad = false;
  static bool failNextSave = false;
  static bool emptyResponse = false;
}

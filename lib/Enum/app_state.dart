enum AppState {
  /// The initial state of the app before any data is loaded or actions are taken.
  initial,

  /// Indicates that data is being fetched or some operation is in progress.
  loading,

  /// Represents the state where the data or content is successfully fetched and ready to be displayed.
  loaded,

  success,

  loginSuccess,

  registerSuccess,

  /// Indicates that something went wrong during data fetching or an operation.
  error,

  ///
  warning,

  ///
  info,

  /// This state is used when data fetch is successful, but there are no results to display.
  empty,

  /// This state is when the app is running without any specific loading, error, or success state.
  idle,

  /// Represents the state when the user is logged in and authenticated.
  authenticated,

  /// Represents the state when the user is logged out or not authenticated.
  unauthenticated,

  /// Represents the state when an authentication request is in progress.
  authenticating,

  /// Represents the state when there's no internet connection.
  noInternet,

  /// Represents the state when a background task or process is actively running.
  running,

  /// Represents the state when there's no user input in a form or input field.
  emptyInput,

  /// Represents the state when permission for a certain feature or action is denied.
  permissionDenied,

  /// Represents the current navigation state or active screen/page.
  navigation,

  /// Represents the state when the app is in the process of resetting or clearing data.
  resetting,
}

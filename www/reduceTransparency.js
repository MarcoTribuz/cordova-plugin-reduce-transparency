var exec = require('cordova/exec');

/** Calls success(boolean) now and on every change of the setting. */
exports.watch = function (success, error) {
  exec(function (enabled) { success(!!enabled); }, error, 'ReduceTransparency', 'watch', []);
};

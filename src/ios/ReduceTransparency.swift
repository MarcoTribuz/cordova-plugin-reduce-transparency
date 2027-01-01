import UIKit

/// WKWebView has no `prefers-reduced-transparency`: this reports the setting instead.
@objc(ReduceTransparency) class ReduceTransparency: CDVPlugin {
    private var callbackId: String?

    @objc(watch:)
    func watch(command: CDVInvokedUrlCommand) {
        callbackId = command.callbackId
        NotificationCenter.default.removeObserver(self, name: UIAccessibility.reduceTransparencyStatusDidChangeNotification, object: nil)
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(send),
            name: UIAccessibility.reduceTransparencyStatusDidChangeNotification,
            object: nil
        )
        send()
    }

    @objc private func send() {
        guard let callbackId = callbackId else { return }
        let result = CDVPluginResult(status: CDVCommandStatus_OK, messageAs: UIAccessibility.isReduceTransparencyEnabled)
        result?.setKeepCallbackAs(true)
        commandDelegate.send(result, callbackId: callbackId)
    }

    // The page was reloaded: its callback no longer exists.
    override func onReset() {
        callbackId = nil
    }
}

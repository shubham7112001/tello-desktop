import Cocoa
import FlutterMacOS
import bitsdojo_window_macos
import SwiftUI
import LaunchAtLogin

class MainFlutterWindow: BitsdojoWindow {


  override func bitsdojo_window_configure() -> UInt {
    hideTitleBar();
    // openWindow();
  return BDW_CUSTOM_FRAME | BDW_HIDE_ON_STARTUP
}

// struct ContentView: View {
//     var body: some View {
//         Text("Hello, World!")
//             .frame(maxWidth: .infinity, maxHeight: .infinity)
//         Button(action: {openWindow()}) { Text("SETTINGS")}
//         Spacer()
//     }
// }

    func hideTitleBar() {
        guard let window = NSApplication.shared.windows.first else { assertionFailure(); return }
        window.standardWindowButton(.closeButton)?.isHidden = true
        window.standardWindowButton(.miniaturizeButton)?.isHidden = true
        window.standardWindowButton(.zoomButton)?.isHidden = true
    }

//     func openWindow() {
//     let window = NSWindow()
//     let contentView = ContentView()
//     window.aspectRatio = NSSize(width: 500, height: 500)
//     window.contentViewController = NSHostingController(rootView: contentView)
//     window.makeKey()
// }

// class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true);
    // let window = NSWindow()
    // let contentView = ContentView()
    // window.aspectRatio = NSSize(width: 500, height: 500)
    // window.contentViewController = flutterViewController;
    // window.makeKey()
      
      FlutterMethodChannel(
            name: "launch_at_startup", binaryMessenger: flutterViewController.engine.binaryMessenger
          )
          .setMethodCallHandler { (_ call: FlutterMethodCall, result: @escaping FlutterResult) in
            switch call.method {
            case "launchAtStartupIsEnabled":
              result(LaunchAtLogin.isEnabled)
            case "launchAtStartupSetEnabled":
              if let arguments = call.arguments as? [String: Any] {
                LaunchAtLogin.isEnabled = arguments["setEnabledValue"] as! Bool
              }
              result(nil)
            default:
              result(FlutterMethodNotImplemented)
            }
          }


    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }
}

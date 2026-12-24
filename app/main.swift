import UIKit
import WebKit

final class WebController: UIViewController {
  private let web = WKWebView(frame: .zero)

  override func viewDidLoad() {
    super.viewDidLoad()
    web.frame = view.bounds
    view.addSubview(web)
    web.load(URLRequest(url: URL(string: "http://127.0.0.1:4599/")!))
  }
}

final class AppDelegate: UIResponder, UIApplicationDelegate {
  var window: UIWindow?

  func application(_ application: UIApplication, didFinishLaunchingWithOptions options: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
    window = UIWindow(frame: UIScreen.main.bounds)
    window?.rootViewController = WebController()
    window?.makeKeyAndVisible()
    return true
  }
}

UIApplicationMain(CommandLine.argc, CommandLine.unsafeArgv, nil, NSStringFromClass(AppDelegate.self))

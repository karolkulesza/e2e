import UIKit

let base = URL(string: "http://127.0.0.1:4599")!

final class SignInController: UIViewController {
  private let status = UILabel()

  override func viewDidLoad() {
    super.viewDidLoad()
    view.backgroundColor = .white
    let button = UIButton(type: .system, primaryAction: UIAction(title: "Sign in") { [weak self] _ in self?.signIn() })
    button.accessibilityIdentifier = "sign-in"
    button.frame = CGRect(x: 20, y: 120, width: 320, height: 50)
    status.accessibilityIdentifier = "status"
    status.frame = CGRect(x: 20, y: 200, width: 320, height: 50)
    view.addSubview(button)
    view.addSubview(status)
    refresh()
  }

  private func refresh() {
    let signedIn = HTTPCookieStorage.shared.cookies(for: base)?.contains { $0.name == "sid" } == true
    status.text = signedIn ? "signed in" : "signed out"
  }

  private func signIn() {
    URLSession.shared.dataTask(with: base.appendingPathComponent("login")) { _, _, _ in
      DispatchQueue.main.async { self.refresh() }
    }.resume()
  }
}

final class AppDelegate: UIResponder, UIApplicationDelegate {
  var window: UIWindow?

  func application(_ application: UIApplication, didFinishLaunchingWithOptions options: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
    window = UIWindow(frame: UIScreen.main.bounds)
    window?.rootViewController = SignInController()
    window?.makeKeyAndVisible()
    return true
  }
}

UIApplicationMain(CommandLine.argc, CommandLine.unsafeArgv, nil, NSStringFromClass(AppDelegate.self))

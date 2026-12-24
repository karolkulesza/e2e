import UIKit

let group = "group.dev.example.grouplogin"

final class LoginController: UIViewController {
  private let own = UILabel()
  private let shared = UILabel()
  private let file = UILabel()
  private var tokenFile: URL {
    FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: group)!.appendingPathComponent("token")
  }

  override func viewDidLoad() {
    super.viewDidLoad()
    view.backgroundColor = .systemBackground
    let button = UIButton(type: .system, primaryAction: UIAction(title: "Sign in") { [weak self] _ in self?.signIn() })
    let stack = UIStackView(arrangedSubviews: [own, shared, file, button])
    stack.axis = .vertical
    stack.spacing = 24
    stack.frame = CGRect(x: 40, y: 140, width: 300, height: 260)
    view.addSubview(stack)
    if CommandLine.arguments.contains("--sign-in") { signIn() }
    show()
  }

  private func signIn() {
    UserDefaults.standard.set("ada", forKey: "user")
    UserDefaults(suiteName: group)!.set("ada", forKey: "user")
    try! "ada".write(to: tokenFile, atomically: true, encoding: .utf8)
    show()
  }

  private func show() {
    own.text = "App defaults: \(UserDefaults.standard.string(forKey: "user") ?? "nobody")"
    shared.text = "Group defaults: \(UserDefaults(suiteName: group)!.string(forKey: "user") ?? "nobody")"
    file.text = "Group file: \((try? String(contentsOf: tokenFile, encoding: .utf8)) ?? "nobody")"
  }
}

final class AppDelegate: UIResponder, UIApplicationDelegate {
  var window: UIWindow?

  func application(_ application: UIApplication, didFinishLaunchingWithOptions options: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
    window = UIWindow(frame: UIScreen.main.bounds)
    window?.rootViewController = LoginController()
    window?.makeKeyAndVisible()
    return true
  }
}

UIApplicationMain(CommandLine.argc, CommandLine.unsafeArgv, nil, NSStringFromClass(AppDelegate.self))

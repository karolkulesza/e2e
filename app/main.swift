import UIKit

@main class AppDelegate: UIResponder, UIApplicationDelegate {
  var window: UIWindow?
  func application(_: UIApplication, didFinishLaunchingWithOptions _: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
    window = UIWindow(frame: UIScreen.main.bounds)
    window?.rootViewController = Screen()
    window?.makeKeyAndVisible()
    return true
  }
}

final class Screen: UIViewController, UITableViewDataSource, UITableViewDelegate {
  let last = UILabel()

  func button(_ title: String, _ button: UIButton) -> UIButton {
    button.setTitle(title, for: .normal)
    button.addAction(UIAction { [last] _ in last.text = "pressed \(title)" }, for: .touchUpInside)
    return button
  }

  override func viewDidLoad() {
    view.backgroundColor = .systemBackground
    last.text = "pressed nothing"
    last.accessibilityIdentifier = "last"
    let table = UITableView()
    table.dataSource = self
    table.delegate = self
    table.heightAnchor.constraint(equalToConstant: 300).isActive = true
    let column = UIStackView(arrangedSubviews: [
      last, button("Sign in", UIButton(type: .system)), button("Padded", UIButton(configuration: .filled())), table,
    ])
    column.axis = .vertical
    column.alignment = .center
    column.spacing = 20
    column.translatesAutoresizingMaskIntoConstraints = false
    view.addSubview(column)
    NSLayoutConstraint.activate([
      column.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
      column.widthAnchor.constraint(equalTo: view.widthAnchor), table.widthAnchor.constraint(equalTo: view.widthAnchor),
    ])
  }

  func tableView(_: UITableView, numberOfRowsInSection _: Int) -> Int { 3 }

  func tableView(_: UITableView, cellForRowAt path: IndexPath) -> UITableViewCell {
    let cell = UITableViewCell()
    cell.textLabel?.text = "Mail \(path.row)"
    return cell
  }

  func tableView(_: UITableView, trailingSwipeActionsConfigurationForRowAt _: IndexPath) -> UISwipeActionsConfiguration? {
    UISwipeActionsConfiguration(actions: [
      UIContextualAction(style: .normal, title: "Archive") { [last] _, _, done in last.text = "pressed Archive"; done(true) },
    ])
  }
}

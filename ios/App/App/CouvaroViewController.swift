import UIKit
import WebKit
import Capacitor

/// Native features around each company's tools:
/// swipe from the edge to go back or forward, shake the phone for the Couvaro menu,
/// and the Home Screen quick action "Switch company".
final class CouvaroViewController: CAPBridgeViewController {
    static let switchCompany = Notification.Name("CouvaroSwitchCompany")
    /// Set when the app was opened from the "Switch company" quick action before this screen existed.
    static var switchOnLoad = false

    private let gold = UIColor(red: 0.76, green: 0.63, blue: 0.37, alpha: 1)

    override func capacitorDidLoad() {
        super.capacitorDidLoad()
        guard let webView = webView else { return }
        webView.allowsBackForwardNavigationGestures = true
        webView.allowsLinkPreview = false
        view.tintColor = gold
        NotificationCenter.default.addObserver(self, selector: #selector(openCompanies), name: Self.switchCompany, object: nil)
        if Self.switchOnLoad {
            Self.switchOnLoad = false
            DispatchQueue.main.async { self.openCompanies() }
        }
    }

    override var canBecomeFirstResponder: Bool { true }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        becomeFirstResponder()
    }

    override func motionEnded(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {
        guard motion == .motionShake else { return super.motionEnded(motion, with: event) }
        showMenu()
    }

    private func showMenu() {
        guard presentedViewController == nil else { return }
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        let sheet = UIAlertController(title: "Couvaro Manager", message: nil, preferredStyle: .actionSheet)
        sheet.addAction(UIAlertAction(title: "Switch company", style: .default) { _ in self.openCompanies() })
        sheet.addAction(UIAlertAction(title: "Reload this page", style: .default) { _ in self.webView?.reload() })
        if webView?.canGoBack == true {
            sheet.addAction(UIAlertAction(title: "Go back", style: .default) { _ in self.webView?.goBack() })
        }
        sheet.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        if let pop = sheet.popoverPresentationController {
            pop.sourceView = view
            pop.sourceRect = CGRect(x: view.bounds.midX, y: view.bounds.midY, width: 0, height: 0)
            pop.permittedArrowDirections = []
        }
        present(sheet, animated: true)
    }

    /// Back to the company sign-in screen that ships inside the app.
    @objc func openCompanies() {
        guard let url = URL(string: "capacitor://localhost/index.html?switch=1") else { return }
        UISelectionFeedbackGenerator().selectionChanged()
        webView?.load(URLRequest(url: url))
    }
}

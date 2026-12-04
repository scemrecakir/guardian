import UIKit
import SafariServices

final class GuardianViewController: UIViewController {
    private let serviceURL = URL(string: "https://guardianajans.com/GCLbaby/")!
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 0.96, green: 0.97, blue: 0.98, alpha: 1)
        let title = UILabel()
        title.text = "Guardian Baby"
        title.font = .systemFont(ofSize: 25, weight: .semibold)
        title.textColor = UIColor(red: 0.20, green: 0.31, blue: 0.39, alpha: 1)
        title.textAlignment = .center
        title.translatesAutoresizingMaskIntoConstraints = false
        let subtitle = UILabel()
        subtitle.text = "Güvenli canlı bağlantı"
        subtitle.font = .systemFont(ofSize: 14)
        subtitle.textColor = .darkGray
        subtitle.textAlignment = .center
        subtitle.translatesAutoresizingMaskIntoConstraints = false
        let button = UIButton(type: .system)
        button.setTitle("Guardian Baby'yi Aç", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        button.backgroundColor = UIColor(red: 0.48, green: 0.68, blue: 0.73, alpha: 1)
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 14
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(openService), for: .touchUpInside)
        [title, subtitle, button].forEach { view.addSubview($0) }
        NSLayoutConstraint.activate([
            title.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            title.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -55),
            subtitle.topAnchor.constraint(equalTo: title.bottomAnchor, constant: 10),
            subtitle.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button.topAnchor.constraint(equalTo: subtitle.bottomAnchor, constant: 32),
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button.widthAnchor.constraint(equalToConstant: 240),
            button.heightAnchor.constraint(equalToConstant: 52)
        ])
    }
    @objc private func openService() {
        present(SFSafariViewController(url: serviceURL), animated: true)
    }
}
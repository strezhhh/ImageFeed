//
//  WebViewViewController.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 01.10.2026.
//

import UIKit
import WebKit
import Logging

final class WebViewViewController: UIViewController {
    
    // MARK: - IBOutlets
    
    @IBOutlet private var webView: WKWebView!
    @IBOutlet private var progressView: UIProgressView!
    
    // MARK: - Properties
    
    weak var delegate: WebViewViewControllerDelegate?
    var presenter: WebViewPresenterProtocol?

    
    // MARK: - Private Properties
    
    private let authViewControllerIdentifier = "AuthViewController"
    private var oAuth2Service: OAuth2Service?
    private let nameNavBackButton = "nav_back_button"
    private let colorNavBackButton = "YP Black"
    private var estimatedProgressObservation: NSKeyValueObservation?
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        webView.accessibilityIdentifier = "UnsplashWebView"

        presenterViewDidLoad()
        setupNavigationDelegate()
        configureBackButton()
        addObserver()
    }
    
    // MARK: - Methods
    
    func setProgressValue(_ newValue: Float) {
        progressView.progress = newValue
    }
    
    func setProgressHidden(_ isHidden: Bool) {
        progressView.isHidden = isHidden
    }
    
    // MARK: - Private Methods
    
    private func setupNavigationDelegate() {
        webView.navigationDelegate = self
    }
    
    private func presenterViewDidLoad() {
        guard let presenter else {
            return
        }
        presenter.viewDidLoad()
    }
    
    // MARK: - KVO
    
    // Метод подпишет webView на estimatedProgress
    private func addObserver() {
        estimatedProgressObservation = webView.observe(
            \.estimatedProgress,
             options: [.new],
             changeHandler: {_, change in
                 guard
                    let presenter = self.presenter,
                    let newValue = change.newValue
                 else {
                     print(change)
                     return }
                 presenter.didUpdateProgressValue(newValue)
             })
    }
    
    
    // Метод кастомизации кнопки UIBarButtonItem
    private func configureBackButton() {
        let backButton = UIBarButtonItem(
            image: UIImage(named: nameNavBackButton),
            style: .plain,
            target: self,
            action: #selector(backButtonTapped)
        )
        
        backButton.tintColor = UIColor(named: colorNavBackButton)
        navigationItem.leftBarButtonItem = backButton
    }
    
    @objc private func backButtonTapped() {
        delegate?.webViewViewControllerDidCancel(self)
    }
    
}

// MARK: - Extension WebViewViewController: WKNavigationDelegate

extension WebViewViewController: WKNavigationDelegate {
    
    // MARK: - Methods
    
    // Метод вызывается когда после действий пользователя WKWebView пытается загрузить новую страницу,
    // например, пользователь успешно авторизовался
    func webView(
        _ webView: WKWebView,
        decidePolicyFor navigationAction: WKNavigationAction,
        decisionHandler: @escaping (WKNavigationActionPolicy) -> Void
    ) {
        if let code = code(from: navigationAction) {
            // сообщаем делегату, что код для формирования POST запроса успешно получен
            delegate?.webViewViewController(self, didAuthenticateWithCode: code)
            decisionHandler(.cancel)
        } else {
            decisionHandler(.allow)
        }
    }
    
    // MARK: - Private Methods
    
    // Метод возвращает код авторизации, если он получен
    private func code(from navigationAction: WKNavigationAction) -> String? {
        if let url = navigationAction.request.url {
            guard let presenter else { return nil }
            return presenter.code(from: url)
        } else {
            return nil
        }
    }
    
}

// MARK: - Extension WebViewViewController: WebViewViewControllerProtocol

extension WebViewViewController: WebViewViewControllerProtocol {

    // MARK: - Delegate Properties
    func didSetDelegate(_ delegate: WebViewViewControllerDelegate?) {
        self.delegate = delegate
    }
    
    func load(request: URLRequest) {
        webView.load(request)
    }
}



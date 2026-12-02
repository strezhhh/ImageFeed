//
//  WebViewPresenter.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 27.11.2026.
//

import Foundation
import Logging
import WebKit


final class WebViewPresenter {

    // MARK: - Properties
    
    weak var view: WebViewViewControllerProtocol?
    
    // MARK: - Private Properties
    
    private let authHelper: AuthHelperProtocol

    // MARK: - Initialization
    
    init(
        authHelper: AuthHelperProtocol
    ) {
        self.authHelper = authHelper
    }

}

// MARK: - Extensions WebViewPresenter: WebViewPresenterProtocol

extension WebViewPresenter: WebViewPresenterProtocol {
    
    func viewDidLoad() {
        guard let request = authHelper.authRequest() else {
            Applogger.error("ошибка создания request")
            return
        }
        guard let view else {
            Applogger.error("ошибка создания view")
            return
        }
        didUpdateProgressValue(0)
        view.load(request: request)
    }
    
    func didUpdateProgressValue(_ newValue: Double) {
        let newProgressValue = Float(newValue)
        print(newValue)
        guard let view else { return }
        view.setProgressValue(newProgressValue)
        
        let shouldHiddenProgress = shouldHideProgress(for: newProgressValue)
        view.setProgressHidden(shouldHiddenProgress)
    }
    
    private func shouldHideProgress(for value: Float) -> Bool {
        abs(value - 1.0) <= 0.0001
    }
    
    // Метод возвращает код авторизации, если он получен
    func code(from url: URL) -> String? {
        authHelper.code(from: url)
    }
    
}

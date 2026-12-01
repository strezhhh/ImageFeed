//
//  ViewController.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 05.09.2026.
//

import UIKit
import Logging
import Kingfisher


final class ImagesListViewController: UIViewController {
    
    // MARK: - IBOutlets
    
    @IBOutlet private var tableView: UITableView!
    
    // MARK: - Properties
    
    var presenter: ImagesListPresenterProtocol?
    
    // MARK: - Private Properties
    
    private lazy var dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        formatter.timeStyle = .none
        formatter.locale = Locale(identifier: "ru_RU")
        return formatter
    }()
    
    private let isoFormatter = ISO8601DateFormatter()
    
    // переменная хранит название мокового ресурса
    private let showSingleImageSegueIdentifier = "ShowSingleImage"
    
    private let placeholderIcon = "placeholderIcon"
    
    private let alertPresenter = AlertPresenter.shared
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        intiPresenter()
        presenter?.viewDidLoad()
    }
    
    // MARK: - Override Methods
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == showSingleImageSegueIdentifier {
            guard
                let viewController = segue.destination as? SingleImageViewController,
                let indexPath = sender as? IndexPath
                    else {
                Applogger.error("Ошибка перехода по segue: showSingleImageSegueIdentifier")
                assertionFailure("ImagesListViewController.prepare: Ошибка перехода по segue: showSingleImageSegueIdentifier")
                return
            }
            guard let presenter else { return }
            let largeImageURL = presenter.largeImageURL(at: indexPath.row)
            viewController.largeImageURL = largeImageURL
        } else {
            super.prepare(for: segue, sender: sender)
        }
    }
    
    // MARK: - Private Methods
    
    private func intiPresenter () {
        if presenter == nil {
            presenter = ImagesListPresenter()
            presenter?.view = self
        }
    }
    
    private func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.contentInset = UIEdgeInsets(top: 12, left: 0, bottom: 12, right: 0)
    }
    
}

// MARK: - Extension ImagesListViewController: ImagesListViewController

extension ImagesListViewController {
    
    func configCell(for cell: ImagesListCell, with photo: Photo) {
        cell.dateLabel.text = ""
        if let createdAt = photo.createdAt,
           let date = isoFormatter.date(from: createdAt) {
            cell.dateLabel.text = dateFormatter.string(from: date)
        }
        cell.setIsLiked(photo.isLiked)
        guard let imageUrl = URL(string: photo.thumbImageURL) else {
            Applogger.error("Ошибка создания URL")
            return
        }
        cell.imageCell.contentMode = .center
        cell.imageCell.kf.indicatorType = .activity
        cell.imageCell.kf.setImage(with: imageUrl,
                                   placeholder: UIImage(named: placeholderIcon),
                                   options: [
                                   ]) {result in
                                       switch result {
                                       case .success(_):
                                           cell.imageCell.contentMode = .scaleAspectFill
                                       case .failure(let error):
                                           Applogger.error("ошибка создания экземпляра реквеста: \(error.localizedDescription)")
                                       }
                                   }
    }
    
}

// MARK: - Extension ImagesListViewController: UITableViewDataSource

extension ImagesListViewController: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return presenter?.photosCount() ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: ImagesListCell.reuseIdentifier, for: indexPath)
        guard
            let imageListCell = cell as? ImagesListCell,
            let photo = presenter?.photosByIndex(index: indexPath.row)
                else {
            return UITableViewCell()
        }
        configCell(for: imageListCell, with: photo/*photos[indexPath.row]*/)
        imageListCell.delegate = self
        return imageListCell
    }
    
}

// MARK: - Extension ImagesListViewController: UITableViewDelegate

extension ImagesListViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        performSegue(withIdentifier: showSingleImageSegueIdentifier, sender: indexPath)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        
        let imageInsets = UIEdgeInsets(top: 4, left: 16, bottom: 4, right: 16)
        let imageViewWidth = tableView.bounds.width - imageInsets.left - imageInsets.right
        return presenter?.heightForCell (
            at: indexPath.row,
            imageViewWidth: imageViewWidth,
            verticalInsets: imageInsets.top + imageInsets.bottom
        ) ?? 0
    }
    
    func tableView(
        _ tableView: UITableView,
        willDisplay cell: UITableViewCell,
        forRowAt indexPath: IndexPath
    ) {
        presenter?.willDisplayCell(at: indexPath.row)
    }
    
}

// MARK: - Extension ImagesListViewController: ImagesListCellDelegate

extension ImagesListViewController: ImagesListCellDelegate {
    
    func imageListCellDidTapLike(_ cell: ImagesListCell) {
        guard let indexPath = tableView.indexPath(for: cell) else {
            Applogger.error("ошибка обращения к индексу ячейки")
            return
        }
        UIBlockingProgressHUD.show()
        presenter?.didTapLike(at: indexPath.row)
    }
    
}

// MARK: - extension ImagesListViewController: ImagesListViewControllerProtocol

extension ImagesListViewController: ImagesListViewControllerProtocol {
    
    func updateLike(at index: Int, isLike: Bool) {
        guard
            let cell = tableView.cellForRow(at: IndexPath(row: index, section: 0)) as? ImagesListCell
                else {
            self.hideProgressHud()
            return
        }
        cell.setIsLiked(isLike)
        UIBlockingProgressHUD.dismiss()
    }
    
    func updateTableViewAnimated(indexes: [Int]) {
        let indexPaths = indexes.map {
            IndexPath(row: $0, section: 0)
        }
        tableView.performBatchUpdates {
            tableView.insertRows(at: indexPaths, with: .automatic)
        } completion: { _ in }
    }
    
    func hideProgressHud() {
        UIBlockingProgressHUD.dismiss()
    }
    
    func showAlert() {
        alertPresenter.showAlertWithMessage(
            viewController: self,
            title: "Что-то пошло не так",
            message: "Не удалось поставить или снять лайк",
            buttonText: "Ok",
            completion: {},
            secondButtonText: nil,
            secondCompletion: nil
        )
    }
    
}

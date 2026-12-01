//
//  ViewController.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 05.09.2026.
//

import UIKit
import Logging
import Kingfisher


protocol ImagesListViewControllerProtocol: AnyObject {
    
    var presenter: ImagesListPresenterProtocol? { get set }
    
    func updateTableViewAnimated(indexes: [Int])
    
    func updateLike(at index: Int, isLike: Bool)
    
    func showAlert()
    
    func hideProgressHud()
    
    
}

final class ImagesListViewController: UIViewController {
    
    // MARK: - IBOutlets
    
    @IBOutlet private var tableView: UITableView!
    
    var presenter: ImagesListPresenterProtocol?
    
    
    // MARK: - Private Properties
    
    // TODO
    // надо перенести в презентер
    private lazy var dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        formatter.timeStyle = .none
        formatter.locale = Locale(identifier: "ru_RU")
        return formatter
    }()
    
    // TODO
    // надо перенести в презентер
    private let isoFormatter = ISO8601DateFormatter()
    
    // переменная хранит название мокового ресурса
    private let showSingleImageSegueIdentifier = "ShowSingleImage"
    
    // обсервер в презентер
    //    private var imagesListServiceObserver: NSObjectProtocol?
    
    private let placeholderIcon = "placeholderIcon"
    
    private let alertPresenter = AlertPresenter.shared
    
    //    // TODO отдаем это презентеру
    //    private var imagesListService = ImagesListService()
    
    
    //    // TODO отдаем это презентеру
    //    var photos: [Photo] = []
    
    
    
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        intiPresenter()
        presenter?.viewDidLoad()
    }
    
    
    // MARK: - Private Methods
    
    // установит презентер для прода если он пустой
    private func intiPresenter () {
        if presenter == nil {
            presenter = ImagesListPresenter()
            presenter?.view = self
        }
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
    
    
    // Презентер вызовет чтобы добавить в таблицу новые строки
    func updateTableViewAnimated(indexes: [Int]) {
        let indexPaths = indexes.map {
            IndexPath(row: $0, section: 0)
        }
        tableView.performBatchUpdates {
            tableView.insertRows(at: indexPaths, with: .automatic)
        } completion: { _ in }
    }
    
    
    // оставляем
    private func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.contentInset = UIEdgeInsets(top: 12, left: 0, bottom: 12, right: 0)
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
}

// MARK: - ImagesListViewController

extension ImagesListViewController {
    
    // TODO
    // вообще забрать весь этот метод в презентер
    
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

// MARK: - UITableViewDataSource

extension ImagesListViewController: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return presenter?.photosCount() ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: ImagesListCell.reuseIdentifier, for: indexPath)
        guard
            let imageListCell = cell as? ImagesListCell,
            let photo = presenter?.photosByIndex(indexPath: indexPath)
        else {
            return UITableViewCell()
        }
        configCell(for: imageListCell, with: photo/*photos[indexPath.row]*/)
        imageListCell.delegate = self
        return imageListCell
    }
    
}

// MARK: - UITableViewDelegate

extension ImagesListViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        performSegue(withIdentifier: showSingleImageSegueIdentifier, sender: indexPath)
    }
    
    //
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


extension ImagesListViewController: ImagesListCellDelegate {
    
    // TODO
    // метод ставит лайк на фотке
    // обращается к методу imagesListService
    func imageListCellDidTapLike(_ cell: ImagesListCell) {
        guard let indexPath = tableView.indexPath(for: cell) else {
            Applogger.error("ошибка обращения к индексу ячейки")
            return
        }
        UIBlockingProgressHUD.show()
        presenter?.didTapLike(at: indexPath.row)
    }
    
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
    
}

extension ImagesListViewController: ImagesListViewControllerProtocol {
    
}

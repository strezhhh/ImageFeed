//
//  ImagesListPresenter.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 01.12.2026.
//

import UIKit
import Logging

final class ImagesListPresenter {
    
    // MARK: - Properties
    
    var view: ImagesListViewControllerProtocol?
    var photos: [Photo] = []
    
    // MARK: - Private Properties
    
    private var imagesListService = ImagesListService()
    private var imagesListServiceObserver: NSObjectProtocol?
    
    // MARK: - Lifecycles
    
    deinit {
        if let observer = imagesListServiceObserver {
            NotificationCenter.default.removeObserver(observer)
            imagesListServiceObserver = nil
        }
        print("\(self) уничтожен")
    }
    
    // MARK: - Private Methods
    
    // Присваиваем обсервер, возвращаемый функцией addObserver
    private func setupObserver() {
        imagesListServiceObserver = NotificationCenter.default
            .addObserver(
                forName: ImagesListService.didChangeNotification,
                object: imagesListService,
                queue: .main
            ) { [weak self] _ in
                guard let self else { return }
                self.prepareUpdateTableView()
            }
    }
    
    // Обновление таблицы
    private func prepareUpdateTableView() {
        let oldCount = photos.count
        let newCount = imagesListService.photos.count
        photos = imagesListService.photos
        guard oldCount != newCount else { return }
        let indexes = Array(oldCount..<newCount)
        view?.updateTableViewAnimated(indexes: indexes)
    }
    
}

// MARK: - Extension ImagesListPresenter: ImagesListPresenterProtocol

extension ImagesListPresenter: ImagesListPresenterProtocol {
    
    
    // MARK: - Methods
    
    func viewDidLoad() {
        setupObserver()
        imagesListService.fetchPhotosNextPage()
        firstUpdatePhotos()
    }
    
    func largeImageURL(at index: Int) -> String? {
        guard photos.indices.contains(index) else {
            Applogger.error("photos пуст")
            return nil
        }
        return photos[index].largeImageURL
    }
    
    func photosCount() -> Int {
        return photos.count
    }
    
    func photosByIndex(index: Int) -> Photo? {
        guard photos.indices.contains(index) else {
            Applogger.error("photos не содержит индекса: \(index)")
            return nil
        }
        return photos[index]
    }
    
    private func firstUpdatePhotos() {
        photos = imagesListService.photos
    }
    
    func willDisplayCell(at index: Int) {
        if index == photos.count - 1 {
            imagesListService.fetchPhotosNextPage()
        }
    }
    
    func heightForCell (at index: Int, imageViewWidth: CGFloat, verticalInsets: CGFloat) -> CGFloat {
        let photoSize = photos[index].size
        let imageWidth = photoSize.width
        guard imageWidth != 0 else {
            return 0
        }
        let scale = imageViewWidth / imageWidth
        let cellHeight = photoSize.height * scale + verticalInsets
        return cellHeight
    }
    
    func didTapLike(at index: Int) {
        guard photos.indices.contains(index) else {
            return
        }
        print("qwerty \(index)")
        let photo = photos[index]
        imagesListService.changeLike(
            photoId: photo.id,
            isLike: !photo.isLiked
        ) {
            [weak self] result in
            guard let self else {
                self?.view?.hideProgressHud()
                return
            }
            switch result {
            case .success:
                self.photos = self.imagesListService.photos
                let isLike = self.photos[index].isLiked
                self.view?.updateLike(at: index, isLike: isLike)
                self.view?.hideProgressHud()
            case .failure:
                Applogger.error("Не получилось поменять статус лайка")
                self.view?.showAlert()
                self.view?.hideProgressHud()
                
            }
        }
    }
}



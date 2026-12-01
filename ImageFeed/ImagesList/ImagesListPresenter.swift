//
//  ImagesListPresenter.swift
//  ImageFeed
//
//  Created by Pavel Strezh on 01.12.2026.
//

import UIKit
import Logging
import Kingfisher

protocol ImagesListPresenterProtocol: AnyObject {
    
    var view: ImagesListViewControllerProtocol? { get set }
    
    func largeImageURL(at index: Int) -> String?
    
    func photosCount() -> Int
    
    func photosByIndex(indexPath: IndexPath) -> Photo?
    
    func didTapLike(at: Int)
    
    func heightForCell (at: Int, imageViewWidth: CGFloat, verticalInsets: CGFloat) -> CGFloat
    
    func willDisplayCell(at: Int)
    
    func viewDidLoad()
    
}


final class ImagesListPresenter: ImagesListPresenterProtocol {
    
    var view: ImagesListViewControllerProtocol?
    
    private var imagesListService = ImagesListService()
    
    private var imagesListServiceObserver: NSObjectProtocol?
    
    var photos: [Photo] = []
    
    func viewDidLoad() {
        setupObserver()
        imagesListService.fetchPhotosNextPage()
        firstUpdatePhotos()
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
    
    
    
    
    func largeImageURL(at index: Int) -> String? {
        guard photos.indices.contains(index) else {
            return nil
        }
        return photos[index].largeImageURL
        
    }
    
    func photosCount() -> Int {
        return photos.count
    }
    
    func photosByIndex(indexPath: IndexPath) -> Photo? {
        guard photos.indices.contains(indexPath.row) else {
            return nil
        }
        return photos[indexPath.row]
    }
    
    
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
    
    
    deinit {
        if let observer = imagesListServiceObserver {
            NotificationCenter.default.removeObserver(observer)
            imagesListServiceObserver = nil
        }
        print("\(self) уничтожен")
    }
    
    
    // подготовимся к обновлению таблицы
    private func prepareUpdateTableView() {
        let oldCount = photos.count
        let newCount = imagesListService.photos.count
        photos = imagesListService.photos
        guard oldCount != newCount else { return }
        let indexes = Array(oldCount..<newCount)
        view?.updateTableViewAnimated(indexes: indexes)
    }

}


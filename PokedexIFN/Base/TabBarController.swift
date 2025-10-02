//
//  TabBarController.swift
//  PokedexIFN
//
//  Created by Ifan Ramadhany on 11/08/2025.
//

import UIKit

class TabBarController: UITabBarController, UINavigationControllerDelegate {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureTabBarAppearance()
        setupTabs()
    }
    
    private func configureTabBarAppearance() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = Theme.tabBarBackground
        
        let itemAppearance = appearance.stackedLayoutAppearance
        
        itemAppearance.normal.titlePositionAdjustment = UIOffset(horizontal: 0, vertical: 8)
        itemAppearance.selected.titlePositionAdjustment = UIOffset(horizontal: 0, vertical: 8)
        
        itemAppearance.normal.iconColor = Theme.tabBarUnselectedColor
        itemAppearance.normal.titleTextAttributes = [
            .foregroundColor: Theme.tabBarUnselectedColor
        ]
        
        itemAppearance.selected.iconColor = Theme.tabBarSelectedColor
        itemAppearance.selected.titleTextAttributes = [
            .foregroundColor: Theme.tabBarSelectedColor
        ]
        
        
        tabBar.standardAppearance = appearance
        if #available(iOS 15.0, *) {
            tabBar.scrollEdgeAppearance = appearance
        }
    }
    
    private func setupTabs() {
        self.viewControllers = [
            makeNavigation(viewController: createHomeTab()),
            makeNavigation(viewController: createCollectionTab())
        ]
    }
    
    private func makeNavigation(viewController: UIViewController) -> UINavigationController {
        let navigation = UINavigationController(rootViewController: viewController)
        navigation.delegate = self
        navigation.navigationBar.prefersLargeTitles = false
        return navigation
    }
    
    private func createHomeTab() -> UIViewController {
        let homeController = HomeViewController()
        homeController.tabBarItem.title = "Home"
        homeController.tabBarItem.image = UIImage(systemName: "house")
        homeController.tabBarItem.selectedImage = UIImage(systemName: "house.fill")
        return homeController
    }
    
    private func createCollectionTab() -> UIViewController {
        let collectionController = CollectionViewController()
        collectionController.tabBarItem.title = "Collection"
        collectionController.tabBarItem.image = UIImage(systemName: "book.pages")
        collectionController.tabBarItem.selectedImage = UIImage(systemName: "book.pages.fill")
        return collectionController
    }
}

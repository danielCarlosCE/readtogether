//
//  SceneDelegate.swift
//  ReadTogether
//
//  Created by Daniel Carlos Souza Carvalho on 5/30/20.
//  Copyright © 2020 danielcarlosce. All rights reserved.
//

import UIKit
import SwiftUI

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?


    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {

        let contentView = HomeView(

            currentRead: [
                BooksListHomeSection.BookViewData(title: "O Senhor dos Anéis: As duas torres", image: Image("cover1")),
                BooksListHomeSection.BookViewData(title: "O Hobbit", image: Image("cover2")),
                BooksListHomeSection.BookViewData(title: "Os testamentos", image: Image("cover3")),
            ],

            recentComments: [
                CommentsHomeSection.CommentViewData(author: "Daniel Souza",
                                                    text: "An suas viderer pro. Vis cu magna altera, ex his vivendo atomorum."),
                CommentsHomeSection.CommentViewData(author: "Ronald Robertson",
                                                    text: "Vis cu magna altera. An saa viderer pro. Ex his vivendo atomorum."),
            ],

            suggestions: [
                BooksListHomeSection.BookViewData(title: "Minha história", image: Image("cover4")),
                BooksListHomeSection.BookViewData(title: "Harry Potter e a Pedra Filosofal", image: Image("cover5")),
                BooksListHomeSection.BookViewData(title: "Extraordinário", image: Image("cover6"))
            ]

        )
        

        // Use a UIHostingController as window root view controller.
        if let windowScene = scene as? UIWindowScene {
            let window = UIWindow(windowScene: windowScene)
            window.rootViewController = UIHostingController(rootView: contentView)
            self.window = window
            window.makeKeyAndVisible()
        }
    }

    func sceneDidDisconnect(_ scene: UIScene) {
        // Called as the scene is being released by the system.
        // This occurs shortly after the scene enters the background, or when its session is discarded.
        // Release any resources associated with this scene that can be re-created the next time the scene connects.
        // The scene may re-connect later, as its session was not neccessarily discarded (see `application:didDiscardSceneSessions` instead).
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        // Called when the scene has moved from an inactive state to an active state.
        // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
    }

    func sceneWillResignActive(_ scene: UIScene) {
        // Called when the scene will move from an active state to an inactive state.
        // This may occur due to temporary interruptions (ex. an incoming phone call).
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        // Called as the scene transitions from the background to the foreground.
        // Use this method to undo the changes made on entering the background.
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        // Called as the scene transitions from the foreground to the background.
        // Use this method to save data, release shared resources, and store enough scene-specific state information
        // to restore the scene back to its current state.
    }


}


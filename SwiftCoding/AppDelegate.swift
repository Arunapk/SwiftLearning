//
//  AppDelegate.swift
//  SwiftCoding
//
//  Created by HTS-Installation on 29/02/24.
//

import UIKit
import Alamofire
import CoreData

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    
    var window: UIWindow?
    
    struct Post: Codable {
        let userId: Int
        let id: Int?
        let title: String
        let body: String
    }
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        
        window = UIWindow(frame: UIScreen.main.bounds)
        setInitialViewController(ViewController: TabbarController())
        
        //        IAPManager.shared.fetchProducts()
        // Making a GET request for posts
        //        NetworkManager.shared.request(endpoint: "/posts", method: .get, parameters: [:]}) { (result: Result<[Post], AFError>) in
        //            switch result {
        //            case .success(let posts):
        //                print("Posts: \(posts)") // Successfully received data
        //            case .failure(let error):
        //                print("Error: \(error.localizedDescription)") // Handle the error
        //            }
        //        }
        // Override point for customization after application launch.
        
        return true
    }
    
    
    func setInitialViewController(ViewController: UIViewController){
        let Navigation = UINavigationController(rootViewController: ViewController)
        window?.rootViewController = Navigation
        window?.makeKeyAndVisible()
    }
    
//    lazy var persistentContainer: NSPersistentContainer = {
//        let container = NSPersistentContainer(name: "UserDataModel")
//        container.loadPersistentStores { _, error in
//            if let error = error {
//                fatalError("Unresolved error \(error)")
//            }
//        }
//        return container
//    }()
//    
//    var context: NSManagedObjectContext {
//        return persistentContainer.viewContext
//    }
//    
//    func saveContext(){
//        let context = persistentContainer.viewContext
//        
//        if context.hasChanges{
//            do{
//                try context.save()
//            }
//            catch{
//                debugPrint(error)
//            }
//        }
//    }
    
    
    // MARK: - Core Data stack
    lazy var persistentContainer: NSPersistentContainer = {
        /*
         The persistent container for the application. This implementation
         creates and returns a container, having loaded the store for the
         application to it. This property is optional since there are legitimate
         error conditions that could cause the creation of the store to fail.
         */
        let container = NSPersistentContainer(name: "UserDataModel")
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                
                /*
                 Typical reasons for an error here include:
                 * The parent directory does not exist, cannot be created, or disallows writing.
                 * The persistent store is not accessible, due to permissions or data protection when the device is locked.
                 * The device is out of space.
                 * The store could not be migrated to the current model version.
                 Check the error message to determine what the actual problem was.
                 */
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        return container
    }()
    
    // MARK: - Core Data Saving support
    
    func saveContext () {
        let context = persistentContainer.viewContext
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
                let nserror = error as NSError
                fatalError("Unresolved error \(nserror), \(nserror.userInfo)")
            }
        }
    }
    
    
    
    //deprecated
    func application(_ application: UIApplication, shouldSaveApplicationState coder: NSCoder) -> Bool {
        return true
    }

    func application(_ application: UIApplication, shouldRestoreApplicationState coder: NSCoder) -> Bool {
        return true
    }
    
    //deprecated
    func application(_ application: UIApplication, shouldSaveSecureApplicationState coder: NSCoder) -> Bool {
        return true
    }

    
    
    




}


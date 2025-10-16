//
//  TabbarController.swift
//  SwiftCoding
//
//  Created by HTS-676 on 11/12/24.
//

import UIKit

class TabbarController: UITabBarController, UITabBarControllerDelegate {
    
    let firstPage = FirstPage()
    let secondPage = SecondViewController()
    let thirdPage = ThirdViewController()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        loadTabPage()
    }
        
    func loadTabPage(){
        firstPage.tabBarItem = UITabBarItem(tabBarSystemItem: .contacts, tag: 0)
        secondPage.tabBarItem = UITabBarItem(tabBarSystemItem: .bookmarks, tag: 1)
        thirdPage.tabBarItem = UITabBarItem(tabBarSystemItem: .history, tag: 2)
        
        viewControllers = [firstPage, secondPage, thirdPage]
        
    }

}

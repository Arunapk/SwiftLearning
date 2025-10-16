//
//  SecondViewController.swift
//  SwiftCoding
//
//  Created by Arun on 03/09/24.
//

import UIKit

class SecondViewController: UIViewController {
    
    @IBOutlet weak var addBtn: UIButton!
    @IBOutlet weak var removeBtn: UIButton!
    @IBOutlet weak var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        self.restorationIdentifier = "SecondPage"
//        self.tableView.delegate = self
//        self.tableView.dataSource = self
    }
    
    func fetchLocalData(){
        
    }

    @IBAction func nextPageAct(_ sender: Any) {
        let pageObj = ThirdViewController()
        self.navigationController?.pushViewController(pageObj, animated: true)
    }
}

//extension SecondViewController: UITableViewDelegate, UITableViewDataSource{
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        <#code#>
//    }
//    
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//        <#code#>
//    }
//    
//    
//}

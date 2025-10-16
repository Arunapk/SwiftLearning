//
//  SwiftViewController.swift
//  SwiftCoding
//  Created by HTS-Service on 20/05/24.
//

import UIKit

class SwiftViewController: UIViewController {
   
    @IBOutlet weak var ListTableView: UITableView!
    @IBOutlet weak var GradientView: UIView!
    @IBOutlet weak var GradientBTN: UIButton!
    
    var Topics : [String]? = []
    var CustomCell = "CustomCell"
    var InnerTopics : [String]? = []

    override func viewDidLoad() {
        super.viewDidLoad()
        insertTopics()
        ListTableView.register(UITableViewCell.self, forCellReuseIdentifier: CustomCell)
        
        // Do any additional setup after loading the view.
    }
    
    func insertTopics(){
        Topics?.append("The Basics")
        Topics?.append("Basic Operators")
        Topics?.append("Strings and Charectors")
        Topics?.append("Collection Type")
    }
    
    func innerTopics(){
        
    }
}
extension SwiftViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return Topics!.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = ListTableView.dequeueReusableCell(withIdentifier: CustomCell, for: indexPath)
        
        let titleLbl = UILabel(frame: CGRect(x: 10, y: 5, width: cell.contentView.frame.width, height: 20))
        titleLbl.contentMode = .center
        titleLbl.textColor = .black
        titleLbl.font = .systemFont(ofSize: 14, weight: .medium)
        titleLbl.text = Topics?[indexPath.row]
        cell.contentView.addSubview(titleLbl)
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 40
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete{
            Topics?.remove(at: indexPath.row)
        }else if editingStyle == .insert{
            let Alert = UIAlertController(title: "Add More", message: "Swift Concepts", preferredStyle: .actionSheet)
        }else{
        }
    }
    
   

}

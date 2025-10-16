//
//  SignupViewController.swift
//  SwiftCoding
//
//  Created by HTS-Installation on 01/03/24.
//

import UIKit

class SignupViewController: UIViewController {
    
    @IBOutlet var TitleViews: [UIView]!
 
    @IBOutlet weak var TitleLbl: UILabel!
    
    var titlevalues: UILabel?
    var titleArray = ["Topic1","Topic2","Topic3","Topic4","Topic5"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        
        TitleViews.enumerated().forEach({(index, title) in
            title.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(View1Tapped( _:))))
            title.tag = index
        })
        
      
        
        
        
    }
    
   
    
 
    
    @objc func View1Tapped(_ tap: UITapGestureRecognizer){
        print(tap.view?.tag as Any)
        switch tap.view?.tag {
        case 0:
            var a = 10
            var b = 20
            self.swapTwoValues(&a, &b)
            
            var ab = "Hello"
            var bc = "World"
            self.swapTwoValues(&ab, &bc)
            return
        case 1:
            print("Hellow")
            return
        case 3:
            return
        default:
            print("World")
        }
        
    }
    
    //MARK: Generics
    func swapTwoValues<T>(_ a: inout T, _ b: inout T){
        print("inValues a->\(a) b->\(b)")
        let temporaryA = a
        a = b
        b = temporaryA
        print("outvalues a->\(a) b->\(b)")
    }
    
    //MARK: Concurrency
    



}



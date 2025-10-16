//
//  ThirdViewController.swift
//  SwiftCoding
//
//  Created by Arun on 03/09/24.
//

import UIKit
import CoreData

let context = appDelegate?.persistentContainer.viewContext

class ThirdViewController: UIViewController {
    
    

    override func viewDidLoad() {
        super.viewDidLoad()
//        fetchSavedData()
        self.title = "CORE DATA"
        // Do any additional setup after loading the view.
        self.restorationIdentifier = "ThirdPage"
    }

    @IBAction func nextPageAct(_ sender: Any) {
        let pageObj = FirstPage()
        self.navigationController?.pushViewController(pageObj, animated: true)
    }
    
    @IBAction func add(_ sender: Any) {
        let context = context
        let entity = NSEntityDescription.entity(forEntityName: "Person", in: context!)!
        let newObject = NSManagedObject(entity: entity, insertInto: context)
        newObject.setValue("Arun", forKey: "id")
        newObject.setValue("Madurai", forKey: "location")
        newObject.setValue("name", forKey: "location")
        do {
            try context!.save()
        } catch {
            print("Failed to save: \(error)")
        }
        
    }
    
    @IBAction func remove(_ sender: Any) {
//        if let objectToDelete = results.first {
//            appDelegate?.context.delete(objectToDelete)
//            do {
//                try context.save()
//            } catch {
//                print("Failed to delete: \(error)")
//            }
//        }
    }
    
    func fetchSavedData(){
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Person")

        do {
            let results = try appDelegate?.context.fetch(fetchRequest)
            debugPrint("checkk -->\(results)")
//            for result in results {
//                print(result.value(forKey: "attributeName") ?? "")
//            }
        } catch {
            print("Failed to fetch: \(error)")
        }

    }
    
    //restore data
    override func decodeRestorableState(with coder: NSCoder) {
        super.decodeRestorableState(with: coder)
        print("\(String(describing: coder.value(forKey: "restore_check")))")
        
    }
    
    //preserve data
    override func encodeRestorableState(with coder: NSCoder) {
        super.encodeRestorableState(with: coder)
        coder.encode("chcek_data", forKey: "restore_check")
    }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}

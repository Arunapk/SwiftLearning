//
//  FirstPage.swift
//  SwiftCoding
//
//  Created by HTS-Installation on 29/02/24.
//

import UIKit
import StoreKit
import AssetsPickerViewController
import Photos
import SpinWheelControl

class FirstPage: UIViewController, AssetsPickerViewControllerDelegate,  SpinWheelControlDataSource, SpinWheelControlDelegate {
    
//    let colorPalette: [UIColor] = [UIColor.blue, UIColor.brown, UIColor.cyan, UIColor.darkGray, UIColor.green, UIColor.magenta, UIColor.red, UIColor.orange, UIColor.black, UIColor.gray, UIColor.lightGray, UIColor.purple, UIColor.yellow, UIColor.white]
    
    func numberOfWedgesInSpinWheel(spinWheel: SpinWheelControl) -> UInt {
        return 10
    }
    
    func wedgeForSliceAtIndex(index: UInt) -> SpinWheelWedge {
        let wedge = SpinWheelWedge()
        
//        wedge.shape.fillColor = colorPalette[Int(index)].cgColor
        wedge.label.text = "Label #" + String(index)
        
        return wedge
    }
    
    
    
    func assetsPickerCannotAccessPhotoLibrary(controller: AssetsPickerViewController) {}
        func assetsPickerDidCancel(controller: AssetsPickerViewController) {}
        func assetsPicker(controller: AssetsPickerViewController, selected assets: [PHAsset]) {
            // do your job with selected assets
        }
        func assetsPicker(controller: AssetsPickerViewController, shouldSelect asset: PHAsset, at indexPath: IndexPath) -> Bool {
            return true
        }
        func assetsPicker(controller: AssetsPickerViewController, didSelect asset: PHAsset, at indexPath: IndexPath) {}
        func assetsPicker(controller: AssetsPickerViewController, shouldDeselect asset: PHAsset, at indexPath: IndexPath) -> Bool {
            return true
        }
        func assetsPicker(controller: AssetsPickerViewController, didDeselect asset: PHAsset, at indexPath: IndexPath) {}
    
    
    @IBOutlet weak var collectionView: UICollectionView!
    
    
    
    var availableProducts: [SKProduct] = []
    
    var spinWheelControl = SpinWheelControl()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
//        self.collectionView.delegate = self
//        self.collectionView.dataSource = self
//        IAPManager.shared.fetchProducts()
//        IAPManager.shared.storeproductdelegate = self
//        // Register custom cell
//                collectionView.register(CustomCollectionViewCell.self, forCellWithReuseIdentifier: "CustomCell")
        
//        print("Hello world")
//        var LocalCalender = Calendar.current
//        print("currentCalender --> \(LocalCalender)")
//        LocalCalender.timeZone = TimeZone.current
//        print("currentCalenderwithTimezone --> \(LocalCalender)")
//        
//        var UTCCalender = Calendar.current
//        UTCCalender.timeZone = TimeZone(abbreviation: "GMT")!
//        print("UTCCalender-->\(UTCCalender)")
//        
//        print("DefaultDateFunc-->\(Date())")
//        
//        let currentDate = Date()
//        
//        let dateformatter = DateFormatter()
//        dateformatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
//        dateformatter.timeZone = TimeZone(abbreviation: "GMT")!
//        let GMTDate = dateformatter.string(from: currentDate)
//        print("GMTDate-->\(GMTDate)")
//        
//        let dateformatter2 = DateFormatter()
//        // Set the date and time style based on your requirements
//        dateformatter2.dateStyle = .medium
//        dateformatter2.timeStyle = .medium
//        
//        dateformatter2.timeZone = TimeZone.current
//        let Loc = dateformatter2.string(from: currentDate)
//        print("current-->\(Loc)")
//        
//        
//        self.restorationIdentifier = "FirstPage"
        
        
        //get SKProducts
        
        
        let frame = CGRect(x: 0, y: 0, width: self.view.frame.size.width, height: self.view.frame.size.width)

        spinWheelControl = SpinWheelControl(frame: frame)
        
        spinWheelControl.dataSource = self
        spinWheelControl.delegate = self
        spinWheelControl.reloadData()
        
        let imageView = UIImageView(frame: CGRect(x: 0, y: 0, width: self.view.frame.size.width, height: self.view.frame.size.width))
        imageView.image = #imageLiteral(resourceName: "Group 59@3x.png")
        spinWheelControl.spinWheelView.addSubview(imageView)
        
        
        self.view.addSubview(spinWheelControl)
        
        
        // Do any additional setup after loading the view.
    }
    
    
    @IBAction func nextPageAct(_ sender: Any) {
//        let pageObj = SecondViewController()
//        self.navigationController?.pushViewController(pageObj, animated: true)
//        DispatchQueue.main.async {
//            let picker = AssetsPickerViewController()
//            picker.pickerDelegate = self
//            self.present(picker, animated: true, completion: nil)
//        }
        spinWheelControl.randomSpin()
    }
    
    

}
extension FirstPage: UICollectionViewDelegate, UICollectionViewDataSource, StoreKitProductDelegate{
    
    func receivedProducts(_ products: [SKProduct]) {
        debugPrint(products)
        self.availableProducts = products
        DispatchQueue.main.async {
            self.collectionView.reloadData()
        }
       
    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        self.availableProducts.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CustomCell", for: indexPath) as! CustomCollectionViewCell
        cell.configure(with: " PACKAGE ---> \(self.availableProducts[indexPath.item].price)")
//        let Label = UILabel()
//        cell.con = " PACKAGE ---> \(self.availableProducts[indexPath.item].price)"
//        Label.font = .systemFont(ofSize: 18)
//        cell.contentView.addSubview(Label)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        IAPManager.shared.purchase(product: self.availableProducts[indexPath.item])
    }
    
    
}

class CustomCollectionViewCell: UICollectionViewCell {
    
    // Create a label
    let label: UILabel = {
        let lbl = UILabel()
        lbl.translatesAutoresizingMaskIntoConstraints = false // Enable Auto Layout
        lbl.textAlignment = .center // Center the text
        lbl.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        lbl.textColor = .black
        return lbl
    }()
    
    // Initializer for setting up the view
    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.addSubview(label)
        
        // Set label constraints (centering it in the cell)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            label.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            label.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // Function to configure the label text
    func configure(with text: String) {
        label.text = text
    }
}

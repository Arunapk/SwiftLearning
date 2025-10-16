//
//  StoreKitFile.swift
//  StoreKitDemo
//
//  Created by MAC-PRO2018 on 26/06/24.
//  Copyright © 2024 APPLE. All rights reserved.
//

import Foundation
import StoreKit

protocol StoreKitProductDelegate {
    func receivedProducts(_ products: [SKProduct])
}

class IAPManager: NSObject, SKProductsRequestDelegate, SKPaymentTransactionObserver {
    static let shared = IAPManager()
    private var productsRequest: SKProductsRequest?
    var availableProducts: [SKProduct] = []
    
    var storeproductdelegate: StoreKitProductDelegate?
    
    override private init() {
        super.init()
        SKPaymentQueue.default().add(self)
    }

    // Fetch products from the App Store
    func fetchProducts() {
        let productIdentifiers = Set(["com.app.testapp.pack2", "com.app.testapp.pack1,com.app.testapp.pack3"]) //example howzu
        productsRequest = SKProductsRequest(productIdentifiers: productIdentifiers)
        productsRequest?.delegate = self
        productsRequest?.start()
        
    }
    /*
     func loadProduct() {
         SKPaymentQueue.default().add(self)
         if SKPaymentQueue.canMakePayments(){
             for product in self.paymentArray {
                self.productIDs.append("\(BundleName).id\(product.id ?? 0)")
             }
             let productRequest = SKProductsRequest(productIdentifiers: Set(self.productIDs))
             print("self.productIDs \(self.productIDs)")
             productRequest.delegate = self
             productRequest.start()
         }
         else {
             print("Cannot perform In App Purchases.")
         }
     }
     */

    func productsRequest(_ request: SKProductsRequest, didReceive response: SKProductsResponse) {
//        availableProducts = response.products
        self.storeproductdelegate?.receivedProducts(response.products)
        debugPrint("availableProducts --> \(availableProducts)")
        // Handle the fetched products, e.g., update UI
    }

    // Initiate a purchase
    func purchase(product: SKProduct) {
        let payment = SKPayment(product: product)
        SKPaymentQueue.default().add(payment)
    }

    // Handle payment transactions
    func paymentQueue(_ queue: SKPaymentQueue, updatedTransactions transactions: [SKPaymentTransaction]) {
        for transaction in transactions {
            switch transaction.transactionState {
            case .purchased:
                // Handle successful purchase
                debugPrint("Transaction_id: \(transaction.transactionIdentifier ?? "")")
                complete(transaction: transaction)
            case .failed:
                // Handle failed transaction
                failed(transaction: transaction)
            case .restored:
                // Handle restored purchase
                restore(transaction: transaction)
            default:
                break
            }
        }
    }

    // Complete a transaction
    private func complete(transaction: SKPaymentTransaction) {
        // Unlock the purchased content
        SKPaymentQueue.default().finishTransaction(transaction)
    }

    // Handle a failed transaction
    private func failed(transaction: SKPaymentTransaction) {
        if let error = transaction.error as NSError?, error.code != SKError.paymentCancelled.rawValue {
            // Handle the error
        }
        SKPaymentQueue.default().finishTransaction(transaction)
    }

    // Restore completed transactions
    func restorePurchases() {
        SKPaymentQueue.default().restoreCompletedTransactions()
    }

    // Handle restored transactions
    private func restore(transaction: SKPaymentTransaction) {
        // Restore the purchased content
        SKPaymentQueue.default().finishTransaction(transaction)
    }

    // Handle restored transactions callback
    func paymentQueueRestoreCompletedTransactionsFinished(_ queue: SKPaymentQueue) {
        // Handle restored transactions
    }

    // Handle failed restores
    func paymentQueue(_ queue: SKPaymentQueue, restoreCompletedTransactionsFailedWithError error: Error) {
        // Handle the error
    }
}



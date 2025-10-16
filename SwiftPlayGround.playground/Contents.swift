//import UIKit
//import Foundation
//import Combine
//
//
////var arrayofstring : [String]?
////
////arrayofstring = []
////
////arrayofstring?.append("123456")
////print(arrayofstring)
///*
//var local = Locale.current.localizedString(forIdentifier: Locale.current.identifier)
//debugPrint(local)
//
//var Bundledata = Bundle.main.infoDictionary
//debugPrint(Bundledata)
//
//let currentLocale = Locale.current
//let b = Bundle.main.preferredLocalizations
//
////let data = Locale.identifier(fromWindowsLocaleCode: T##Int)
////print(data)
//
//print(b)
////if let countryCode = currentLocale.region. {
////    print("Current country code: \(countryCode)")
////    let loc = Locale.identifier(fromWindowsLocaleCode: countryCode)
////} else {
////    print("Country code not available")
////}
//
////var loc = NSLocale.current.
//
//for value in (10...50).reversed() {
//    print(value)
//}
//func getssqu(_ num: Int){
//    let sqrValue = Int(sqrt(Double(num)))
//    print(sqrValue*sqrValue == num)
//    
//    
//}
//func SqrValue(_ num: Int){
//    var isSquare = Bool()
//    for i in (0...num){
//        if i * i == num{
//            isSquare = true
//            break
//        }else if i * i > num{
//            isSquare = false
//            break
//        }
//    }
//    print("isSquare : \(isSquare)")
//    
//}
//// Example: Stride from 0 through 10 by 2
//for value in stride(from: 50, through: 10, by: -10) {
//    print(value)
//}
//for x in stride(from: 0, to: 10, by: -1) {
//    print(x)
//}
//
//SqrValue(25)
//SqrValue(144)
//*/
//
///*
//class a{
//    
//var a: Int?
//var b: Int?
//var c: Int?
//    
//    func add(_ a: Int,_ b: Int, operation: String){
//        switch operation {
//        case "add":
//            c = a + b
//        default:
//            c = a + b
//        }
//        
//    }
//}
//
//var clsObj = a()
//
//var result = clsObj.add(3, 4, operation: "add")
//debugPrint(result)
//
//*/
//
////class add{
////    var result : String!
////    func calcuator()
////    {
////        print("please Enter number 1")
////        var num1 = 1
////        print("please enter number 2")
////        var num2 = 2
////        
////        print("Please select any option")
////        var option = 3
////        if (option == 1) {
////            print("The addition of two numnber is \(num1+num2)")
////            result = "The addition of two numnber is \(num1+num2)"
////            print(result)
////        } else if (option == 2) {
////            result =  "The Subtraction of two number is \(num1-num2)"
////            print(result)
////        }else if (option == 3) {
////            result = "The Multiply of two number is \(num1*num2)"
////            print(result)
////        }else if (option == 4){
////            result = "The Division of two numbers is \(num1/num2)"
////            print(result)
////        }else{
////            result = "no option"
////            print(result)
////        }
////    }
////calcuator()
//
//
////}
////let addOBj = add()
////addOBj.calcuator()
//
//
///*
//func calcuator()
//   {
//       print("please Enter number 1")
//       var num1 = 1
//       print("please enter number 2")
//       var num2 = 2
//       
//       print("Please select any option")
//       var option = 3
//       if (option == 1) {
//           print("The addition of two numnber is \(num1+num2)")
//       } else if (option == 2) {
//           print("The Subtraction of two number is \(num1-num2)")
//       }else if (option == 3) {
//           print("The Multiply of two number is \(num1*num2)")
//       }else if (option == 4){
//           print("The Division of two numbers is \(num1/num2)")
//       }else{
//           print("no option")
//       }
//   }
//calcuator()
//
//*/
///*
// class start{
// 
// var opValue: Int!
// var nonopValue: Int?
// var normalVal: Int
// 
// init(opValue: Int!, nonopValue: Int? = nil, normalVal: Int) {
// self.opValue = opValue
// self.nonopValue = nonopValue
// self.normalVal = normalVal
// }
// 
// }
// 
// struct check {
// var Objc = start(opValue: Int("arun"), normalVal: Int("arun")!)
// }
// 
// let obj = check()
// print("check -->\(obj.Objc)")
// */
//
////
//
///*
////Simple if - else case program
//
//var valueA: Int! = 20
//var valueB: String! = "12"
//var valueC: NSNumber! = 18
// 
////valueA = Int(readLine()!)
//var newValueB = Int(valueB)!
////valueC = Int(readLine()!)
//
//if (valueA>newValueB) && (valueA>valueC as! Int){
//    debugPrint("The Biggest Value is \(valueA!)")
//}else if (newValueB>valueA) && (newValueB>valueC as! Int){
//    debugPrint("The Biggest Value is",valueB!)
//}else{
//    debugPrint("The Biggest Value is",valueC!)
//}
// */
//
////simple for Loop
//
////var mapObject = [
////    {
////      ["restaurant_name" : "Salamanc Restaurent"],
////      "restaurant_link" : "https:\/\/services.hitasoft.in\/upphoto\/",
////      "restaurant_location" : "Mexico",
////      "restaurant_id" : "66c8886850ed9d2ae00b2e72",
////      "restaurant_image" : "https:\/\/services.hitasoft.in\/eatsondemand\/public\/uploads\/restaurant\/image66cefd272d00b.png,https:\/\/services.hitasoft.in\/eatsondemand\/public\/uploads\/restaurant\/image66cefd272d211.jpg,https:\/\/services.hitasoft.in\/eatsondemand\/public\/uploads\/restaurant\/image66cefd272d2e7.jpeg",
////      "restaurant_distance" : "97.36"
////    },
////    {
////      "restaurant_name" : "Salamanc Restaurent",
////      "restaurant_link" : "https:\/\/services.hitasoft.in\/upphoto\/",
////      "restaurant_location" : "Mexico",
////      "restaurant_id" : "66c8886850ed9d2ae00b2e72",
////      "restaurant_image" : "https:\/\/services.hitasoft.in\/eatsondemand\/public\/uploads\/restaurant\/image66cefd272d00b.png,https:\/\/services.hitasoft.in\/eatsondemand\/public\/uploads\/restaurant\/image66cefd272d211.jpg,https:\/\/services.hitasoft.in\/eatsondemand\/public\/uploads\/restaurant\/image66cefd272d2e7.jpeg",
////      "restaurant_distance" : "97.36"
////    }
////]
//
////maptest.map({data in
////    print(data)
////})
////
////mapDict.map({ 
////    $0.value
////    print($0.value)
////})
////
////var objData = DataModel()
////objData.lastName = mapDict
////
////print(objData.lastName)
////var arrayData = [DataArray]()
////for data in 1...10{
////    var dataArray = DataArray(name: "Arun", firstName: "Test", lastName: "ios")
////}
////
////objData.arrayObjectData = arrayData
////print(objData.arrayObjectData)
////
////
////objData.lastName.map({wrappedMap in
////    print(wrappedMap["hello"] as Any)
////})
////
////objData.lastName?.map({element in
////    print(element)
////})
////
////objData.arrayObjectData?.compactMap({compactMap in
////    
////})
////
////objData.arrayObjectData.flatMap({_ in 
////    
////})
////
////let possibleNumbers = ["1", "2", "three", "///4///", "5"]
////
////
////let mapped: [Int?] = possibleNumbers.map { str in Int(str) }
////// [1, 2, nil, nil, 5]
////
////print(mapped)
////
////
////let compactMapped: [Int] = possibleNumbers.compactMap { str in Int(str) }
////
////print(compactMapped)
////
////
////// [1, 2, 5]
////
////
////
////
////struct DataModel{
////    var name: String
////    var firstName: String!
////    var lastName: Dictionary<String, Any>?
////    var arrayObjectData: [DataArray]?
////    
////    init(name: String = "", firstName: String! = "", lastName: Dictionary<String, Any>? = nil, arrayObjectData: [DataArray]? = nil) {
////        self.name = name
////        self.firstName = firstName
////        self.lastName = lastName
////        self.arrayObjectData = arrayObjectData
////    }
////    
////}
////
////struct DataArray{
////    var name: String!
////    var firstName: String!
////    var lastName: String!
////    
////    init(name: String!, firstName: String!, lastName: String!) {
////        self.name = name
////        self.firstName = firstName
////        self.lastName = lastName
////    }
////}
//
////class FirstClass {
////    public var publicvalue: String!
////    private var privatevalue: String!
////    internal var internalvalue: String!
////    fileprivate var filepriateValue: String!
////    
////    init(publicvalue: String!, privatevalue: String!, internalvalue: String!, filepriateValue: String) {
////        self.publicvalue = publicvalue
////        self.privatevalue = privatevalue
////        self.internalvalue = internalvalue
////        self.filepriateValue = filepriateValue
////    }
////    
////    public func display(){
////        debugPrint(publicvalue!,privatevalue!,internalvalue!,filepriateValue!)
////    }
////}
////
//////derived Class
////class SecondClass: FirstClass {
////    override func display() { // private not access the outside of class
////        debugPrint(publicvalue!,internalvalue!,filepriateValue!)
////    }
////}
//
////
////var maptest = ["hello", "one", "two", "three"]
////var mapDict = ["hello": 1, "one": 2, "two": 3, "three": 4]
////
////
////
////var slices: Slice<[String]>
//
////let numbers = [1, 2, 3, 4]
////let squaredNumbers = numbers.map { $0 * $0 }
////print(squaredNumbers) // Output: [1, 4, 9, 16]
////
////
////let numbers2 = [1, 2, 3, 4]
////let evenNumbers = numbers2.filter { $0 % 2 == 0 }
////print(evenNumbers) // Output: [2, 4]
////
////
////let numbers3 = [1, 2, 3, 4]
////let sum1 = numbers3.reduce(0) { $0 + $1 }
////print(sum1) // Output: 10
////
////
////let numbers4 = [1, 2, 3, 4]
////let sum2 = numbers4.reduce(0) { $0 + $1 }
////print(sum2) // Output: 10
////
////
////let numbers5 = [3, 1, 4, 2]
////let sortedNumbers = numbers5.sorted { $0 < $1 }
////print(sortedNumbers) // Output: [1, 2, 3, 4]
//
//
////var selectionCount = 0 {
////    didSet{
////        if selectionCount > 3 {
////            selectionCount = oldValue
////            print("Value not set. Condition not met.")
////        }
////    }
////}
////
////for i in 1...10{
////    selectionCount = i
////    debugPrint(selectionCount)
////}
////
////
////let uuid = UUID().uuidString
////print(uuid)
//
////var array1 = [1, 2, 3, 4, 5]
////array1 = [1, 2, 3, 4, 5, 6]
////
////debugPrint(array1)
//
////array1.append(6)
////var array2 = array1
////var len = array1.count
////
////UserDefaults.standard.set("Arun", forKey: "name")
////UserDefaults.standard.set(Date(), forKey: "age")
////
////var defaults = UserDefaults.standard
////var userPref = defaults.string(forKey: "name")
////var bool = defaults.bool(forKey: "name")
////var value = defaults.string(forKey: "age")
////printString(string: userPref!)
////func printString(string: String) {
////    debugPrint(string)
////}
//
///*
//class Person: NSObject {
//    @objc dynamic var name: String
//    @objc dynamic var age: Int
//
//    init(name: String, age: Int) {
//        self.name = name
//        self.age = age
//    }
//}
//
//let person = Person(name: "John Doe", age: 30)
//
//// Using KVC to get the value
//let personName = person.value(forKey: "name") as? String
//print("Person's name: \(personName ?? "")")
//
//// Using KVC to set the value
//person.setValue("Jane Doe", forKey: "name")
//print("Updated name: \(person.name)")
// */
//
///*
//public enum URLEndPoints{
//    case profile
//    case signup
//    case getproduct
//    case recipes
//    
//    var value: String{
//        switch self {
//        case .profile:
//            return "profile"
//        case .signup:
//            return "signup"
//        case .getproduct:
//            return "getproduct"
//        case .recipes:
//            return "recipes"
//        }
//    }
//}
//*/
///*
//
//// conform Employee to Hashable
//struct Employee: Hashable {
//    
//    var name: String
//    var salary: Int
//}
//
//// initialize two objects with different property values
//let obj1 = Employee(name: "Sabby", salary: 40000)
//let obj2 = Employee(name: "Cathy", salary: 30000)
//
//print("Different hash value: ")
//print(obj1.hashValue)
//print(obj2.hashValue)
//
//// initialize two objects with same property values
//let obj3 = Employee(name: "Lanny", salary: 50000)
//let obj4 = Employee(name: "Lanny", salary: 50000)
//
//print("\nSame hash value: ")
//print(obj3.hashValue)
//print(obj4.hashValue)*/
//
//
//
//
//
//
//
//
//
//var stringval = "Arun"
//
//var lowercase = [Character]()
//var upper = [Character]()
//
//for i in Array(stringval){
//    if String(i) == i.lowercased(){
//        lowercase.append(i)
//    }else if String(i) == i.uppercased(){
//        upper.append(i)
//    }
//}
////
////print("lowercase -->\(upper)")
////print("lowercase -->\(lowercase)")
////
////var temp = [String]()
////for i in (Array(stringval).count - 1)...0{
////    print("\(Array(stringval)[i])")
////    temp.append(Array(arrayLiteral: stringval)[i])
////}
//
////print("temp --> \(temp)")
//
//
////func pramidValue(_ val: Int){
////    for i in 1...val{
////        print(i)
////    }
////}
////
////pramidValue(5)
//
////class Weather {
////    @Published var temperature: Double
////    init(temperature: Double) {
////        self.temperature = temperature
////    }
////}
////
////private var cancellable = AnyCancellable({})
////
////let weather = Weather(temperature: 20)
//// cancellable = weather.$temperature
////    .sink() {
////        print ("Temperature now: \($0)")
////}
////
////for i in 0...4{
////    weather.temperature = Double(Int.random(in: 0...10))
////}
////
////
////let n = 4
////
////for i in 1...n {
////    let spaces = String(repeating: " ", count: n - i)
////    let stars = String(repeating: "*", count: i)
////    print(spaces + stars)
////}
//
//
////func nearestHigherFrequencyElement(arr: [Int]){
////    
////    var frequencyMap: [Int: Int] = [:]
////    
////    for num in arr{
////        frequencyMap[num, default: 0] += 1
////    }
////    
////    var stack: [Int] = []
////    var result: [Int] = Array(repeating: -1, count: arr.count)
////    
////    [1, 1, 2, 3, 4, 2, 1]
////    
////    [1: 3, 2: 2, 3: 1, 4: 1]
////    
////    for i in stride(from: arr.count - 1, through: 0, by: -1){
////        
////        let current = arr[i]
////        
////        while let top = stack.last,
////              frequencyMap[top]! <= frequencyMap[current]!{
////            stack.removeLast()
////        }
////        
////        if let top = stack.last{
////            result[i] = top
////        }
////        
////        stack.append(current)
////    }
////    
////    print("result \(arr) : \(result)")
////}
////
////
////var value = [1,2,3,4,5]
////
////print(value.count)
////print(value.capacity)
////
//
//
//
////func matrix(_ count: Int){
////    for i in 0...count{
////        for j in i...count{
////            print(i, separator: " ")
////        }
////    }
////}
//
////ascending order
//var value = [5,3,7,7,2,8,9,9]
//
//for i in 0..<value.count{
//    for j in 0..<value.count{
//        if value[j] < value[i]{
//            let temp = value[j]
//            value[j] = value[i]
//            value[i] =  temp
//        }
//    }
//}
//print("val\(value)")
//
////Find Second largest
//var first = value[0]
//var second = value[1]
//for i in value{
//    if i > first{
//        second = first
//        first = i
//    }else if i > second{
//        second = i
//    }
//}
//print(first)
//print(second)
//
////reverse the element without special charecter
//

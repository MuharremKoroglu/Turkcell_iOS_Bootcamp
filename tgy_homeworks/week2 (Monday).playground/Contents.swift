import UIKit

// MARK: ÖDEV SORULARI VE CEVAPLARI

// MARK: - SORU 1

/*
 
 Bir sınıfta herkes en az bir dil bilmektedir ve en az bir yazılım dilini bilenlerin sayısı 24, sadece swift bilenlerin sayısı 12, sadece kotlin bilenlerin sayısı 8 ise, her iki dilide bilenlerin sayısı kaçtır.
 
 */

let swift: Set<String> = [
    "Ali","Ayşe","Mehmet","Veli","Elif",
    "Zeynep","Fatma","Mert","Can","Deniz",
    "Hakan","Yasemin","Ahmet","Kemal","Selin","Tolga"
]

let kotlin: Set<String> = [
    "Ayşe","Mehmet","Veli","Elif",
    "Berk","Burak","Serkan","Onur","Gizem","Cem","Ece","Pelin"
]

let bothLanguages: Set<String> = swift.intersection(kotlin)

print("Her iki dili bilenler: \(bothLanguages.count) kişi.")

// MARK: - SORU 2

/*
 
 Bir sayının asal olup olmadığını bulan bir fonksiyon yazınız.
 
 */

func findPrimeNumber(_ number: Int) -> Bool {
    
    var index = 3
    
    if number <= 1 {
        return false
    }
    
    if number == 2 {
        return true
    }
    
    if number % 2 == 0 {
        return false
    }
    
    while index * index <= number {
        
        if number % index == 0 {
            return false
        }
    }
    
    return true
}

print(findPrimeNumber(4))

// MARK: - SORU 3 (Exercism - Layers of Lasagna)

/*
 
 Task 1 : Define the expectedMinutesInOven constant, that stores how many minutes the lasagna should be in the oven. According to the cooking book, the expected oven time in minutes is 40
 
 Task 2 : Define the function remainingMinutesInOven(elapsedMinutes:) that takes the argument elapsedMinutes which holds the number of minutes the lasagna has already been in the oven. The function should return how many minutes the lasagna still has to remain in the oven, based on the expected oven time in minutes from the previous task.
 
 Task 3 : Define the function preparationTimeInMinutes(layers:) that takes the argument layers which holds the number of layers you added to the lasagna. The function should return how many minutes you spent preparing the lasagna, assuming each layer takes you 2 minutes to prepare.
 
 Task 4 : Define the function totalTimeInMinutes(layers:elapsedMinutes:) that takes two arguments: the layers parameter is the number of layers you added to the lasagna, and the elapsedMinutes parameter is the number of minutes the lasagna has been in the oven. The function should return how many minutes in total you've worked on cooking the lasagna, which is the sum of the preparation time in minutes, and the time in minutes the lasagna has spent in the oven at the moment.
 
 */

let expectedMinutesInOven: Int = 40

func remainingMinutesInOven(elapsedMinutes: Int) -> Int {
    return expectedMinutesInOven - elapsedMinutes
}

func preparationTimeInMinutes(layers: Int) -> Int {
    return layers * 2
}

func totalTimeInMinutes(layers: Int, elapsedMinutes: Int) -> Int {
    return preparationTimeInMinutes(layers: layers) + elapsedMinutes
}

// MARK: - SORU 4 (Exercism - Wings Quest)


/*
 
 Task 1 : In the game, the bird will get bonus points if they touch an eagle while having a power-up. Define the function bonusPoints(powerUpActive:touchingEagle:) that takes two arguments powerUpActive, which holds if the bird has an active power-up, and the argument touchingEagle which holds if the bird is touching an eagle. The function should return true only if the bird has a power-up active and is touching an eagle, and false otherwise.
 
 Task 2 : In the game, the player gets points when picking up a seed or a power-up. Define the function score(touchingPowerUp:touchingSeed:) that takes two arguments touchingPowerUp, which holds if the bird is touching a power-up, the argument touchingSeed which holds if the bird is touching a seed. The function should return true if the bird is touching a power-up or a seed, and return false otherwise.
 
 Task 3 : Define the function lose(powerUpActive:touchingEagle:) that takes two arguments powerUpActive, which holds if the bird has an active power-up, and the argument touchingEagle which holds if the bird is touching an eagle. The function should return true if the character is touching an eagle and does not have a power-up active, and return false otherwise.
 
 Task 4 : Define the win(hasPickedUpAllSeeds:powerUpActive:touchingEagle:) function that takes the arguments: hasPickedUpAllSeeds if the bird has picked up all of the seeds.
     powerUpActive if the bird has a power-up active.
     touchingEagle if the bird is touching an eagle.
     The function should return true if the bird has gathered all of the seeds and has not lost based on the arguments defined in part 3, and return false otherwise.
 
 */

func bonusPoints(powerUpActive: Bool, touchingEagle: Bool) -> Bool {
    powerUpActive && touchingEagle
}

func score(touchingPowerUp: Bool, touchingSeed: Bool) -> Bool {
    touchingPowerUp || touchingSeed
}

func lose(powerUpActive: Bool, touchingEagle: Bool) -> Bool {
    !powerUpActive && touchingEagle
}

func win(hasPickedUpAllSeeds: Bool, powerUpActive: Bool, touchingEagle: Bool) -> Bool {
    hasPickedUpAllSeeds && !lose(powerUpActive: powerUpActive, touchingEagle: touchingEagle)
}

// MARK: - SORU 5 (Exercism - Freelancer Rates)

/*
 
 Task 1 : A client contacts the freelancer to enquire about their rates. The freelancer explains that they work 8 hours a day. However, the freelancer knows only their hourly rates for the project. Help them estimate a day rate given an hourly rate. Implement the function dailyRateFrom(hourlyRate:), that takes the argument hourlyRate which holds the freelancers hourly rate. The function should return the daily rate based on the hourly rate.
 
 Task 2 : Sometimes, a client is interested in hiring the freelancer for a longer period of time. The freelancer is willing to give a discount to the client, but only if the client hires them for at least a month. There is in total 22 workdays. Help the freelancer calculate their monthly rate given their hourly rate and the percentage discounted to the flat rate they are willing to give, rounded to the nearest whole number. Implement the function monthlyRateFrom(hourlyRate:withDiscount:), that takes the arguments hourlyRate which holds the freelancers hourly rate, and withDiscount which holds the discount the freelancer is willing to give to the client. The function should return the monthly rate rounded to the nearest whole number.
 
 Task 3 : Another day, a project manager offers the freelancer to work on a project with a fixed budget. Given the fixed budget and the freelancer's hourly rate, help them calculate the number of days they would work until the budget is exhausted. Take into account that in this scenario the freelancer is always willing to give the discount regardless of the number of days hired. The result must be rounded down to the nearest whole number. Implement the function workdaysIn(budget:hourlyRate:withDiscount:), that takes the arguments:
        budget which holds the budget for the project.
        hourlyRate which holds the freelancers hourly rate.
        withDiscount which holds the discount the freelancer is willing to give to the client.
    The function should return the number of workdays the freelancer will work on the project rounded down.
 
 */

func dailyRateFrom(hourlyRate: Int) -> Double {
    Double(hourlyRate) * 8
}

func monthlyRateFrom(hourlyRate: Int, withDiscount discount: Double) -> Double {
    ((dailyRateFrom(hourlyRate: hourlyRate) * 22) * (1 - discount / 100)).rounded()
}

func workdaysIn(budget: Double, hourlyRate: Int, withDiscount discount: Double) -> Double {
    (budget / (dailyRateFrom(hourlyRate: hourlyRate) * (1 - discount / 100))).rounded(.down)
}

// MARK: - SORU 6 (Exercism - Cal's Custom Sign Shop)

/*
 
 Task 1 : Define the following constant strings which will be used to create signs:
          birthday: This holds the value "Birthday"
          valentine: This holds the value "Valentine's Day"
          anniversary: This holds the string "Anniversary"
 
 Task 2 : Define the following constant characters which will be used to create signs:
          space: This holds the value " " (a single space)
          exclamation: This holds the value "!"
 
 Task 3 : Implement the function buildSign(for:name:), which takes the argument for which holds one of the three strings you defined in the first task and the argument name which is a string that holds the name of the person the sign is for. You shall use concatenation to build up the message for the sign and remember to reuse the already defined constants. The function should return the sign message as a string.
 
 Task 4 : Implement the function graduationFor(name:year:) which takes the argument name which is a string that holds the name of the person the sign is for and the argument year which is an integer that holds the year the person is graduating. You shall use template strings to build up the message for the sign. The function should return the sign message as a string.
 
 Task 5 : Implement the function costOf(sign:) which takes the argument sign which is a string that holds the message for the sign. The sign has a base price of 20 in the given currency. Additionally each letter costs 2 (Whitespaces are included in the calculation). The function should return the cost of the sign as an integer.
 
 */

let birthday: String = "Birthday"

let valentine: String = "Valentine's Day"

let anniversary: String = "Anniversary"

let space: Character = " "

let exclamation: Character = "!"

func buildSign(for occasion: String, name: String) -> String {
    "Happy \(occasion) \(name)!"
}

func graduationFor(name: String, year: Int) -> String {
    "Congratulations \(name)!\nClass of \(year)"
}

func costOf(sign: String) -> Int {
    sign.count * 2 + 20
}

// MARK: - SORU 7 (Exercism - Vexing Vehicle Purchase)

/*
 
 Task 1 : The auto dealers in your town are all running a five year, 0% interest promotion that you would like to take advantage of. But you are not sure if you can afford the monthly payments on the car you want.
     The monthly payment is the cars total price divided by the number of months under the five year period.
     Implement the canIBuy(vehicle:price:monthlyBudget:) function that takes the following arguments:
     vehicle - The name of the vehicle you want to buy.
     price - The price of the vehicle you want to buy.
     monthlyBudget - The amount of money you can afford to pay each month.
     The function should return the following message based on the following conditions:
     If the monthly payment of the vehicle is less than or equal to the monthly budget, return the message "Yes! I'm getting a <vehicle>".
     If the monthly payment of the vehicle is above your monthly budget by up to 10% (inclusive), return the message "I'll have to be frugal if       I want a <vehicle>".
     If the monthly payment of the vehicle is more than 10% above your monthly budget, return the message "Darn! No <vehicle> for me".
 
 Task 2 : You have decided to buy a used vehicle and you need to determine what type of drivers license you will need to operate it.
    Implement the licenseType(numberOfWheels:) function that takes the argument numberOfWheels which is the number of wheels on the vehicle you want to buy.
    The function should return the following message based on the following conditions:
    If the number of wheels is 2 or 3, return the message "You will need a motorcycle license for your vehicle".
    If the number of wheels is 4 or 6, return the message "You will need an automobile license for your vehicle".
    If the number of wheels is 18, return the message "You will need a commercial trucking license for your vehicle".
    If the number is any other number, return the message "We do not issue licenses for those types of vehicles"
 
 Task 3 : Now that you made your decision you want to make sure you get a fair price at the dealership. Since you are interested in buying a used vehicle, the price depends on how old the vehicle is. For a rough estimate, assume if the vehicle is less than 3 years old, it costs 80% of the original price it had when it was brand new. If it is at least 10 years old, it costs 50%. If the vehicle is at least 3 years old but not older than 10 years, it costs 70% of the original price. Implement the calculateResellPrice(originalPrice:yearsOld:) function that takes the arguments originalPrice which holds the vehicles original price, and yearsOld which holds the age of the vehicle in years. The function should return the resell price of the vehicle.
 
 */

func canIBuy(vehicle: String, price: Double, monthlyBudget: Double) -> String {
    
    let monthlyPayment: Double = price / 60
    let monthlyPaymentMore: Double = monthlyBudget * 1.1
    
    if monthlyPayment <= monthlyBudget {
        return "Yes! I'm getting a \(vehicle)"
    } else if monthlyPayment <= monthlyPaymentMore {
        return "I'll have to be frugal if I want a \(vehicle)"
    } else {
        return "Darn! No \(vehicle) for me"
    }
}

func licenseType(numberOfWheels wheels: Int) -> String {
    
    if wheels == 2 || wheels == 3 {
        return "You will need a motorcycle license for your vehicle"
    } else if wheels == 4 || wheels == 6 {
        return "You will need an automobile license for your vehicle"
    } else if wheels == 18 {
        return "You will need a commercial trucking license for your vehicle"
    } else {
        return "We do not issue licenses for those types of vehicles"
    }
    
}

func calculateResellPrice(originalPrice: Int, yearsOld: Int) -> Int {
    
    if yearsOld < 3 {
        return (originalPrice * 80) / 100
    } else if yearsOld >= 3 && yearsOld < 10 {
        return (originalPrice * 70) / 100
    } else {
        return (originalPrice * 50) / 100
    }
    
}

// MARK: - SORU 8 (Exercism - Magician-in-Training)

/*
 
 Task 1 : To pick a card, return the card at index position from the given stack. Implement the function getCard(at:from:) that takes two arguments: at which is the position of the card in the stack, and from which is the stack of cards. The function should return the card at position index from the given stack.
 
 Task 2 : Perform some sleight of hand and exchange the card at index position with the replacement card provided. Implement the function setCard(at:in:to) that takes three arguments: at which is the position of the card in the stack, in which is the stack of cards, and to which is the new card to replace the card at position index. The function should return a copy of the stack with the card at position index replaced with the new card. If the given index is not a valid index in the stack, the original stack should be returned, unchanged.
 
 Task 3 : Make a card appear by inserting a new card at the top of the stack. Implement the function insert(_:atTopOf:) that takes two arguments: the new card to be inserted, and the stack of cards. The function should returns a copy of the stack with the new card provided added to the top of the stack.
 
 Task 4 : Make a card disappear by removing the card at the given position from the stack. Implement the function removeCard(at:from:) that takes two arguments: at which is the position of the card in the stack, and from which is the stack of cards. The function should return a copy of the stack with the card at position index removed. If the given index is not a valid index in the stack, the original stack should be returned, unchanged.
 
 Task 5 : Make a card appear by inserting a new card at the given position in the stack. Implement the function insert(_:at:from:) that takes three arguments: the new card to be inserted, the position at which the new card should be inserted, and the stack of cards. The function should return a copy of the stack with the new card provided added at the given position. If the given index is not a valid index in the stack, the original stack should be returned, unchanged.
 
 Task 6 : Check whether the size of the stack is equal to stackSize or not. Implement the function checkSizeOfStack(_:_:) that takes two arguments: stack which is the stack of cards, and stackSize which is the size of the stack. The function should return true if the size of the stack is equal to stackSize and false otherwise.
 
 */

func getCard(at index: Int, from stack: [Int]) -> Int {
    stack[index]
}

func setCard(at index: Int, in stack: [Int], to newCard: Int) -> [Int] {
    
    var tempStack = stack
    
    guard index >= 0 && index < tempStack.count else {
        return stack
    }
    
    tempStack[index] = newCard
    return tempStack
}

func insert(_ newCard: Int, atTopOf stack: [Int]) -> [Int] {
    var tempStack = stack
    tempStack.append(newCard)
    return tempStack
}

func removeCard(at index: Int, from stack: [Int]) -> [Int] {
    
    var tempStack = stack
    
    guard index >= 0 && index < tempStack.count else {
        return stack
    }
    
    tempStack.remove(at: index)
    return tempStack
}

func insert(_ newCard: Int, at index: Int, from stack: [Int]) -> [Int] {
    
    var tempStack = stack
    
    guard index >= 0 && index <= tempStack.count else {
        return stack
    }
    
    tempStack.insert(newCard, at: index)
    return tempStack
}

func checkSizeOfStack(_ stack: [Int], _ size: Int) -> Bool {
    size == stack.count ? true : false
}

// MARK: - SORU 9 (Exercism - ChessBoard)

/*
 
 Task 1 : The game will have to store the ranks of the board. The ranks are the rows of the board, and are numbered from 1 to 8. The game will also have to store the files on the board. The files are the board's columns and are identified by the letters A to H. Define the ranks and files constants that store the range of ranks and files respectively.
 
 Task 2 : The game will have to check if a square is valid. A square is valid if the rank and file are within the ranges of the ranks and files. Define the isValidSquare(rank:file:) method that takes the arguments rank that holds an Int of the rank and file that holds a String of the file. The method should return true if the rank and file are within the range of ranks and files, and return false otherwise.
 
 Task 3 : The game will store all the squares of the board in a single dimensional array. The squares are formed as a string of the rank and file, e.g. "1A", "8B", "4G", etc. To get the row of a square, the game will have to calculate the index of the first square of the row. Define the getRow(rank:) method that takes the argument rank that holds an Int of the rank. The method should return an array of strings that represent the squares of the row
 
 */

let ranks = 1...8

let files = "A"..."H"

func isValidSquare(rank: Int, file: String) -> Bool {
    ranks.contains(rank) && files.contains(file)
}

func getRow(_ board : [String], rank: Int) -> [String] {
    let startIndex = (rank - 1) * 8
    let endIndex = startIndex + 7
    return Array(board[startIndex...endIndex])
}

// MARK: - SORU 10 (Exercism - Bird Watcher)

/*
 
 Task 1 : Let us start analyzing the data by getting a high level view. Find out how many birds you counted in total since you started your logs. Implement a function totalBirdCount that accepts an array of Ints that contains the bird count per day. It should return the total number of birds that you counted.
 
 Task 2 : Now that you got a general feel for your bird count numbers, you want to make a more fine-grained analysis. Implement a function birdsInWeek that accepts an array of bird counts per day and a week number. It returns the total number of birds that you counted in that specific week. You can assume weeks are always tracked completely.
 
 Task 3 : You realized that all the time you were trying to keep track of the birds, there was one bird that was hiding in a far corner of the garden. You figured out that this bird always spent every second day in your garden. You do not know exactly where it was in between those days but definitely not in your garden. Your bird watcher intuition also tells you that the bird was in your garden on the first day that you tracked in your list. Given this new information, write a function fixBirdCountLog that takes an array of birds counted per day as an argument and returns the array after correcting the counting mistake.
 
 */

func totalBirdCount(_ birdsPerDay: [Int]) -> Int {
    
    var totalBird: Int = 0
    
    for bird in birdsPerDay {
        totalBird += bird
    }
    
    return totalBird
}

func birdsInWeek(_ birdsPerDay: [Int], weekNumber: Int) -> Int {
    
    var totalBird: Int = 0
    let startIndex: Int = (weekNumber - 1) * 7
    let endIndex: Int = startIndex + 6
    
    for bird in birdsPerDay[startIndex...endIndex] {
        totalBird += bird
    }
    
    return totalBird
    
}

func fixBirdCountLog(_ birdsPerDay: [Int]) -> [Int] {
    
    var fixedBirdLog: [Int] = birdsPerDay
    
    for index in stride(from: 0, to: fixedBirdLog.count - 1, by: 2) {
        fixedBirdLog[index] += 1
    }
    
    return fixedBirdLog
}

// MARK: - SORU 11 (Exercism - Santa's Swifty Helper)

/*
 
 Task 1 : The system needs to be able to get the name of a toy from the database. The database is made of tuples of type (name: String, quantity: Int). Implement the function getName(_:), that takes an argument which hold a tuple of type (name: String, quantity: Int).
 
 Task 2 : The toy market is a quick and changing market, what is popular changes very rapidly. Thereby a function which creates a new toy is needed. Implement the function createToy(name:amount:), that takes an argument name which holds the name of the toy, and amount which holds the quantity of the toy.
 
 Task 3 : The elfs in santas workshop is constantly making more toys, and santa needs to keep track of the quantity of each toy. To do this, the system needs to be able to update the quantity of a toy in the database. Implement the function updateQuantity(_:toy:Amount:), that takes the arguments:

     toys which holds an array of tuples of type (name: String, quantity: Int).
     toy which holds the name of the toy to update.
     amount which holds the new quantity of the toy.
     You can assume that the toy is already in the database, and don't need to check for that.
 
 Task 4 : Santa wants to be able to categorize the toys in the database. This is so they can easily find the toys when they need to make a delivery, and to be able to sort the toys in the database. However, when the system was first implemented, the category key was forgotten. Now the system needs to be able to add a category key to a toy in the database. Implement the function addCategory(_:category:), that takes the arguments:

     toys which holds an array of tuples of type (name: String, quantity: Int).
     category which holds the category key to add to the toys.
     You can assume that the toy is already in the database, and don't need to check for that. You can also assume that there is no category key already in the toy.
 
 */

func getName(_ item: (name: String, amount: Int)) -> String {
    item.name
}

func createToy(name: String, amount: Int) -> (name: String, amount: Int) {
    (name: name, amount: amount)
}

func updateQuantity(_ items: [(name: String, amount: Int)], toy: String, amount: Int) ->  [(name: String, amount: Int)] {
    
    var updatedtems : [(name: String, amount: Int)] = []
    
    if items.count > 0 {
        
        for item in items {
            
            var updatedItem = (name: item.name, amount: item.amount)
            
            if item.name == toy {
                updatedItem.amount = amount
            }
            
            updatedtems.append(updatedItem)
            
        }
    }
    
    return updatedtems
}

func addCategory(_ items: [(name: String, amount: Int)], category: String) -> [(name: String, amount: Int, category: String)] {
    
    var revisedItems : [(name: String, amount: Int, category: String)] = []
    
    if items.count > 0 {
        
        for item in items {
            
            let revisedItem = (name: item.name, amount: item.amount, category: category)
            revisedItems.append(revisedItem)
            
        }
    }
    
    return revisedItems
}

// MARK: - SORU 12 (Exercism - Slice Sizing)

/*
 
 Task 1 : Implement the function, sliceSize(diameter: Double?, slices: Int?) -> Double?, which, given the diameter of a pizza and the number of slices per pizza returns the area of a slice. For negative diameters and for number of slices less than 1, return nil, as there is no such thing as a pizza with negative diameter and no way to slice a pizza into fewer than 1 slice. If either parameter is nil, also return nil
 
 Task 2 : You web application will pass four strings to your function, biggestSlice(diameterA: String, slicesA: String, diameterB: String, slicesB: String) -> String. The first and second strings are the diameter and number of slices of the first pizza respectively, and the third and fourth are the diameter and number of slices of the second pizza respectively. Implement biggestSlice so that it attempts to convert the diameter and number of slices for each pizza into a Double and an Int respectively. If both of these values can be obtained from the strings, use your first function to try to compute the area, otherwise the area for that slice is nil. Once the areas of both slices are obtained, compare the two areas using the following rules:

     If slice A's area is a Double and slice B's is nil, return "Slice A is bigger". If the reverse is true, return "Slice B is bigger".
     If both areas are Doubles, return "Slice A is bigger" or "Slice B is bigger" according to which slice has the greater area.
     If both areas are nil, or if both are Doubles and they are equal, return "Neither slice is bigger".
 
 */

func sliceSize(diameter: Double?, slices: Int?) -> Double? {
    
    guard let strongDiameter = diameter,
          let strongSlices = slices,
          strongDiameter >= 0,
          strongSlices >= 1 else {
        return nil
    }
    
    let radius = strongDiameter / 2
    let area = Double.pi * radius * radius
    return area / Double(strongSlices)
    
}

func biggestSlice(
    diameterA: String, slicesA: String,
    diameterB: String, slicesB: String
) -> String {
    let firstSlice = sliceSize(diameter: Double(diameterA), slices: Int(slicesA))
    let secondSlice = sliceSize(diameter: Double(diameterB), slices: Int(slicesB))
    
    switch (firstSlice, secondSlice) {
    case let (a?, nil):
        return "Slice A is bigger"
    case let (nil, b?):
        return "Slice B is bigger"
    case let (a?, b?):
        if a > b {
            return "Slice A is bigger"
        } else if b > a {
            return "Slice B is bigger"
        } else {
            return "Neither slice is bigger"
        }
    default:
        return "Neither slice is bigger"
    }
}


// MARK: - DERS NOTLARI

var greeting = "Hello, playground"

var cars = ["Ferrari", "Mustang", "Lamborghini"]

var carsWithAny = ["Ferrari", "Mustang", "Lamborghini", 123] as [Any]

cars[0]
cars[1]
cars.first
cars.last

var cities: [String] = [] //Boş String Array
var anotherCities: Array<String> = Array() //Cities ile aynı
var anotherCities2 = Array<String>() //Cities ile aynı
var anotherCities3 = [String]() //Cities ile aynı

cities.append("Ankara")
cities.append("İzmir")
cities.append("Adana")
cities.append("Maraş")

cities.endIndex
cities.lastIndex(of: "Maraş")
cities.count - 1

print(cities)
cities.count
cities.firstIndex(of: "İzmir")
cities.remove(at: 2)
cities.startIndex

var stringArray = Array(repeating: "Köpek", count: 3)

//Array in Array
//[[Any]] olarak tanımlandığı için string içierisinde int yazabildik
let matrix = [
    ["A", "B", 3],
    ["C","D"]
]

matrix[0][1]
matrix[0][2]
matrix.first?.last
matrix.last

//Nümerik Diziler

var numbers: [Int] = [1,2,3]
numbers.min()
numbers.max()

//Tuples in Switch
let switchTuple = (firstCase: true, secondCase: false)

switch switchTuple {
case (true,true):
    print("İkiside True")
case (true, false):
    print("İlki True İkinci False")
case (false, true):
    print("İlki True İkinci True")
case (false, false):
    print("İkiside False")
}

//Set(Küme), Unordered -> Swift 5.4 ile ordered Set kavramı geldi
//Set mükerrer eleman bulundurmaz. Set Hashable protokolüne conform eder. Faydası nedir?

var colors = Set<String>()
var myColors: Set<String> = ["Mavi","Siyah","Yeşil","Mor","Beyaz"]

myColors.count

var animals: Set<String> = ["Fıstık","Can","Masal","Sezar","Dudu","Kıtır","Şahin","Maya","Doğan"]
var myCars: Set<String> = ["Toyota","Kartal","Doğan","BMW","Şahin","Volvo","Porsche","Audi","BMW"]
var anotherCars: Set<String> = ["Anadol","Kartal"]

//Kesişim (intersection)
let intersection1 = animals.intersection(myCars)
let intersection2 = myCars.intersection(anotherCars)

//Birleşim (union)
let union1 = myCars.union(anotherCars)

let difference1 = anotherCars.symmetricDifference(myCars)
let difference2 = myCars.symmetricDifference(anotherCars)

let substraction1 = myCars.subtracting(anotherCars)

//Dictionary - Unordered, Orderec Dict Geldi.
//key - value

var dictionary: Dictionary<String,String> = Dictionary<String,String>()
var dictionary2 = [String: String]()
var dictionary3: [String: String] = [:]

var yemekler : [String: String] = ["Maraş": "İçli Köfte", "İskenderun": "Döner", "İzmir": "Boyoz", "Bursa": "İskender", "Sinop": "Mantı", "Mardin": "Sembusek", "Tokat": "Bat"]

yemekler["Bursa"]
yemekler.keys
yemekler.values
yemekler.isEmpty
yemekler.count





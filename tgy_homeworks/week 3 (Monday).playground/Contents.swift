import UIKit
import Foundation

// MARK: ÖDEV SORULARI VE CEVAPLARI

//MARK: SORU 1 (Project Euler - Largest Palindrome Product)

/*
 
 A palindromic number reads the same both ways. The largest palindrome made from the product of two 2-digit numbers is
 9009 = 91 × 99.
 Find the largest palindrome made from the product of two 3-digit numbers.
 
 */

func findLargestPalindromeProduct(in digits: Int) -> Int {
    
    let lowerBound: Int = Int(pow(10.0, Double(digits - 1)))
    let upperBound: Int = Int(pow(10.0, Double(digits))) - 1
    var largestPalindrome: Int = 0
    
    for firstNumber in stride(from: upperBound, through: lowerBound, by: -1) {
        
        for secondNumber in stride(from: firstNumber, through: lowerBound, by: -1) {
            
            let product = firstNumber * secondNumber
                        
            guard product > largestPalindrome else { break }
                        
            if product.isReversedEqual() && product > largestPalindrome {
                
                largestPalindrome = product
                                
            }
                        
        }
        
    }
    
    return largestPalindrome
    
}

extension Int {
    
    func isReversedEqual() -> Bool {
        
        let stringVersionOfInt: String = String(self)
        let reversedStringVersionOfInt: String = String(stringVersionOfInt.reversed())
        return stringVersionOfInt == reversedStringVersionOfInt
        
    }
    
}

print(findLargestPalindromeProduct(in: 2))

//MARK: SORU 2 (Project Euler - Smallest Multiple)

/*
 
 2520 is the smallest number that can be divided by each of the numbers from 1 to 10 without any remainder.
 What is the smallest positive number that is evenly divisible by all of the numbers from 1 to 20?
 
 */

func findSmallestMultipleV1(in range: ClosedRange<Int>) -> Int {
    
    for iterator in range.upperBound... {
        
        var isDividedAll: Bool = true
                
        for divider in range {
            
            if iterator % divider != 0 {
                isDividedAll = false
                break
            }
            
        }
        
        if isDividedAll {
            return iterator
        }
         
    }
    
    return 0

}

print(findSmallestMultipleV1(in: 1...10))

func findSmallestMultipleV2 (in range: ClosedRange<Int>) -> Int {
    
    let limit: Int = range.upperBound
    
    guard limit > 1 else { return 0}
    
    let primes: [Int] = findPrimes(in: limit)
    
    var result: Int = 1
    
    for prime in primes {
        
        var highestPower = prime
        
        while highestPower <= limit / prime {
            highestPower *= prime
        }
        
        result *= highestPower
        
    }
    
    return result
    
}

//Sieve of Eratosthenes (Eratosthen kalburu) Algoritması
func findPrimes(in number: Int) -> [Int] {

    guard number >= 2 else { return [] }
    
    var sequence = Array(2...number)
    var primes: [Int] = []
    
    while let tempPrime = sequence.first {
        primes.append(tempPrime)
        sequence.removeAll{ $0 % tempPrime == 0}
    }

    return primes
}

print(findSmallestMultipleV2(in: 1...20))

//MARK: SORU 3 (Project Euler - 10 001st Prime)

/*
 
 By listing the first six prime numbers: 2, 3, 5, 7, 11, and 13, we can see that the 6th prime is 13.
 What is the 10001st prime number?
 
 */

func findNthPrime(to step: Int) -> Int {
    
    guard step > 1 else { return 0 }
    
    if step == 1 { return 2 }
    
    var primeList: [Int] = [2]
    
    var tempPrimeNumber: Int = 3
    
    while primeList.count < step {
        
        var isPrime: Bool = true
        var sqrtTempPrimeNumber: Int = Int(Double(tempPrimeNumber).squareRoot())
        
        for prime in primeList {
            
            if prime > sqrtTempPrimeNumber { break }
            
            if tempPrimeNumber % prime == 0 {
                isPrime = false
                break
            }
            
        }
        
        if isPrime {
            primeList.append(tempPrimeNumber)
        }
        
        tempPrimeNumber += 2
        
    }

    
    return primeList.last ?? 0
    
}

print(findNthPrime(to: 10001))


//MARK: SORU 4 (Exercism - ETL)

/*
 
 You work for a company that makes an online multiplayer game called Lexiconia. To play the game, each player is given 13 letters, which they must rearrange to create words. Different letters have different point values, since it's easier to create words with some letters than others. The game was originally launched in English, but it is very popular, and now the company wants to expand to other languages as well. Different languages need to support different point values for letters. The point values are determined by how often letters are used, compared to other letters in that language. For example, the letter 'C' is quite common in English, and is only worth 3 points. But in Norwegian it's a very rare letter, and is worth 10 points. To make it easier to add new languages, your team needs to change the way letters and their point values are stored in the game.
 
 Your task is to change the data format of letters and their point values in the game.

 Currently, letters are stored in groups based on their score, in a one-to-many mapping.

    1 point: "A", "E", "I", "O", "U", "L", "N", "R", "S", "T",
    2 points: "D", "G",
    3 points: "B", "C", "M", "P",
    4 points: "F", "H", "V", "W", "Y",
    5 points: "K",
    8 points: "J", "X",
    10 points: "Q", "Z",
 
 This needs to be changed to store each individual letter with its score in a one-to-one mapping.

    "a" is worth 1 point.
    "b" is worth 3 points.
    "c" is worth 3 points.
    "d" is worth 2 points. etc.
 
 As part of this change, the team has also decided to change the letters to be lower-case rather than upper-case.
 
 */

struct ETL {
    
    static func transform(_ old: [String: [String]]) -> [String: Int] {
        
        var resultLetterAndScore: [String: Int] = [:]
        
        for (score, letters) in old {
            for letter in letters {
                resultLetterAndScore[letter.lowercased()] = Int(score)
            }
        }
        
        return resultLetterAndScore
    }
    
}

//MARK: SORU 5 (Exercism - Armstrong Numbers)

/*
 
 An Armstrong number is a number that is the sum of its own digits each raised to the power of the number of digits.

 For example:
    
    9 is an Armstrong number, because 9 = 9^1 = 9
    10 is not an Armstrong number, because 10 != 1^2 + 0^2 = 1
    153 is an Armstrong number, because: 153 = 1^3 + 5^3 + 3^3 = 1 + 125 + 27 = 153
    154 is not an Armstrong number, because: 154 != 1^3 + 5^3 + 4^3 = 1 + 125 + 64 = 190
    Write some code to determine whether a number is an Armstrong number.
 
 */

func isArmstrongNumber(_ number: Int) -> Bool {
    
    guard number >= 0 else { return false }
    
    let digitsOfNumber: [Character] = Array(String(number))
    let numberOfTotalDigits: Int = digitsOfNumber.count
    var sumOfDigitsRaisedPower: Int = 0
    
    for digit in digitsOfNumber {
        
        guard let convertedDigit: Int = Int(String(digit)) else { return false}
        
        let poweredDigits = pow(Double(convertedDigit), Double(numberOfTotalDigits))
        
        sumOfDigitsRaisedPower += Int(poweredDigits)
    }
    
    return sumOfDigitsRaisedPower == number
    
}

print(isArmstrongNumber(154))

//MARK: SORU 6 (Exercism - Grade School)

/*
 
 Given students' names along with the grade they are in, create a roster for the school.

 In the end, you should be able to:

 Add a student's name to the roster for a grade:
    "Add Jim to grade 2."
    "OK."
 Get a list of all students enrolled in a grade:
    "Which students are in grade 2?"
    "We've only got Jim right now."
 Get a sorted list of all students in all grades. Grades should be sorted as 1, 2, 3, etc., and students within a grade should be sorted alphabetically by name.
    "Who is enrolled in school right now?"
    "Let me think. We have Anna, Barb, and Charlie in grade 1, Alex, Peter, and Zoe in grade 2, and Jim in grade 5. So the answer is: Anna, Barb, Charlie, Alex, Peter, Zoe, and Jim."
 
 Note that all our students only have one name (it's a small town, what do you want?), and each student cannot be added more than once to a grade or the roster. If a test attempts to add the same student more than once, your implementation should indicate that this is incorrect.
 
 */

class GradeSchool {
    
    var studentList: [Int: Set<String>] = [:]
    
    func addStudent(_ name: String, grade: Int) -> Bool {
        guard !name.isEmpty else { return false }
        
        for (_, students) in studentList {
            if students.contains(name) {
                return false
            }
        }
        
        if studentList[grade] == nil {
            studentList[grade] = []
        }
        
        return studentList[grade]!.insert(name).inserted
    }
    
    func studentsInGrade(_ grade: Int) -> [String] {
        return studentList[grade]?.sorted() ?? []
    }
    
    func roster() -> [String] {
        var allStudents: [String] = []
        
        let sortedGrades = studentList.keys.sorted()
        
        for grade in sortedGrades {
            if let students = studentList[grade] {
                allStudents += students.sorted()
            }
        }
        
        return allStudents
    }
}

//MARK: SORU 7 (Exercism - Grains)

/*
 
 There once was a wise servant who saved the life of a prince. The king promised to pay whatever the servant could dream up. Knowing that the king loved chess, the servant told the king he would like to have grains of wheat. One grain on the first square of a chessboard, with the number of grains doubling on each successive square.
 
 Calculate the number of grains of wheat on a chessboard.

 A chessboard has 64 squares. Square 1 has one grain, square 2 has two grains, square 3 has four grains, and so on, doubling each time.

 Write code that calculates:

 the number of grains on a given square
 the total number of grains on the chessboard
 
 */

enum GrainsError: Error {
    case inputTooLow
    case inputTooHigh
}

struct Grains {
  
  static func square(_ num: Int) throws -> UInt64 {
    guard num >= 1 else { throw GrainsError.inputTooLow }
    guard num <= 64 else { throw GrainsError.inputTooHigh }
    return 1 << (num - 1)
  }

  static var total: UInt64 {
    return UInt64.max
  }
}

//MARK: SORU 8 (Exercism - Hamming)

/*
 
 Your body is made up of cells that contain DNA. Those cells regularly wear out and need replacing, which they achieve by dividing into daughter cells. In fact, the average human body experiences about 10 quadrillion cell divisions in a lifetime!

 When cells divide, their DNA replicates too. Sometimes during this process mistakes happen and single pieces of DNA get encoded with the incorrect information. If we compare two strands of DNA and count the differences between them, we can see how many mistakes occurred. This is known as the "Hamming distance".

 The Hamming distance is useful in many areas of science, not just biology, so it's a nice phrase to be familiar with :)
 
 Calculate the Hamming distance between two DNA strands.

 We read DNA using the letters C, A, G and T. Two strands might look like this:

 GAGCCTACTAACGGGAT
 CATCGTAATGACGGCCT
 ^ ^ ^  ^ ^    ^^
 They have 7 differences, and therefore the Hamming distance is 7.
 
 The Hamming distance is only defined for sequences of equal length, so an attempt to calculate it between sequences of different lengths should not work.
 
 */

enum HammingDistanceError: Error {
    case lenghtsDoNotMatch
}

func compute(_ dnaSequence: String, against: String) throws -> Int? {
    
    var dnaSequenceArray: [Character] = Array(dnaSequence)
    var againstArray: [Character] = Array(against)
    var hammingDistance: Int = 0
        
    guard dnaSequenceArray.count == againstArray.count else { throw HammingDistanceError.lenghtsDoNotMatch }
    
    for index in 0..<dnaSequenceArray.count{
        
        if dnaSequenceArray[index] != againstArray[index] {
            hammingDistance += 1
        }
        
    }
    
    
    return hammingDistance
}

print(try compute("GAGCCTACTAACGGGAT", against: "CATCGTAATGACGGCCT") ?? -1)

//MARK: COPY-ON-WRITE Nedir?

/*
 
 Bir nesne kopyalanıp değişiklik yapılana kadar kopya oluşturulmaz. İki değişken aynı underlying belleği paylaşır. Ne zamanki birinde mutasyon (değişiklik) yapılır, işte o anda gerçek kopya oluşturulur.
 
 */

//MARK: Static Nedir?

/*
 
 Tip seviyesinde tanımlama yapar (örnek → sınıfın, struct’ın, enum’un kendisine ait olur). Instance’a değil, doğrudan tipe bağlıdır. Yani static, her instance için ayrı ayrı değil, ortak bir değişken/metot tanımlar.
 
 */

//MARK: Static Func Nedir?

/*
 
 Bir fonksiyonun tip seviyesinde olduğunu belirtir. Instance oluşturmadan direkt tip üzerinden çağrılır.
 
 */

//MARK: Public Nedir?

/*
 
 Erişim denetimi (access control) için kullanılır.

 Swift’te erişim seviyeleri:

 private → sadece bulunduğu scope (sınıf/struct/extension) içinde

 fileprivate → aynı dosya içinde

 internal (varsayılan) → aynı module (proje) içinde

 public → başka modüllerden kullanılabilir, ama override/extend edilemez

 open → başka modüllerden kullanılabilir ve override/extend edilebilir
 
 */


//MARK: DERS NOTLARI

//MARK: GENERICS

/*
 
 Tip bağımsız şekilde işlem yapabilen yapılardır.
 
 */

//let cities = ["Ankara", "İzmir", "Adana"]
//let numbers: [Int] = [1, 2, 3]
//let doubleNumbers: [Double] = [1.0, 2.0, 3.0]
//
//func printCityName(cities: [String]) {
//    for city in cities {
//        print(city)
//    }
//}
//
//printCityName(cities: cities)
//
//func printNumbers(numbers: [Int]) {
//    for number in numbers {
//        print(number)
//    }
//}
//
//printNumbers(numbers: numbers)
//
//func printDoubleNumbers(numbers: [Double]) {
//    for number in numbers {
//        print(number)
//    }
//}
//
//printDoubleNumbers(numbers: doubleNumbers)
//
//func anyArray<T>(_ array: [T]) {
//    array.map {
//        print($0)
//    }
//}
//
//anyArray(numbers)
//anyArray(doubleNumbers)
//anyArray(cities)
//
////Generic ifade kullanarak 2 sayının toplamını dönen bir fonksiyon yazınız
//func sumOfTwoNumber<T: Numeric>(_ a: T, _ b: T) -> T {
//    return a + b
//}
//
//sumOfTwoNumber(3.6, 5)
//sumOfTwoNumber(1, 2)
//sumOfTwoNumber(Double.pi, 1)
//
//
////Generic kullanarak bir elemanın array kaçıncı indeksinde olduğunu bulunuz.
//func findIndex<T: Equatable>(of element: T, in array: [T]) -> Int? {
//    for (index, element) in array.enumerated() where element == element {
//        return index
//    }
//    return nil
//}
//
//findIndex(of: "İstanbul", in: cities)
//findIndex(of: 1, in: numbers)
//findIndex(of: 3.14, in: doubleNumbers)
//
////MARK: CLASS & STRUCT
//
///*
// Reference Type && Value Type
// Class -> Reference Type -> Kalıtım Var -> Heap -> Gelişi güzel
// Struct -> Value Type -> Protocol ile Kalıtım var (Multiple) -> Stack -> Hızlıdır
// */
//
//class Arac {
//    
//    var tekerlekSayisi: Int
//    var renk: String
//    
//    init(tekerlekSayisi: Int, renk: String) {
//        self.tekerlekSayisi = tekerlekSayisi
//        self.renk = renk
//    }
//
//}
//
//let bmw: Arac = Arac(tekerlekSayisi: 4, renk: "Mavi")
//bmw.renk
//bmw.tekerlekSayisi
//
//let bmw2 = bmw
//bmw.renk = "Beyaz"
//bmw.renk
//bmw2.renk
//
////Copy-on-write
//var a = [1,2,3]
//var b = a
//
//enum YakitTipi {
//    case elektrik
//    case hibrit
//    case benzin
//    case dizel
//    case lpg
//}
//
//struct Araba {
//    
//    var model: Int
//    var yakitTipi: YakitTipi
//
//}
//
//var araba = Araba(model: 2025, yakitTipi: .elektrik)
//araba.model
//araba.yakitTipi
//
//var araba2 = araba
//araba.yakitTipi = .hibrit
//araba.yakitTipi
//araba2.yakitTipi
//
//class Engine {
//    var engieVolume: Int = 1000
//}
//
//class Vehicle {
//    var model: Int = 2025
//    var engine: Engine
//    
//    init() {
//        engine = Engine()
//    }
//}
//
//class Arabam: Vehicle {
//    var tekerlekSayisi: Int
//    var renk: String
//    
//    init(tekerlekSayisi: Int, renk: String) {
//        self.tekerlekSayisi = tekerlekSayisi
//        self.renk = renk
//    }
//}
//
//let arabam = Arabam(tekerlekSayisi: 5, renk: "Mor")
//arabam.model

//static fonksiyon, static,public kullanımlarını araştır


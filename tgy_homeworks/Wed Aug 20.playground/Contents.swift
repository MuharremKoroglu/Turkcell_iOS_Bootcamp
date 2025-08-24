import UIKit

//MARK: ÖDEV SORULARI VE CEVAPLARI

//MARK: - SORU 1 (Project Euler - Largest Product in a Series)

/*
 
 The four adjacent digits in the 1000-digit number that have the greatest product are 9 × 9 × 8 × 9 = 5832.
 
 73167176531330624919225119674426574742355349194934
 96983520312774506326239578318016984801869478851843
 85861560789112949495459501737958331952853208805511
 12540698747158523863050715693290963295227443043557
 66896648950445244523161731856403098711121722383113
 62229893423380308135336276614282806444486645238749
 30358907296290491560440772390713810515859307960866
 70172427121883998797908792274921901699720888093776
 65727333001053367881220235421809751254540594752243
 52584907711670556013604839586446706324415722155397
 53697817977846174064955149290862569321978468622482
 83972241375657056057490261407972968652414535100474
 82166370484403199890008895243450658541227588666881
 16427171479924442928230863465674813919123162824586
 17866458359124566529476545682848912883142607690042
 24219022671055626321111109370544217506941658960408
 07198403850962455444362981230987879927244284909188
 84580156166097919133875499200524063689912560717606
 05886116467109405077541002256983155200055935729725
 71636269561882670428252483600823257530420752963450
 
 Find the thirteen adjacent digits in the 1000-digit number that have the greatest product. What is the value of this product?
 
 */

let rawNumber = """
73167176531330624919225119674426574742355349194934
96983520312774506326239578318016984801869478851843
85861560789112949495459501737958331952853208805511
12540698747158523863050715693290963295227443043557
66896648950445244523161731856403098711121722383113
62229893423380308135336276614282806444486645238749
30358907296290491560440772390713810515859307960866
70172427121883998797908792274921901699720888093776
65727333001053367881220235421809751254540594752243
52584907711670556013604839586446706324415722155397
53697817977846174064955149290862569321978468622482
83972241375657056057490261407972968652414535100474
82166370484403199890008895243450658541227588666881
16427171479924442928230863465674813919123162824586
17866458359124566529476545682848912883142607690042
24219022671055626321111109370544217506941658960408
07198403850962455444362981230987879927244284909188
84580156166097919133875499200524063689912560717606
05886116467109405077541002256983155200055935729725
71636269561882670428252483600823257530420752963450
"""

let digits = rawNumber.compactMap { $0.wholeNumberValue }
let windowSize = 13

var windowStart = 0
var currentProduct: UInt64 = 1
var zerosInWindow = 0
var maxProduct: UInt64 = 0

for windowEnd in 0..<digits.count {
    let newDigit = digits[windowEnd]
    
    if newDigit == 0 {
        zerosInWindow += 1
    } else {
        currentProduct *= UInt64(newDigit)
    }
    
    while windowEnd - windowStart + 1 > windowSize {
        let outgoingDigit = digits[windowStart]
        if outgoingDigit == 0 {
            zerosInWindow -= 1
        } else {
            currentProduct /= UInt64(outgoingDigit)
        }
        windowStart += 1
    }
    
    if windowEnd - windowStart + 1 == windowSize && zerosInWindow == 0 {
        maxProduct = max(maxProduct, currentProduct)
    }
}

print("En büyük çarpım: \(maxProduct)")

//MARK: - SORU 2 (Project Euler - Special Pythagorean Triplet)

/*
 
 A Pythagorean triplet is a set of three natural numbers, a < b < c, for which,
 
 a^2 + b^2 = c^2.
 
 For example, 3^2 + 4^2 = 9 + 16 = 25 = 5^2
 
 There exists exactly one Pythagorean triplet for which a + b + c = 1000.
 
 Find the product abc.
 
 */

let targetSum = 1000
var productOfTriplet = 0

outerLoop: for sideA in 1..<targetSum {
    for sideB in sideA..<targetSum {
        let sideC = targetSum - sideA - sideB
        
        if sideA * sideA + sideB * sideB == sideC * sideC {
            productOfTriplet = sideA * sideB * sideC
            print("a = \(sideA), b = \(sideB), c = \(sideC)")
            break outerLoop
        }
    }
}

print("Pisagor üçlüsünün çarpımı: \(productOfTriplet)")

//MARK: - SORU 3 (Project Euler - Summation of Primes)

/*
 
 The sum of the primes below 10 is 2 + 3 + 5 + 7 = 17.
 
 Find the sum of all the primes below two million.
 
 */

let limit = 2_000_000
var isPrime = [Bool](repeating: true, count: limit)
isPrime[0] = false
isPrime[1] = false

let upperBound = Int(Double(limit).squareRoot())

for candidate in 2...upperBound {
    
    if isPrime[candidate] {
        var multiple = candidate * candidate
        while multiple < limit {
            isPrime[multiple] = false
            multiple += candidate
        }
    }
    
}

var primeSum: Int64 = 0

for number in 2..<limit {
    
    if isPrime[number] {
        primeSum += Int64(number)
    }
    
}

print("2 milyon altındaki asal sayıların toplamı: \(primeSum)")

//MARK: - SORU 4 (Exercism - Isogram)

/*
 
 Determine if a word or phrase is an isogram.

 An isogram (also known as a "non-pattern word") is a word or phrase without a repeating letter, however spaces and hyphens are allowed to appear multiple times.

 Examples of isograms:

 lumberjacks
 background
 downstream
 six-year-old
 
 The word isograms, however, is not an isogram, because the s repeats.
 
 */

func isIsogram(_ string: String) -> Bool {

  var lowercasedWord: String = string.lowercased()
  var characters: Set<Character> = []

  for character in lowercasedWord {

    if character == " " || character == "-" {
      continue
    }

    if characters.contains(character) {
      return false
    }

    characters.insert(character)

  }

  return true
  
}

//MARK: - SORU 5 (Exercism - List Ops)

/*
 
 Implement basic list operations.

 In functional languages list operations like length, map, and reduce are very common. Implement a series of basic list operations, without using existing functions.

 The precise number and names of the operations to be implemented will be track dependent to avoid conflicts with existing names, but the general operations you will implement include:

 append (given two lists, add all items in the second list to the end of the first list);
 concatenate (given a series of lists, combine all items in all lists into one flattened list);
 filter (given a predicate and a list, return the list of all items for which predicate(item) is True);
 length (given a list, return the total number of items within it);
 map (given a function and a list, return the list of the results of applying function(item) on all items);
 foldl (given a function, a list, and initial accumulator, fold (reduce) each item into the accumulator from the left);
 foldr (given a function, a list, and an initial accumulator, fold (reduce) each item into the accumulator from the right);
 reverse (given a list, return a list with all the original items, but in reversed order).
 
 Note, the ordering in which arguments are passed to the fold functions (foldl, foldr) is significant.
 
 */

struct ListOps {
    
    static func append<T>(_ first: [T], _ second: [T]) -> [T] {
        var result: [T] = []
        for item in first {
            result.append(item)
        }
        for item in second {
            result.append(item)
        }
        return result
    }
    
    static func concat<T>(_ lists: [[T]]) -> [T] {
        var result: [T] = []
        for list in lists {
            for item in list {
                result.append(item)
            }
        }
        return result
    }
    
    static func filter<T>(_ list: [T], predicate: (T) -> Bool) -> [T] {
        var result: [T] = []
        for item in list {
            if predicate(item) {
                result.append(item)
            }
        }
        return result
    }
    
    static func length<T>(_ list: [T]) -> Int {
        var count = 0
        for _ in list {
            count += 1
        }
        return count
    }
    
    static func map<T, U>(_ list: [T], transform: (T) -> U) -> [U] {
        var result: [U] = []
        for item in list {
            result.append(transform(item))
        }
        return result
    }
    
    static func foldLeft<T, U>(_ list: [T], accumulated initial: U, combine: (T, U) -> U) -> U {
    var acc = initial
    for item in list {
        acc = combine(item, acc)
    }
    return acc
}
    
    static func foldRight<T, U>(_ list: [T], accumulated initial: U, combine: (T, U) -> U) -> U {
        var acc = initial
        for item in list.reversed() {
            acc = combine(item, acc)
        }
        return acc
    }
    
    static func reverse<T>(_ list: [T]) -> [T] {
        var result: [T] = []
        for item in list {
            result.insert(item, at: 0)
        }
        return result
    }
}

//MARK: - SORU 6 (Exercism - Nucleotide Count)

/*
 
 Each of us inherits from our biological parents a set of chemical instructions known as DNA that influence how our bodies are constructed. All known life depends on DNA!
 
 DNA is a long chain of other chemicals and the most important are the four nucleotides, adenine, cytosine, guanine and thymine. A single DNA chain can contain billions of these four nucleotides and the order in which they occur is important! We call the order of these nucleotides in a bit of DNA a "DNA sequence".

 We represent a DNA sequence as an ordered collection of these four nucleotides and a common way to do that is with a string of characters such as "ATTACG" for a DNA sequence of 6 nucleotides. 'A' for adenine, 'C' for cytosine, 'G' for guanine, and 'T' for thymine.

 Given a string representing a DNA sequence, count how many of each nucleotide is present. If the string contains characters that aren't A, C, G, or T then it is invalid and you should signal an error.
 
 For example:

 "GATTACA" -> 'A': 3, 'C': 1, 'G': 1, 'T': 2
 "INVALID" -> error
 
 */

enum NucleotideCountErrors: Error {
    case invalidNucleotide
}

struct DNA {
    
    let strand: String
    
    init(strand: String) throws {
        for ch in strand {
            if ch != "A" && ch != "C" && ch != "G" && ch != "T" {
                throw NucleotideCountErrors.invalidNucleotide
            }
        }
        self.strand = strand
    }
    
    func counts() -> [String: Int] {
        
        var counts: [String: Int] = ["A": 0, "C": 0, "G": 0, "T": 0]
        
        for character in strand {
            counts[String(character), default: 0] += 1
        }
        
        return counts
    }
}

//MARK: - SORU 7 (Exercism - Raindrops)

/*
 
 Raindrops is a slightly more complex version of the FizzBuzz challenge, a classic interview question.
 
 Your task is to convert a number into its corresponding raindrop sounds.

 If a given number:

 is divisible by 3, add "Pling" to the result.
 is divisible by 5, add "Plang" to the result.
 is divisible by 7, add "Plong" to the result.
 is not divisible by 3, 5, or 7, the result should be the number as a string.
 
 28 is divisible by 7, but not 3 or 5, so the result would be "Plong".
 30 is divisible by 3 and 5, but not 7, so the result would be "PlingPlang".
 34 is not divisible by 3, 5, or 7, so the result would be "34".
 
 */

func raindrops(_ number: Int) -> String {
  var resultString: String = ""

  if number % 3 == 0 {
    resultString.append("Pling")
  }

  if number % 5 == 0 {
    resultString.append("Plang")
  }

  if number % 7 == 0 {
    resultString.append("Plong")
  }

  return resultString.isEmpty ? String(number) : resultString
}

//MARK: - SORU 8 (Exercism - Resistor Color Duo)

/*
 
 If you want to build something using a Raspberry Pi, you'll probably use resistors. For this exercise, you need to know two things about them:

 Each resistor has a resistance value.
 Resistors are small - so small in fact that if you printed the resistance value on them, it would be hard to read.
 To get around this problem, manufacturers print color-coded bands onto the resistors to denote their resistance values. Each band has a position and a numeric value.

 The first 2 bands of a resistor have a simple encoding scheme: each color maps to a single number. For example, if they printed a brown band (value 1) followed by a green band (value 5), it would translate to the number 15.

 In this exercise you are going to create a helpful program so that you don't have to remember the values of the bands. The program will take color names as input and output a two digit number, even if the input is more than two colors!

 The band colors are encoded as follows:

    black: 0
    brown: 1
    red: 2
    orange: 3
    yellow: 4
    green: 5
    blue: 6
    violet: 7
    grey: 8
    white: 9
 
 From the example above: brown-green should return 15, and brown-green-violet should return 15 too, ignoring the third color.
 
 */

enum ResistorColorDuo {
  
    static func value(for colors: [String]) -> Int {
      
        let colorsDictionary: [String: Int] = [
          "black": 0,
          "brown": 1,
          "red": 2,
          "orange": 3,
          "yellow": 4,
          "green": 5,
          "blue": 6,
          "violet": 7,
          "grey": 8,
          "white": 9
        ]
        
        let firstColor = colors[0]
        let secondColor = colors[1]
        
        guard let firstValue = colorsDictionary[firstColor], let secondValue = colorsDictionary[secondColor] else {
            return 0
        }
      
        return firstValue * 10 + secondValue
    }
  
}

//MARK: DERS NOTLARI

//MARK: PROTOCOL

/*
 
 Interface
 OOP -> POP (Protocol Oriented Programming)
 Sözleşme gibidir, uyulması zorunlu değildir. Optinal protokollerde vardır.
 Method, property taslak olarak tanımlanır.

 */

protocol GameFight {
    func shot()
}

protocol Player {
    var playerName: String { get }
    var alive: Bool { get set }
    var health: Int { get set }
}

enum Genre {
    case war
    case race
}

enum GamePlatform {
    case mobile
    case xbox
    case computer
}

class Game: Player, GameFight {
    
    var playerName: String
    var alive: Bool = true
    var health: Int = 3
    var name: String
    var platform: GamePlatform
    var genre: Genre
    
    func shot() {
        
        if health > 0 {
            health -= 1
            if health == 0 {
                alive = false
            }
        } else {
            alive = false
        }
        
        let healthStatus = alive ? String(repeating: "❤️", count: health) : "☠️"
        
        print("\(playerName), health status: \(healthStatus)")
    }
    
    init(
        playerName: String,
        alive: Bool,
        health: Int,
        name: String,
        platform: GamePlatform,
        genre: Genre
    ) {
        self.playerName = playerName
        self.alive = alive
        self.health = health
        self.name = name
        self.platform = platform
        self.genre = genre
    }
    
    
}

let game: Game = .init(playerName: "Muharrem", alive: true, health: 3, name: "Test", platform: .mobile, genre: .war)
game.alive
game.health
game.shot()
game.alive
game.health
game.shot()
game.alive
game.health
game.shot()






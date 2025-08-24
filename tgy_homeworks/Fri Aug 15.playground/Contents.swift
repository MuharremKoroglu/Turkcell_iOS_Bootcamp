import UIKit

// MARK: ÖDEV SORULARI VE CEVAPLARI

// MARK: - SORU 1

/*
 
 Sayının asal olup olmadığını bulan extension yazınız.
 
 */

extension Int {
    
    func isPrimeNumber() -> Bool {
        
        var index = 3
        
        if self <= 1 {
            return false
        }
        
        if self == 2 {
            return true
        }
        
        if self % 2 == 0 {
            return false
        }
        
        while index * index <= self {
            
            if self % index == 0 {
                return false
            }
            
        }
        
        return true
        
    }
    
}

4.isPrimeNumber()


// MARK: - SORU 2 (Exercism - Leap)

/*
 
 A leap year (in the Gregorian calendar) occurs:

 In every year that is evenly divisible by 4.
 Unless the year is evenly divisible by 100, in which case it's only a leap year if the year is also evenly divisible by 400.
 Some examples:

 1997 was not a leap year as it's not divisible by 4.
 1900 was not a leap year as it's not divisible by 400.
 2000 was a leap year!
 
 */

struct Year {

  let calendarYear: Int

  init(calendarYear: Int) {
    self.calendarYear = calendarYear
  }

  var isLeapYear: Bool {
    calendarYear % 4 == 0 && (calendarYear % 100 != 0 || calendarYear % 400 == 0)
  }

}

// MARK: - SORU 3 (Exercism - RNA Transcription)

/*
 
 Your task is to determine the RNA complement of a given DNA sequence.
 Both DNA and RNA strands are a sequence of nucleotides.
 The four nucleotides found in DNA are adenine (A), cytosine (C), guanine (G), and thymine (T).
 The four nucleotides found in RNA are adenine (A), cytosine (C), guanine (G), and uracil (U).
 Given a DNA strand, its transcribed RNA strand is formed by replacing each nucleotide with its complement:

 G -> C
 C -> G
 T -> A
 A -> U
 
 */

func toRna(_ dna: String) -> String {
    
    var transcribedNucleotide: String = ""
    var lowerCasedDna: String = dna.lowercased()
    
    if !dna.isEmpty {
        
        for nucleotide in lowerCasedDna {
            
            switch nucleotide {
            case "a":
                transcribedNucleotide.append("u")
            case "t":
                transcribedNucleotide.append("a")
            case "g":
                transcribedNucleotide.append("c")
            case "c":
                transcribedNucleotide.append("g")
            default:
                ""
            }
        }
        
    }
    
    return transcribedNucleotide.uppercased()
    
}

// MARK: - SORU 4 (Exercism - Space Age)

/*
 
 The year is 2525 and you've just embarked on a journey to visit all planets in the Solar System (Mercury, Venus, Earth, Mars, Jupiter, Saturn, Uranus and Neptune). The first stop is Mercury, where customs require you to fill out a form (bureaucracy is apparently not Earth-specific). As you hand over the form to the customs officer, they scrutinize it and frown. "Do you really expect me to believe you're just 50 years old? You must be closer to 200 years old!"

 Amused, you wait for the customs officer to start laughing, but they appear to be dead serious. You realize that you've entered your age in Earth years, but the officer expected it in Mercury years! As Mercury's orbital period around the sun is significantly shorter than Earth, you're actually a lot older in Mercury years. After some quick calculations, you're able to provide your age in Mercury Years. The customs officer smiles, satisfied, and waves you through. You make a mental note to pre-calculate your planet-specific age before future customs checks, to avoid such mix-ups.
 
 Given an age in seconds, calculate how old someone would be on a planet in our Solar System.

 One Earth year equals 365.25 Earth days, or 31,557,600 seconds. If you were told someone was 1,000,000,000 seconds old, their age would be 31.69 Earth-years.

 For the other planets, you have to account for their orbital period in Earth Years:

    Planet      Orbital period in Earth Years
    Mercury     0.2408467
    Venus       0.61519726
    Earth       1.0
    Mars        1.8808158
    Jupiter     11.862615
    Saturn      29.447498
    Uranus      84.016846
    Neptune     164.79132


 */

struct SpaceAge {

  enum Planet: String {
    case mercury, venus, earth, mars, jupiter, saturn, uranus, neptune

    var orbitalPeriodInEarthYears: Double {
        switch self {
        case .mercury: return 0.2408467
        case .venus:   return 0.61519726
        case .earth:   return 1.0
        case .mars:    return 1.8808158
        case .jupiter: return 11.862615
        case .saturn:  return 29.447498
        case .uranus:  return 84.016846
        case .neptune: return 164.79132
        }
    }
  }

  let secondsEarthYear: Double = 31_557_600.0

  let ageInSeconds: Double

  init(_ ageInSeconds: Double) {
    self.ageInSeconds = ageInSeconds
  }

  var onMercury: Double {
    return calculateAgeAccordingToPlanet(planetName: .mercury)
  }

  var onVenus: Double {
    return calculateAgeAccordingToPlanet(planetName: .venus)
  }
  
  var onEarth: Double {
    return calculateAgeAccordingToPlanet(planetName: .earth)
  }

  var onMars: Double {
    return calculateAgeAccordingToPlanet(planetName: .mars)
  }

  var onJupiter: Double {
    return calculateAgeAccordingToPlanet(planetName: .jupiter)
  }

  var onSaturn: Double {
    return calculateAgeAccordingToPlanet(planetName: .saturn)
  }

  var onUranus: Double {
    return calculateAgeAccordingToPlanet(planetName: .uranus)
  }

  var onNeptune: Double {
    return calculateAgeAccordingToPlanet(planetName: .neptune)
  }

  private func calculateAgeAccordingToPlanet(planetName: Planet) -> Double {
    let earthAge: Double = ageInSeconds / secondsEarthYear
    return earthAge / planetName.orbitalPeriodInEarthYears
  }
}

// MARK: - SORU 5 (Exercism - Sum of Multiples)

/*
 
 You work for a company that makes an online, fantasy-survival game.

 When a player finishes a level, they are awarded energy points. The amount of energy awarded depends on which magical items the player found while exploring that level.
 
 Your task is to write the code that calculates the energy points that get awarded to players when they complete a level.

 The points awarded depend on two things:

 The level (a number) that the player completed.
 The base value of each magical item collected by the player during that level.
 The energy points are awarded according to the following rules:

 For each magical item, take the base value and find all the multiples of that value that are less than the level number.
 Combine the sets of numbers.
 Remove any duplicates.
 Calculate the sum of all the numbers that are left.
 Let's look at an example:

 The player completed level 20 and found two magical items with base values of 3 and 5.

 To calculate the energy points earned by the player, we need to find all the unique multiples of these base values that are less than level 20.

 Multiples of 3 less than 20: {3, 6, 9, 12, 15, 18}
 Multiples of 5 less than 20: {5, 10, 15}
 Combine the sets and remove duplicates: {3, 5, 6, 9, 10, 12, 15, 18}
 Sum the unique multiples: 3 + 5 + 6 + 9 + 10 + 12 + 15 + 18 = 78
 Therefore, the player earns 78 energy points for completing level 20 and finding the two magical items with base values of 3 and 5.


 */

func toLimit(_ limit: Int, inMultiples: [Int]) -> Int {
    
    var uniqueMultiples: Set<Int> = []
    var sumOfMultiples: Int = 0
    
    for baseValue in inMultiples {
        
        guard baseValue != 0 else {continue}
        
        guard baseValue < limit else {continue}
        
        for multiple in stride(from: baseValue, to: limit, by: baseValue) {
            uniqueMultiples.insert(multiple)
        }
    }
    
    for multiple in uniqueMultiples {
        sumOfMultiples += multiple
    }
    
    return sumOfMultiples
    
}

// MARK: - SORU 6 (Exercism - Two Fer)

/*
 
 In some English accents, when you say "two for" quickly, it sounds like "two fer". Two-for-one is a way of saying that if you buy one, you also get one for free. So the phrase "two-fer" often implies a two-for-one offer.

 Imagine a bakery that has a holiday offer where you can buy two cookies for the price of one ("two-fer one!"). You take the offer and (very generously) decide to give the extra cookie to someone else in the queue.

 Instructions
 Your task is to determine what you will say as you give away the extra cookie.

 If you know the person's name (e.g. if they're named Do-yun), then you will say:

 One for Do-yun, one for me.
 If you don't know the person's name, you will say you instead.

 One for you, one for me.
 Here are some examples:

 Name    Dialogue
 Alice    One for Alice, one for me.
 Bohdan    One for Bohdan, one for me.
 One for you, one for me.
 Zaphod    One for Zaphod, one for me.
 
 */

func twoFer(name: String? = nil) -> String {
    
    if let name, !name.isEmpty {
        return "One for \(name), one for me."
    }
    
    return "One for you, one for me."
    
}

// MARK: - SORU 7 (Exercism - Reverse String)

/*
 
 Reversing strings (reading them from right to left, rather than from left to right) is a surprisingly common task in programming.

 For example, in bioinformatics, reversing the sequence of DNA or RNA strings is often important for various analyses, such as finding complementary strands or identifying palindromic sequences that have biological significance.
 
 Your task is to reverse a given string.

 Some examples:

 Turn "stressed" into "desserts".
 Turn "strops" into "sports".
 Turn "racecar" into "racecar".
 
 */

func reverseString(_ input : String) -> String {
  var tempInputArray: [Character] = Array(input)
  var lastResult: String = ""

  if tempInputArray != [] {
    for index in stride(from: tempInputArray.count - 1, through: 0, by: -1) {
      lastResult.append(tempInputArray[index])
    }
  }

    return lastResult
}

// MARK: - SORU 8 (Exercism - Resistor Color)

/*
 
 If you want to build something using a Raspberry Pi, you'll probably use resistors. For this exercise, you need to know two things about them:

 Each resistor has a resistance value.
 Resistors are small - so small in fact that if you printed the resistance value on them, it would be hard to read.
 To get around this problem, manufacturers print color-coded bands onto the resistors to denote their resistance values. Each band has a position and a numeric value.

 The first 2 bands of a resistor have a simple encoding scheme: each color maps to a single number.

 In this exercise you are going to create a helpful program so that you don't have to remember the values of the bands.

 These colors are encoded as follows:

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
 The goal of this exercise is to create a way:

 to look up the numerical value associated with a particular color band
 to list the different band colors
 Mnemonics map the colors to the numbers, that, when stored as an array, happen to map to their index in the array: Better Be Right Or Your Great Big Values Go Wrong.

 More information on the color encoding of resistors can be found in the Electronic color code Wikipedia article.
 
 */

enum ResistorColor {
    
    static let colors = [
        "black", "brown", "red", "orange", "yellow",
        "green", "blue", "violet", "grey", "white"
    ]
    
    enum CustomColorError: Error {
        case emptyColorName
        case invalidColorName
    }
    
    static func colorCode(for name: String) throws -> Int {
        
        let lowercasedColorName = name.lowercased()
        
        guard name != "" else {
            throw CustomColorError.emptyColorName
        }
        
        guard let colorCode = colors.firstIndex(of: lowercasedColorName) else {
            throw CustomColorError.invalidColorName
        }
        
        return colorCode
                
    }
    
}

// MARK: - SORU 9 (Exercism - Darts)

/*
 
 Calculate the points scored in a single toss of a Darts game.

 Darts is a game where players throw darts at a target.

 In our particular instance of the game, the target rewards 4 different amounts of points, depending on where the dart lands:
 
 If the dart lands outside the target, player earns no points (0 points).
 If the dart lands in the outer circle of the target, player earns 1 point.
 If the dart lands in the middle circle of the target, player earns 5 points.
 If the dart lands in the inner circle of the target, player earns 10 points.
 The outer circle has a radius of 10 units (this is equivalent to the total radius for the entire target), the middle circle a radius of 5 units, and the inner circle a radius of 1. Of course, they are all centered at the same point — that is, the circles are concentric defined by the coordinates (0, 0).

 Given a point in the target (defined by its Cartesian coordinates x and y, where x and y are real), calculate the correct score earned by a dart landing at that point.
 
 */

func dartScore(x: Double, y: Double) -> Int {
    let dx = x - 0.0
    let dy = y - 0.0
    
    let distanceToCenter: Double = (dx*dx + dy*dy).squareRoot()
    
    if distanceToCenter <= 1.0 {
        return 10
    } else if distanceToCenter <= 5.0 {
        return 5
    } else if distanceToCenter <= 10.0 {
        return 1
    } else {
        return 0
    }
}

// MARK: - SORU 10 (Exercism - Bob)

/*
 
 Bob is a lackadaisical teenager. He likes to think that he's very cool. And he definitely doesn't get excited about things. That wouldn't be cool.

 When people talk to him, his responses are pretty limited.
 
 Your task is to determine what Bob will reply to someone when they say something to him or ask him a question.

 Bob only ever answers one of five things:

 "Sure." This is his response if you ask him a question, such as "How are you?" The convention used for questions is that it ends with a question mark.
 "Whoa, chill out!" This is his answer if you YELL AT HIM. The convention used for yelling is ALL CAPITAL LETTERS.
 "Calm down, I know what I'm doing!" This is what he says if you yell a question at him.
 "Fine. Be that way!" This is how he responds to silence. The convention used for silence is nothing, or various combinations of whitespace characters.
 "Whatever." This is what he answers to anything else.
 
 */

struct Bob {
    
    static func response(_ message: String) -> String {
        
        let trimmed = message.trimmingCharacters(in: .whitespacesAndNewlines)
        
        if trimmed.isEmpty {
            return "Fine. Be that way!"
        }
        
        let letters = trimmed.filter { $0.isLetter }
        let isYelling = !letters.isEmpty && !letters.contains { $0.isLowercase }
        
        let isQuestion = trimmed.hasSuffix("?")
        
        if isYelling && isQuestion {
            return "Calm down, I know what I'm doing!"
        } else if isYelling {
            return "Whoa, chill out!"
        } else if isQuestion {
            return "Sure."
        } else {
            return "Whatever."
        }
    }
    
}

//MARK: DERS NOTLARI

// MARK: Completion Handler

/*

 En fazla kullanılan closure türüdür.
 HTTP isteği gibi uzun süren bir işlemi yaptığımız durumda kullanırız.
 İsteğin tamamlanmasından hemen sonra başka bir işlem yapmak isteyelim.
 Ancak, sürecin devam edip etmedigini birden çok kez kontrol etmek bizim için maliyetli olacaktir.
 Bu durumda completion handler isimizi çözer
 completion handler uzun islem tamamlanir tamamlanmaz geri çagrilan bir closure dir
 
 */

let handler: (Data?, URLResponse?, Error?) -> () = { data, response, error in
    
}

let url: String = "https://gelecegiyazanlar.turkcell.com.tr"

let myURL: URL = URL(string: url)!

let task = URLSession.shared.dataTask(with: myURL) { data, response, error in
    guard let data else {return}
    print(String(data: data, encoding: .utf8) as Any)
}

task.resume()

// MARK: non-escaping closure vs closure

/*

 - non-escaping: closure sadece kendi bloğunda çalışabilir. Blok dışında çalışmaz. Siz non-escaping ile belirttiğinizde derleyici kodun başka yerde çalışmayacağını bilir.
 
 - escaping: non-escaping tersidir. Başka yerde çağırmak istediğimiz zaman @escaping kullanırız.
 
 Swift siz non escaping yazmasanızda default olarak onu kullanır. Başka yerde çağırıp kullanılacağı durumda @escaping kullanılmalıdır.
 
 */

//MARK: IF LET KULLANIMI

var number: Int?
number = 5

//print(number)

if let number {
    print(number)
} else {
    print("Number is nil")
}

var city: String?
city = "Ankara"

print(city ?? "City is nil")
print(city!)
print(city as Any)

if let city {
    print(city)
} else {
    print("City is nil")
}

 
//MARK: STRUCT VS CLASS KARŞILAŞTIRMA
 
struct Member {
    let name: String?
    let email: String?
    let password: String?
}

let member: Member = Member(name: "Emre", email: "cilginemre@gmail.com", password: nil)

func getMember(member: Member) {
    
    if let name = member.name, let email = member.email, let password = member.password {
        print(name)
        print(email)
        print(password)
    } else {
        print("Member verisi alınamadı.")
    }
    
}

getMember(member: member) //"Member verisi alınamadı." yazar. if let arasındaki virgüller aslında and operatörü görevi görür.


func uyeGetir(member: Member) {
    
    guard let name = member.name, let email = member.email, let password = member.password else {
        print("Member verisi alınamadı.")
        return
    }
    
    print(name)
    print(email)
    print(password)
    
}

getMember(member: member)

//MARK: try - try? - try!

enum NameError: Error {
    case tooShort
    case tooLong
}

func nameValidation(name: String) throws -> String {
    
    if name.count < 2 {
        throw NameError.tooShort
    } else if name.count > 10 {
        throw NameError.tooLong
    } else {
        return name
    }
    
}

//try: Hata varsa yakalar. Do-try-catch ile kullanılır

do {
    try nameValidation(name: "Nuh")
} catch NameError.tooShort {
    print("Kullanıcı ismi çok kısa")
} catch NameError.tooLong {
    print("Kullanıcı ismi çok uzun")
}

//try?: Hata olabilir. Katı karşılamaz.

if let isim = try? nameValidation(name: "Melisa Melayim") {
    print("İsim geçerli: \(isim)")
} else {
    print("İsim geçersiz.")
}

//try!: Hatayı asla kabul etmez

let result = try! nameValidation(name: "Batuhan")

//Hesap Makinası Simülasyonu

var screen = "0.0"

enum CalculationError: Error {
    case nanZero // 0 bölü 0 hatası
    case infError // 0 a bölme hatası
    case baseCase // 0 bölünen olması durumu
}

@MainActor func divide(_ dividend: Double, _ divisor: Double) throws -> Double {
    
    guard dividend != 0 || divisor != 0 else {
        print("Nan hatası meydana geldi")
        screen = "NaN"
        throw CalculationError.nanZero
    }
    
    guard dividend != 0 else {
        print("Base Case")
        screen = "Base Case"
        throw CalculationError.baseCase
    }
    
    guard divisor != 0 else {
        print("Infinity hatası meydana geldi")
        screen = "Infinity"
        throw CalculationError.infError
    }
    
    
    return dividend / divisor
}

do {
    try divide(0, 0)
} catch CalculationError.baseCase {
    screen = "0"
} catch CalculationError.infError {
    screen = "Inf"
} catch CalculationError.nanZero {
    screen = "NaN"
}

//MARK: Extensions
// Int, Color, String, Struct gibi yapılara standartta tanımlı olmayan yeni bir özellik eklememize yarar.

var a = 2.0
var b = 685.0

var c = a / b //0.003

//0,1253 => 0,13
//0,1253 => 0,125

//Virgülden sonra 2 basamak için 100 (10^2) ile çarp. Sayıyı yuvarla, sayıyı 100 e böl

//Yukarıdaki c sayısını virgülden sonra 3 basamak yuvarlayınız.
var d = c * 1000
d = d.rounded()
d /= 1000

extension Double {
    func roundTo(_ decimalPlaces: Int) -> Double {
        let divisor = pow(10.0, Double(decimalPlaces))
        return (self * divisor).rounded() / divisor
    }
}

var e = c.roundTo(3)
print(e)

var x = 4
x = x * x

extension Int {
    var karesi: Int {
        return self * self
    }
    
    mutating func kareAlmak() {
        self = self * self
    }
    
}

7.karesi

var y = 7 // Sadece 7.kareAlmak() yapamazsın. Çünkü 7 = 7 * 7 gibi bir matematiksel ifade olamaz. Bu yüzden swift önce bir değişkene ata ardından kullan diyor.
y.kareAlmak()





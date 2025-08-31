import UIKit

//MARK: ÖDEV SORULARI VE CEVAPLARI

//MARK: SORU 1 (Project Euler - Largest Product in a Grid)

/*
 
 In the 20 x 20 grid below, four numbers along a diagonal line have been marked in red.
 
 08 02 22 97 38 15 00 40 00 75 04 05 07 78 52 12 50 77 91 08
 49 49 99 40 17 81 18 57 60 87 17 40 98 43 69 48 04 56 62 00
 81 49 31 73 55 79 14 29 93 71 40 67 53 88 30 03 49 13 36 65
 52 70 95 23 04 60 11 42 69 24 68 56 01 32 56 71 37 02 36 91
 22 31 16 71 51 67 63 89 41 92 36 54 22 40 40 28 66 33 13 80
 24 47 32 60 99 03 45 02 44 75 33 53 78 36 84 20 35 17 12 50
 32 98 81 28 64 23 67 10 26 38 40 67 59 54 70 66 18 38 64 70
 67 26 20 68 02 62 12 20 95 63 94 39 63 08 40 91 66 49 94 21
 24 55 58 05 66 73 99 26 97 17 78 78 96 83 14 88 34 89 63 72
 21 36 23 09 75 00 76 44 20 45 35 14 00 61 33 97 34 31 33 95
 78 17 53 28 22 75 31 67 15 94 03 80 04 62 16 14 09 53 56 92
 16 39 05 42 96 35 31 47 55 58 88 24 00 17 54 24 36 29 85 57
 86 56 00 48 35 71 89 07 05 44 44 37 44 60 21 58 51 54 17 58
 19 80 81 68 05 94 47 69 28 73 92 13 86 52 17 77 04 89 55 40
 04 52 08 83 97 35 99 16 07 97 57 32 16 26 26 79 33 27 98 66
 88 36 68 87 57 62 20 72 03 46 33 67 46 55 12 32 63 93 53 69
 04 42 16 73 38 25 39 11 24 94 72 18 08 46 29 32 40 62 76 36
 20 69 36 41 72 30 23 88 34 62 99 69 82 67 59 85 74 04 36 16
 20 73 35 29 78 31 90 01 74 31 49 71 48 86 81 16 23 57 05 54
 01 70 54 71 83 51 54 69 16 92 33 48 61 43 52 01 89 19 67 48
 
 The product of these numbers is 26 × 63 × 78 × 14 = 1788696.
 What is the greatest product of four adjacent numbers in the same direction (up, down, left, right, or diagonally) in the 20 × 20 grid?
 
 */

let gridText = """
08 02 22 97 38 15 00 40 00 75 04 05 07 78 52 12 50 77 91 08
49 49 99 40 17 81 18 57 60 87 17 40 98 43 69 48 04 56 62 00
81 49 31 73 55 79 14 29 93 71 40 67 53 88 30 03 49 13 36 65
52 70 95 23 04 60 11 42 69 24 68 56 01 32 56 71 37 02 36 91
22 31 16 71 51 67 63 89 41 92 36 54 22 40 40 28 66 33 13 80
24 47 32 60 99 03 45 02 44 75 33 53 78 36 84 20 35 17 12 50
32 98 81 28 64 23 67 10 26 38 40 67 59 54 70 66 18 38 64 70
67 26 20 68 02 62 12 20 95 63 94 39 63 08 40 91 66 49 94 21
24 55 58 05 66 73 99 26 97 17 78 78 96 83 14 88 34 89 63 72
21 36 23 09 75 00 76 44 20 45 35 14 00 61 33 97 34 31 33 95
78 17 53 28 22 75 31 67 15 94 03 80 04 62 16 14 09 53 56 92
16 39 05 42 96 35 31 47 55 58 88 24 00 17 54 24 36 29 85 57
86 56 00 48 35 71 89 07 05 44 44 37 44 60 21 58 51 54 17 58
19 80 81 68 05 94 47 69 28 73 92 13 86 52 17 77 04 89 55 40
04 52 08 83 97 35 99 16 07 97 57 32 16 26 26 79 33 27 98 66
88 36 68 87 57 62 20 72 03 46 33 67 46 55 12 32 63 93 53 69
04 42 16 73 38 25 39 11 24 94 72 18 08 46 29 32 40 62 76 36
20 69 36 41 72 30 23 88 34 62 99 69 82 67 59 85 74 04 36 16
20 73 35 29 78 31 90 01 74 31 49 71 48 86 81 16 23 57 05 54
01 70 54 71 83 51 54 69 16 92 33 48 61 43 52 01 89 19 67 48
"""

let grid: [[Int]] = gridText
    .split(separator: "\n")
    .map { line in
        line.split(separator: " ").compactMap { Int($0) }
    }

let rowCount = grid.count
let columnCount = grid.first?.count ?? 0
let windowLength = 4

struct Direction {
    let rowStep: Int
    let columnStep: Int
    let description: String
}

let directions: [Direction] = [
    Direction(rowStep: 0,  columnStep: 1,  description: "sağa (yatay)"),
    Direction(rowStep: 1,  columnStep: 0,  description: "aşağı (dikey)"),
    Direction(rowStep: 1,  columnStep: 1,  description: "sağ-aşağı diyagonal"),
    Direction(rowStep: -1, columnStep: 1,  description: "sağ-yukarı diyagonal")
]

var maximumProduct = 0
var bestNumbers: [Int] = []
var bestStartRow = 0
var bestStartColumn = 0
var bestDirectionDescription = ""

func product(of numbers: [Int]) -> Int {
    numbers.reduce(1, *)
}

for startRow in 0..<rowCount {
    for startColumn in 0..<columnCount {
        for direction in directions {
            var sequence: [Int] = []
            var currentRow = startRow
            var currentColumn = startColumn
            var isInside = true
            
            for _ in 0..<windowLength {
                guard currentRow >= 0, currentRow < rowCount,
                      currentColumn >= 0, currentColumn < columnCount else {
                    isInside = false
                    break
                }
                sequence.append(grid[currentRow][currentColumn])
                currentRow += direction.rowStep
                currentColumn += direction.columnStep
            }
            
            if isInside {
                let currentProduct = product(of: sequence)
                if currentProduct > maximumProduct {
                    maximumProduct = currentProduct
                    bestNumbers = sequence
                    bestStartRow = startRow
                    bestStartColumn = startColumn
                    bestDirectionDescription = direction.description
                }
            }
        }
    }
}

print("En büyük çarpım: \(maximumProduct)")
print("Kullanılan sayılar: \(bestNumbers)")
print("Başlangıç konumu (satır, sütun): (\(bestStartRow + 1), \(bestStartColumn + 1))")
print("Yön: \(bestDirectionDescription)")

//MARK: SORU 2 (Project Euler - Highly Divisible Triangular Number)

/*
 
 The sequence of triangle numbers is generated by adding the natural numbers. So the 7ih triangle number would be
 1 + 2 + 3 + 4 + 5 + 6 + 7 = 28. The first ten terms would be:
 
                                    1, 3, 6, 10, 15, 21, 28, 36, 45, 55, ...
 
 Let us list the factors of the first seven triangle numbers:
 
                                                1:1
                                                3: 1,3
                                                6:1, 2, 3, 6
                                                10: 1, 2, 5, 10
                                                15: 1, 3, 5, 15
                                                21: 1, 3, 7,21
                                                28: 1, 2, 4, 7, 14, 28
 
 We can see that 28 is the first triangle number to have over five divisors.
 What is the value of the first triangle number to have over five hundred divisors?
 
 */

typealias LargeInt = Int64

func divisorCount(of value: LargeInt) -> Int {
    if value == 1 { return 1 }
    var n = value
    var count = 1
    
    var exponent = 0
    while n % 2 == 0 {
        exponent += 1
        n /= 2
    }
    if exponent > 0 { count *= (exponent + 1) }
    
    var factor: LargeInt = 3
    let maxTrialLimit = Int64(Double(n).squareRoot()) + 1
    while factor <= maxTrialLimit && n > 1 {
        exponent = 0
        while n % factor == 0 {
            exponent += 1
            n /= factor
        }
        if exponent > 0 {
            count *= (exponent + 1)
        }
        factor += 2
    }
    
    if n > 1 {
        count *= 2
    }
    return count
}

let targetDivisorThreshold = 500
var index: LargeInt = 1
var foundTriangleNumber: LargeInt = 0
var foundIndex: LargeInt = 0

while true {
    let (partA, partB): (LargeInt, LargeInt)
    if index % 2 == 0 {
        partA = index / 2
        partB = index + 1
    } else {
        partA = index
        partB = (index + 1) / 2
    }
    
    let divisorsA = divisorCount(of: partA)
    let divisorsB = divisorCount(of: partB)
    let totalDivisors = divisorsA * divisorsB
    
    if totalDivisors > targetDivisorThreshold {
        foundIndex = index
        foundTriangleNumber = index * (index + 1) / 2
        print("Bulundu! n = \(foundIndex), üçgensel sayı T_n = \(foundTriangleNumber), bölen sayısı = \(totalDivisors)")
        break
    }
    
    index += 1
}

print("İlk üçgensel sayı (> \(targetDivisorThreshold) bölen): \(foundTriangleNumber)")

//MARK: SORU 3 (Project Euler - Large Sum)

/*
 
 Work out the first ten digits of the sum of the following one-hundred 50-digit numbers.
 
 37107287533902102798797998220837590246510135740250
 46376937677490009712648124896970078050417018260538
 74324986199524741059474233309513058123726617309629
 91942213363574161572522430563301811072406154908250
 23067588207539346171171980310421047513778063246676
 89261670696623633820136378418383684178734361726757
 28112879812849979408065481931592621691275889832738
 44274228917432520321923589422876796487670272189318
 47451445736001306439091167216856844588711603153276
 70386486105843025439939619828917593665686757934951
 62176457141856560629502157223196586755079324193331
 64906352462741904929101432445813822663347944758178
 92575867718337217661963751590579239728245598838407
 58203565325359399008402633568948830189458628227828
 80181199384826282014278194139940567587151170094390
 35398664372827112653829987240784473053190104293586
 86515506006295864861532075273371959191420517255829
 71693888707715466499115593487603532921714970056938
 54370070576826684624621495650076471787294438377604
 53282654108756828443191190634694037855217779295145
 36123272525000296071075082563815656710885258350721
 45876576172410976447339110607218265236877223636045
 17423706905851860660448207621209813287860733969412
 81142660418086830619328460811191061556940512689692
 51934325451728388641918047049293215058642563049483
 62467221648435076201727918039944693004732956340691
 15732444386908125794514089057706229429197107928209
 55037687525678773091862540744969844508330393682126
 18336384825330154686196124348767681297534375946515
 80386287592878490201521685554828717201219257766954
 78182833757993103614740356856449095527097864797581
 16726320100436897842553539920931837441497806860984
 48403098129077791799088218795327364475675590848030
 87086987551392711854517078544161852424320693150332
 59959406895756536782107074926966537676326235447210
 69793950679652694742597709739166693763042633987085
 41052684708299085211399427365734116182760315001271
 65378607361501080857009149939512557028198746004375
 35829035317434717326932123578154982629742552737307
 94953759765105305946966067683156574377167401875275
 88902802571733229619176668713819931811048770190271
 25267680276078003013678680992525463401061632866526
 36270218540497705585629946580636237993140746255962
 24074486908231174977792365466257246923322810917141
 91430288197103288597806669760892938638285025333403
 34413065578016127815921815005561868836468420090470
 23053081172816430487623791969842487255036638784583
 11487696932154902810424020138335124462181441773470
 63783299490636259666498587618221225225512486764533
 67720186971698544312419572409913959008952310058822
 95548255300263520781532296796249481641953868218774
 76085327132285723110424803456124867697064507995236
 37774242535411291684276865538926205024910326572967
 23701913275725675285653248258265463092207058596522
 29798860272258331913126375147341994889534765745501
 18495701454879288984856827726077713721403798879715
 38298203783031473527721580348144513491373226651381
 34829543829199918180278916522431027392251122869539
 40957953066405232632538044100059654939159879593635
 29746152185502371307642255121183693803580388584903
 41698116222072977186158236678424689157993532961922
 62467957194401269043877107275048102390895523597457
 23189706772547915061505504953922979530901129967519
 86188088225875314529584099251203829009407770775672
 11306739708304724483816533873502340845647058077308
 82959174767140363198008187129011875491310547126581
 97623331044818386269515456334926366572897563400500
 42846280183517070527831839425882145521227251250327
 55121603546981200581762165212827652751691296897789
 32238195734329339946437501907836945765883352399886
 75506164965184775180738168837861091527357929701337
 62177842752192623401942399639168044983993173312731
 32924185707147349566916674687634660915035914677504
 99518671430235219628894890102423325116913619626622
 73267460800591547471830798392868535206946944540724
 76841822524674417161514036427982273348055556214818
 97142617910342598647204516893989422179826088076852
 87783646182799346313767754307809363333018982642090
 10848802521674670883215120185883543223812876952786
 71329612474782464538636993009049310363619763878039
 62184073572399794223406235393808339651327408011116
 66627891981488087797941876876144230030984490851411
 60661826293682836764744779239180335110989069790714
 85786944089552990653640447425576083659976645795096
 66024396409905389607120198219976047599490197230297
 64913982680032973156037120041377903785566085089252
 16730939319872750275468906903707539413042652315011
 94809377245048795150954100921645863754710598436791
 78639167021187492431995700641917969777599028300699
 15368713711936614952811305876380278410754449733078
 40789923115535562561142322423255033685442488917353
 44889911501440648020369068063960672322193204149535
 41503128880339536053299340368006977710650566631954
 81234880673210146739058568557934581403627822703280
 82616570773948327592232845941706525094512325230608
 22918802058777319719839450180888072429661980811197
 77158542502016545090413245809786882778948721859617
 72107838435069186155435662884062257473692284509516
 20849603980134001723930671666823555245252804609722
 53503534226472524250874054075591789781264330331690
 
 */

func addDecimalStrings(_ left: String, _ right: String) -> String {
    let leftChars = Array(left.reversed())
    let rightChars = Array(right.reversed())
    let maxLength = max(leftChars.count, rightChars.count)
    
    var carry = 0
    var resultDigits: [Character] = []
    
    for i in 0..<maxLength {
        let leftDigit = i < leftChars.count ? Int(String(leftChars[i]))! : 0
        let rightDigit = i < rightChars.count ? Int(String(rightChars[i]))! : 0
        let sum = leftDigit + rightDigit + carry
        carry = sum / 10
        let digitChar = Character(String(sum % 10))
        resultDigits.append(digitChar)
    }
    
    if carry > 0 {
        let carryStr = String(carry)
        for ch in carryStr.reversed() {
            resultDigits.append(ch)
        }
    }
    
    var final = String(resultDigits.reversed())
    
    while final.count > 1 && final.first == "0" {
        final.removeFirst()
    }
    return final
}

let numbersBlock = """
37107287533902102798797998220837590246510135740250
46376937677490009712648124896970078050417018260538
74324986199524741059474233309513058123726617309629
91942213363574161572522430563301811072406154908250
23067588207539346171171980310421047513778063246676
89261670696623633820136378418383684178734361726757
28112879812849979408065481931592621691275889832738
44274228917432520321923589422876796487670272189318
47451445736001306439091167216856844588711603153276
70386486105843025439939619828917593665686757934951
62176457141856560629502157223196586755079324193331
64906352462741904929101432445813822663347944758178
92575867718337217661963751590579239728245598838407
58203565325359399008402633568948830189458628227828
80181199384826282014278194139940567587151170094390
35398664372827112653829987240784473053190104293586
86515506006295864861532075273371959191420517255829
71693888707715466499115593487603532921714970056938
54370070576826684624621495650076471787294438377604
53282654108756828443191190634694037855217779295145
36123272525000296071075082563815656710885258350721
45876576172410976447339110607218265236877223636045
17423706905851860660448207621209813287860733969412
81142660418086830619328460811191061556940512689692
51934325451728388641918047049293215058642563049483
62467221648435076201727918039944693004732956340691
15732444386908125794514089057706229429197107928209
55037687525678773091862540744969844508330393682126
18336384825330154686196124348767681297534375946515
80386287592878490201521685554828717201219257766954
78182833757993103614740356856449095527097864797581
16726320100436897842553539920931837441497806860984
48403098129077791799088218795327364475675590848030
87086987551392711854517078544161852424320693150332
59959406895756536782107074926966537676326235447210
69793950679652694742597709739166693763042633987085
41052684708299085211399427365734116182760315001271
65378607361501080857009149939512557028198746004375
35829035317434717326932123578154982629742552737307
94953759765105305946966067683156574377167401875275
88902802571733229619176668713819931811048770190271
25267680276078003013678680992525463401061632866526
36270218540497705585629946580636237993140746255962
24074486908231174977792365466257246923322810917141
91430288197103288597806669760892938638285025333403
34413065578016127815921815005561868836468420090470
23053081172816430487623791969842487255036638784583
11487696932154902810424020138335124462181441773470
63783299490636259666498587618221225225512486764533
67720186971698544312419572409913959008952310058822
95548255300263520781532296796249481641953868218774
76085327132285723110424803456124867697064507995236
37774242535411291684276865538926205024910326572967
23701913275725675285653248258265463092207058596522
29798860272258331913126375147341994889534765745501
18495701454879288984856827726077713721403798879715
38298203783031473527721580348144513491373226651381
34829543829199918180278916522431027392251122869539
40957953066405232632538044100059654939159879593635
29746152185502371307642255121183693803580388584903
41698116222072977186158236678424689157993532961922
62467957194401269043877107275048102390895523597457
23189706772547915061505504953922979530901129967519
86188088225875314529584099251203829009407770775672
11306739708304724483816533873502340845647058077308
82959174767140363198008187129011875491310547126581
97623331044818386269515456334926366572897563400500
42846280183517070527831839425882145521227251250327
55121603546981200581762165212827652751691296897789
32238195734329339946437501907836945765883352399886
75506164965184775180738168837861091527357929701337
62177842752192623401942399639168044983993173312731
32924185707147349566916674687634660915035914677504
99518671430235219628894890102423325116913619626622
73267460800591547471830798392868535206946944540724
76841822524674417161514036427982273348055556214818
97142617910342598647204516893989422179826088076852
87783646182799346313767754307809363333018982642090
10848802521674670883215120185883543223812876952786
71329612474782464538636993009049310363619763878039
62184073572399794223406235393808339651327408011116
66627891981488087797941876876144230030984490851411
60661826293682836764744779239180335110989069790714
85786944089552990653640447425576083659976645795096
66024396409905389607120198219976047599490197230297
64913982680032973156037120041377903785566085089252
16730939319872750275468906903707539413042652315011
94809377245048795150954100921645863754710598436791
78639167021187492431995700641917969777599028300699
15368713711936614952811305876380278410754449733078
40789923115535562561142322423255033685442488917353
44889911501440648020369068063960672322193204149535
41503128880339536053299340368006977710650566631954
81234880673210146739058568557934581403627822703280
82616570773948327592232845941706525094512325230608
22918802058777319719839450180888072429661980811197
77158542502016545090413245809786882778948721859617
72107838435069186155435662884062257473692284509516
20849603980134001723930671666823555245252804609722
53503534226472524250874054075591789781264330331690
"""

let numberLines = numbersBlock
    .split(separator: "\n")
    .map { String($0).trimmingCharacters(in: .whitespacesAndNewlines) }
    .filter { !$0.isEmpty }

var runningSum = "0"
for numberLine in numberLines {
    runningSum = addDecimalStrings(runningSum, numberLine)
}

let firstTenDigits = String(runningSum.prefix(10))

print("Toplamın tamamı (başlangıç kısmı): \(runningSum.prefix(20))...")
print("Toplamın ilk 10 rakamı: \(firstTenDigits)")

//MARK: SORU 4 (Exercism - High Scores)

/*
 
 Manage a game player's High Score list.

 Your task is to build a high-score component of the classic Frogger game, one of the highest selling and most addictive games of all time, and a classic of the arcade era. Your task is to write methods that return the highest score from the list, the last added score and the three highest scores.

 The tests for this exercise expect you to implement a couple of properties that return either a value of type Int or an array of type [Int]. Feel free to skim through the Array class documentation for useful methods that may help in your solution.

 The final tests check for immutability. None of the properties you are tasked with writing should modify the scores of the game.

 If you want some extra practice, you can implement a function that adds new scores to the game or handle empty array
 
*/


struct HighScores {
    
    let scores: [Int]
    
    var latest: Int {
        return scores.last ?? 0
    }
    
    var personalBest: Int {
        return scores.max() ?? 0
    }
    
    var topThree: [Int] {
        return Array(scores.sorted(by: >).prefix(3))
    }
    
}

//MARK: SORU 5 (Exercism - Binary Search)

/*
 
 You have stumbled upon a group of mathematicians who are also singer-songwriters. They have written a song for each of their favorite numbers, and, as you can imagine, they have a lot of favorite numbers (like 0 or 73 or 6174).

 You are curious to hear the song for your favorite number, but with so many songs to wade through, finding the right song could take a while. Fortunately, they have organized their songs in a playlist sorted by the title — which is simply the number that the song is about.

 You realize that you can use a binary search algorithm to quickly find a song given the title.

 Your task is to implement a binary search algorithm.

 A binary search algorithm finds an item in a list by repeatedly splitting it in half, only keeping the half which contains the item we're looking for. It allows us to quickly narrow down the possible locations of our item until we find it, or until we've eliminated all possible locations.

 Caution
 Binary search only works when a list has been sorted.

 The algorithm looks like this:

 Find the middle element of a sorted list and compare it with the item we're looking for.
 If the middle element is our item, then we're done!
 If the middle element is greater than our item, we can eliminate that element and all the elements after it.
 If the middle element is less than our item, we can eliminate that element and all the elements before it.
 If every element of the list has been eliminated then the item is not in the list.
 Otherwise, repeat the process on the part of the list that has not been eliminated.
 Here's an example:

 Let's say we're looking for the number 23 in the following sorted list: [4, 8, 12, 16, 23, 28, 32].

 We start by comparing 23 with the middle element, 16.
 Since 23 is greater than 16, we can eliminate the left half of the list, leaving us with [23, 28, 32].
 We then compare 23 with the new middle element, 28.
 Since 23 is less than 28, we can eliminate the right half of the list: [23].
 We've found our item.
 
*/

enum BinarySearchError: Error {
    case valueNotFound
}
class BinarySearch {
    private let list: [Int]
    
    init(_ list: [Int]) {
        self.list = list
    }
    
    func searchFor(_ target: Int) throws -> Int {
        var left = 0
        var right = list.count - 1
        
        while left <= right {
            let mid = (left + right) / 2
            let midValue = list[mid]
            
            if midValue == target {
                return mid
            } else if midValue < target {
                left = mid + 1
            } else {
                right = mid - 1
            }
        }
        
        throw BinarySearchError.valueNotFound
    }
}

//MARK: SORU 6 (Exercism - Circular Buffer)

/*
 
 A circular buffer, cyclic buffer or ring buffer is a data structure that uses a single, fixed-size buffer as if it were connected end-to-end.

 A circular buffer first starts empty and of some predefined length. For example, this is a 7-element buffer:

 [ ][ ][ ][ ][ ][ ][ ]
 Assume that a 1 is written into the middle of the buffer (exact starting location does not matter in a circular buffer):

 [ ][ ][ ][1][ ][ ][ ]
 Then assume that two more elements are added — 2 & 3 — which get appended after the 1:

 [ ][ ][ ][1][2][3][ ]
 If two elements are then removed from the buffer, the oldest values inside the buffer are removed. The two elements removed, in this case, are 1 & 2, leaving the buffer with just a 3:

 [ ][ ][ ][ ][ ][3][ ]
 If the buffer has 7 elements then it is completely full:

 [5][6][7][8][9][3][4]
 When the buffer is full an error will be raised, alerting the client that further writes are blocked until a slot becomes free.

 When the buffer is full, the client can opt to overwrite the oldest data with a forced write. In this case, two more elements — A & B — are added and they overwrite the 3 & 4:

 [5][6][7][8][9][A][B]
 3 & 4 have been replaced by A & B making 5 now the oldest data in the buffer. Finally, if two elements are removed then what would be returned is 5 & 6 yielding the buffer:

 [ ][ ][7][8][9][A][B]
 Because there is space available, if the client again uses overwrite to store C & D then the space where 5 & 6 were stored previously will be used not the location of 7 & 8. 7 is still the oldest element and the buffer is once again full.

 [C][D][7][8][9][A][B]
 
*/

enum CircularBufferError: Error {
    case bufferEmpty
    case bufferFull
}
struct CircularBuffer {
    
    let capacity: Int
    var buffer: [Int?]
    var readIndex = 0
    var writeIndex = 0
    var count = 0
    
    init(capacity: Int) {
        self.capacity = capacity
        self.buffer = Array(repeating: nil, count: capacity)
    }
    
    mutating func write(_ element: Int) throws {
        
        guard count < capacity else {
            throw CircularBufferError.bufferFull
        }
        buffer[writeIndex] = element
        writeIndex = (writeIndex + 1) % capacity
        count += 1
        
    }
    
    mutating func overwrite(_ element: Int) {
        
        if count == capacity {
            buffer[writeIndex] = element
            writeIndex = (writeIndex + 1) % capacity
            readIndex = (readIndex + 1) % capacity
        } else {
            buffer[writeIndex] = element
            writeIndex = (writeIndex + 1) % capacity
            count += 1
        }
        
    }
    
    mutating func read() throws -> Int {
        
        guard count > 0, let value = buffer[readIndex] else {
            throw CircularBufferError.bufferEmpty
        }
        
        buffer[readIndex] = nil
        readIndex = (readIndex + 1) % capacity
        count -= 1
        return value
        
    }
    
    mutating func clear() {
        
        buffer = Array(repeating: nil, count: capacity)
        readIndex = 0
        writeIndex = 0
        count = 0
        
    }
}

//MARK: SORU 7 (Exercism - Clock)

/*
 
 Implement a clock that handles times without dates.

 You should be able to add and subtract minutes to it.

 Two clocks that represent the same time should be equal to each other.
 
*/

struct Clock: Equatable {
    
    private let total: Int
    
    init(hours: Int = 0, minutes: Int = 0) {
        let time = (hours * 60 + minutes) % 1440
        total = time + (time < 0 ? 1440 : 0)
    }
    
    func add(minutes: Int) -> Clock {
        Clock(minutes: total + minutes)
    }
    
    func subtract(minutes: Int) -> Clock {
        Clock(minutes: total - minutes)
    }
    
    var description: String {
        String(format: "%02d:%02d", total / 60, total % 60)
    }
    
}

//MARK: SORU 8 (Exercism - Collatz Conjecture)

/*
 
 One evening, you stumbled upon an old notebook filled with cryptic scribbles, as though someone had been obsessively chasing an idea. On one page, a single question stood out: Can every number find its way to 1? It was tied to something called the Collatz Conjecture, a puzzle that has baffled thinkers for decades.

 The rules were deceptively simple. Pick any positive integer.

 If it's even, divide it by 2.
 If it's odd, multiply it by 3 and add 1.
 Then, repeat these steps with the result, continuing indefinitely.

 Curious, you picked number 12 to test and began the journey:

 12 ➜ 6 ➜ 3 ➜ 10 ➜ 5 ➜ 16 ➜ 8 ➜ 4 ➜ 2 ➜ 1

 Counting from the second number (6), it took 9 steps to reach 1, and each time the rules repeated, the number kept changing. At first, the sequence seemed unpredictable — jumping up, down, and all over. Yet, the conjecture claims that no matter the starting number, we'll always end at 1.

 It was fascinating, but also puzzling. Why does this always seem to work? Could there be a number where the process breaks down, looping forever or escaping into infinity? The notebook suggested solving this could reveal something profound — and with it, fame, fortune, and a place in history awaits whoever could unlock its secrets.

 Given a positive integer, return the number of steps it takes to reach 1 according to the rules of the Collatz Conjecture.
 
*/

enum CollatzConjectureError: Error {
    case isNegative
}

class CollatzConjecture {
    
    static func steps(_ number: Int) throws -> Int {
        guard number > 0 else { throw CollatzConjectureError.isNegative }
        return number == 1
        ? 0
        : try steps(number % 2 == 0 ? number / 2 : number * 3 + 1) + 1
    }
    
}

//MARK: SORU 9 (Exercism - Diamond)

/*
 
 The diamond kata takes as its input a letter, and outputs it in a diamond shape. Given a letter, it prints a diamond starting with 'A', with the supplied letter at the widest point.

 Requirements
 The first row contains one 'A'.
 The last row contains one 'A'.
 All rows, except the first and last, have exactly two identical letters.
 All rows have as many trailing spaces as leading spaces. (This might be 0).
 The diamond is horizontally symmetric.
 The diamond is vertically symmetric.
 The diamond has a square shape (width equals height).
 The letters form a diamond shape.
 The top half has the letters in ascending order.
 The bottom half has the letters in descending order.
 The four corners (containing the spaces) are triangles.
 Examples
 In the following examples, spaces are indicated by · characters.

 Diamond for letter 'A':

 A
 
 Diamond for letter 'C':

 ··A··
 ·B·B·
 C···C
 ·B·B·
 ··A··
 
 Diamond for letter 'E':

 ····A····
 ···B·B···
 ··C···C··
 ·D·····D·
 E·······E
 ·D·····D·
 ··C···C··
 ···B·B···
 ····A····
 
*/

class Diamond {
    
    static func makeDiamond(letter: Character) -> [String] {
        
        var lines: [String] = []
        let index = Int(letter.asciiValue! - Character("A").asciiValue!)
        
        for i in 0...index {
            
            let outer = index - i
            let inner = i == 0 ? 0 : i * 2 - 1
            let currentLetter = Character(
                UnicodeScalar(Int(Character("A").asciiValue!) + i)!
            )
            let line: String
            
            if i == 0 {
                line =
                    String(repeating: " ", count: outer) + "\(currentLetter)"
                    + String(repeating: " ", count: outer)
            } else {
                line =
                    String(repeating: " ", count: outer) + "\(currentLetter)"
                    + String(repeating: " ", count: inner) + "\(currentLetter)"
                    + String(repeating: " ", count: outer)
            }
            
            lines.append(line)
            
        }
        lines += lines.dropLast().reversed()
        
        return lines
    }
}

//MARK: SORU 10 (Exercism - Flatten Array)

/*
 
 A shipment of emergency supplies has arrived, but there's a problem. To protect from damage, the items — flashlights, first-aid kits, blankets — are packed inside boxes, and some of those boxes are nested several layers deep inside other boxes!

 To be prepared for an emergency, everything must be easily accessible in one box. Can you unpack all the supplies and place them into a single box, so they're ready when needed most?

 Instructions
 Take a nested array of any depth and return a fully flattened array.

 Note that some language tracks may include null-like values in the input array, and the way these values are represented varies by track. Such values should be excluded from the flattened array.

 Additionally, the input may be of a different data type and contain different types, depending on the track.

 Check the test suite for details.

 Example
 input: [1, [2, 6, null], [[null, [4]], 5]]

 output: [1, 2, 6, 4, 5]
 
*/

func flattenArray(_ array:[Any?]) -> [Int] {
    
    var lastResult : [Int] = []
    
    func flatten(_ array:[Any?]) {
        for item in array {
            
            if let array = item as? [Any] {
                flatten(array)
            } else if let i = item as? Int {
                lastResult.append(i)
            }
            
        }
    }
    
    flatten(array)
    
    return lastResult
    
}

//MARK: SORU 11 (Exercism - ISBN Verifier)

/*
 
 The ISBN-10 verification process is used to validate book identification numbers. These normally contain dashes and look like: 3-598-21508-8

 ISBN
 The ISBN-10 format is 9 digits (0 to 9) plus one check character (either a digit or an X only). In the case the check character is an X, this represents the value '10'. These may be communicated with or without hyphens, and can be checked for their validity by the following formula:

 (d₁ * 10 + d₂ * 9 + d₃ * 8 + d₄ * 7 + d₅ * 6 + d₆ * 5 + d₇ * 4 + d₈ * 3 + d₉ * 2 + d₁₀ * 1) mod 11 == 0
 If the result is 0, then it is a valid ISBN-10, otherwise it is invalid.

 Example
 Let's take the ISBN-10 3-598-21508-8. We plug it in to the formula, and get:

 (3 * 10 + 5 * 9 + 9 * 8 + 8 * 7 + 2 * 6 + 1 * 5 + 5 * 4 + 0 * 3 + 8 * 2 + 8 * 1) mod 11 == 0
 Since the result is 0, this proves that our ISBN is valid.

 Task
 Given a string the program should check if the provided string is a valid ISBN-10. Putting this into place requires some thinking about preprocessing/parsing of the string prior to calculating the check digit for the ISBN.

 The program should be able to verify ISBN-10 both with and without separating dashes.

 Caveats
 Converting from strings to numbers can be tricky in certain languages. Now, it's even trickier since the check digit of an ISBN-10 may be 'X' (representing '10'). For instance 3-598-21507-X is a valid ISBN-10.
 
*/

class IsbnVerifier {
    
    static func isValid(_ string: String) -> Bool {
        
        let isbn = string.filter { $0 != "-" }
        
        guard isbn.count == 10 else {
            return false
        }
        
        var sum = 0
        var multiplier = 10
        
        for (index, char) in isbn.enumerated() {
            if index == 9 && char == "X" {
                sum += 10 * multiplier
            } else if let digit = Int(String(char)) {
                sum += digit * multiplier
            } else {
                return false
            }
            
            multiplier -= 1
        }
        
        return sum % 11 == 0
        
    }
    
}

//MARK: SORU 12 (Exercism - ISBN Verifier)

/*
 
 The kindergarten class is learning about growing plants. The teacher thought it would be a good idea to give the class seeds to plant and grow in the dirt. To this end, the children have put little cups along the window sills and planted one type of plant in each cup. The children got to pick their favorites from four available types of seeds: grass, clover, radishes, and violets.

 Your task is to, given a diagram, determine which plants each child in the kindergarten class is responsible for.

 There are 12 children in the class:

 Alice, Bob, Charlie, David, Eve, Fred, Ginny, Harriet, Ileana, Joseph, Kincaid, and Larry.
 Four different types of seeds are planted:

 Plant    Diagram encoding
 Grass    G
 Clover    C
 Radish    R
 Violet    V
 Each child gets four cups, two on each row:

 [window][window][window]
 ........................ # each dot represents a cup
 ........................
 Their teacher assigns cups to the children alphabetically by their names, which means that Alice comes first and Larry comes last.

 Here is an example diagram representing Alice's plants:

 [window][window][window]
 VR......................
 RG......................
 In the first row, nearest the windows, she has a violet and a radish. In the second row she has a radish and some grass.

 Your program will be given the plants from left-to-right starting with the row nearest the windows. From this, it should be able to determine which plants belong to each student.

 For example, if it's told that the garden looks like so:

 [window][window][window]
 VRCGVVRVCGGCCGVRGCVCGCGV
 VRCCCGCRRGVCGCRVVCVGCGCV
 Then if asked for Alice's plants, it should provide:

 Violets, radishes, violets, radishes
 While asking for Bob's plants would yield:

 Clover, grass, clover, clover
 
*/

enum Plant: Equatable {
    case grass
    case clover
    case radishes
    case violets
}

class Garden {
    
    let input: String
    let names: [String] = ["Alice"]
    
    init(_ input: String) {
        self.input = input
    }
    
    func plantsForChild(_ name: String) -> [Plant] {
        let plantMap: [Character: Plant] = [
            "G": .grass,
            "C": .clover,
            "R": .radishes,
            "V": .violets
        ]
        let childNames = ["Alice", "Bob", "Charlie", "David", "Eve", "Fred",
                        "Ginny", "Harriet", "Ileana", "Joseph", "Kincaid", "Larry"]
        
        guard let studentIndex = childNames.firstIndex(of: name) else {
            return []
        }
        
        let rows = input.components(separatedBy: "\n")
        
        guard rows.count == 2 else { return [] }
        
        let positions = [studentIndex * 2, studentIndex * 2 + 1]
        var result: [Plant] = []
        
        for row in rows {
            for pos in positions {
                let char = row[row.index(row.startIndex, offsetBy: pos)]
                if let plant = plantMap[char] {
                    result.append(plant)
                }
            }
        }
        
        return result
    }
    
}

//MARK: SORU 13 (Exercism - Perfect Numbers)

/*
 
 Determine if a number is perfect, abundant, or deficient based on Nicomachus' (60 - 120 CE) classification scheme for positive integers.

 The Greek mathematician Nicomachus devised a classification scheme for positive integers, identifying each as belonging uniquely to the categories of perfect, abundant, or deficient based on their aliquot sum. The aliquot sum is defined as the sum of the factors of a number not including the number itself. For example, the aliquot sum of 15 is 1 + 3 + 5 = 9.

 Perfect
 A number is perfect when it equals its aliquot sum. For example:

 6 is a perfect number because 1 + 2 + 3 = 6
 28 is a perfect number because 1 + 2 + 4 + 7 + 14 = 28
 Abundant
 A number is abundant when it is less than its aliquot sum. For example:

 12 is an abundant number because 1 + 2 + 3 + 4 + 6 = 16
 24 is an abundant number because 1 + 2 + 3 + 4 + 6 + 8 + 12 = 36
 Deficient
 A number is deficient when it is greater than its aliquot sum. For example:

 8 is a deficient number because 1 + 2 + 4 = 7
 Prime numbers are deficient
 
 Implement a way to determine whether a given number is perfect. Depending on your language track, you may also need to implement a way to determine whether a given number is abundant or deficient.
 
*/

enum Classification: Error {
  case perfect
  case abundant
  case deficient
}

enum ClassificationError: Error {
    case invalidInput
}

func classify(number: Int) throws -> Classification {
    
    var sum = 0
    
    guard number > 0 else {
        throw ClassificationError.invalidInput
    }
    
    if number == 1 {
        return .deficient
    }
    
    for num in 1..<number {
        if number % num == 0 {
            sum += num
        }
    }
    
    if sum == number {
        return .perfect
    } else if number < sum {
        return .abundant
    } else {
        return .deficient
    }
    
}

//MARK: SORU 14 (Exercism - Phone Number)

/*
 
 You've joined LinkLine, a leading communications company working to ensure reliable connections for everyone. The team faces a big challenge: users submit phone numbers in all sorts of formats — dashes, spaces, dots, parentheses, and even prefixes. Some numbers are valid, while others are impossible to use.

 Your mission is to turn this chaos into order. You'll clean up valid numbers, formatting them appropriately for use in the system. At the same time, you'll identify and filter out any invalid entries.

 The success of LinkLine's operations depends on your ability to separate the useful from the unusable. Are you ready to take on the challenge and keep the connections running smoothly?

 Clean up phone numbers so that they can be sent SMS messages.

 The North American Numbering Plan (NANP) is a telephone numbering system used by many countries in North America like the United States, Canada or Bermuda. All NANP-countries share the same international country code: 1.

 NANP numbers are ten-digit numbers consisting of a three-digit Numbering Plan Area code, commonly known as area code, followed by a seven-digit local number. The first three digits of the local number represent the exchange code, followed by the unique four-digit number which is the subscriber number.

 The format is usually represented as

 NXX NXX-XXXX
 where N is any digit from 2 through 9 and X is any digit from 0 through 9.

 Sometimes they also have the country code (represented as 1 or +1) prefixed.

 Your task is to clean up differently formatted telephone numbers by removing punctuation and the country code if present.

 For example, the inputs

 +1 (613)-995-0253
 613-995-0253
 1 613 995 0253
 613.995.0253
 should all produce the output

 6139950253

 Note: As this exercise only deals with telephone numbers used in NANP-countries, only 1 is considered a valid country code.
 
*/

enum PhoneNumberError: Error {
    case invalidPhoneNumber
}

class PhoneNumber {
    
    var number: String
    
    init(_ number: String) {
        self.number = number
    }
    
    func clean() throws -> String {
        
        number = number.filter { $0.isNumber }
        
        if number.first == "1" {
            if number.count != 11 {
                throw PhoneNumberError.invalidPhoneNumber
            } else {
                number.remove(at: number.startIndex)
            }
        }
        
        guard number.count == 10 else {
            throw PhoneNumberError.invalidPhoneNumber
        }
        
        let localCode = number.prefix(1)
        
        let exchangecode = number[
            number.index(number.startIndex, offsetBy: 3)
        ]
        
        if localCode == "0" || localCode == "1" || exchangecode == "0"
            || exchangecode == "1" {
            throw PhoneNumberError.invalidPhoneNumber
        }
        
        return number
    }
    
}

//MARK: SORU 15 (Exercism - Protein Translation)

/*
 
 Your job is to translate RNA sequences into proteins.

 RNA strands are made up of three-nucleotide sequences called codons. Each codon translates to an amino acid. When joined together, those amino acids make a protein.

 In the real world, there are 64 codons, which in turn correspond to 20 amino acids. However, for this exercise, you’ll only use a few of the possible 64. They are listed below:

 Codon    Amino Acid
 AUG    Methionine
 UUU, UUC    Phenylalanine
 UUA, UUG    Leucine
 UCU, UCC, UCA, UCG    Serine
 UAU, UAC    Tyrosine
 UGU, UGC    Cysteine
 UGG    Tryptophan
 UAA, UAG, UGA    STOP
 For example, the RNA string “AUGUUUUCU” has three codons: “AUG”, “UUU” and “UCU”. These map to Methionine, Phenylalanine, and Serine.

 “STOP” Codons
 You’ll note from the table above that there are three “STOP” codons. If you encounter any of these codons, ignore the rest of the sequence — the protein is complete.

 For example, “AUGUUUUCUUAAAUG” contains a STOP codon (“UAA”). Once we reach that point, we stop processing. We therefore only consider the part before it (i.e. “AUGUUUUCU”), not any further codons after it (i.e. “AUG”).
 
*/

enum TranslationError: Error {
    case invalidCodon
}

func translationOfRNA(rna strand: String) throws -> [String] {
    
    var proteins = [String]()
    
    loop: for n in stride(from: 0, to: strand.count, by: 3) {
        switch strand.dropFirst(n).prefix(3) {
        case "AUG": proteins.append("Methionine")
        case "UUU", "UUC": proteins.append("Phenylalanine")
        case "UUA", "UUG": proteins.append("Leucine")
        case "UCU", "UCC", "UCA", "UCG": proteins.append("Serine")
        case "UAU", "UAC": proteins.append("Tyrosine")
        case "UGU", "UGC": proteins.append("Cysteine")
        case "UGG": proteins.append("Tryptophan")
        case "UAA", "UAG", "UGA": break loop
        default: throw TranslationError.invalidCodon
        }
    }
    
    return proteins
}

//MARK: SORU 16 (Exercism - Proverb)

/*
 
 For want of a horseshoe nail, a kingdom was lost, or so the saying goes.

 Given a list of inputs, generate the relevant proverb. For example, given the list ["nail", "shoe", "horse", "rider", "message", "battle", "kingdom"], you will output the full text of this proverbial rhyme:

 For want of a nail the shoe was lost.
 For want of a shoe the horse was lost.
 For want of a horse the rider was lost.
 For want of a rider the message was lost.
 For want of a message the battle was lost.
 For want of a battle the kingdom was lost.
 And all for the want of a nail.
 
 Note that the list of inputs may vary; your solution should be able to handle lists of arbitrary length and content. No line of the output text should be a static, unchanging string; all should vary according to the input given.
 
*/

class Proverb {
    
    let words: [String]
    
    init(_ words: [String]) {
        self.words = words
    }
    
    func recite() -> String {
      
        guard !words.isEmpty else { return "" }
      
        var lines: [String] = []
        
        for index in 0..<(words.count - 1) {
            lines.append("For want of a \(words[index]) the \(words[index + 1]) was lost.")
        }
        
        if let first = words.first {
            lines.append("And all for the want of a \(first).")
        }
        
        return lines.joined(separator: "\n")
    }
}

//MARK: SORU 17 (Exercism - Queen Attack)

/*
 
 Given the position of two queens on a chess board, indicate whether or not they are positioned so that they can attack each other.

 In the game of chess, a queen can attack pieces which are on the same row, column, or diagonal.

 A chessboard can be represented by an 8 by 8 array.

 So if you are told the white queen is at c5 (zero-indexed at column 2, row 3) and the black queen at f2 (zero-indexed at column 5, row 6), then you know that the set-up is like so:

 A chess board with two queens. Arrows emanating from the queen at c5 indicate possible directions of capture along file, rank and diagonal.

 You are also able to answer whether the queens can attack each other. In this case, that answer would be yes, they can, because both pieces share a diagonal.
 
*/

enum QueenError : Error {
    case inValidRow
    case inValidColumn
}

class Queen {
    
    var row:Int
    var column:Int
    
    init (row: Int, column: Int) throws {
        guard row >= 0 && row < 8 else {
            throw QueenError.inValidRow
        }
        guard column >= 0 && column < 8 else {
            throw QueenError.inValidColumn
        }
        self.row = row
        self.column = column
    }
    
    func canAttack(other: Queen) -> Bool {
        if self.row == other.row || self.column == other.column {
            return true
        } else if abs(self.row - other.row) == abs(self.column - other.column) {
            return true
        }
        return false
    }
    
}

//MARK: SORU 18 (Exercism - Robot Name)

/*
 
 Manage robot factory settings.

 When a robot comes off the factory floor, it has no name.

 The first time you turn on a robot, a random name is generated in the format of two uppercase letters followed by three digits, such as RX837 or BC811.

 Every once in a while we need to reset a robot to its factory settings, which means that its name gets wiped. The next time you ask, that robot will respond with a new random name.

 The names must be random: they should not follow a predictable sequence. Using random names means a risk of collisions. Your solution must ensure that every existing robot has a unique name.
 
*/

class Robot {
    
    var name: String = ""
    
    init() {
        self.name = generateName()
    }

    func resetName() {
        self.name = generateName()
    }
    
    private func generateName() -> String {
        let letters = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
        let numbers = "0123456789"
        return String((0...1).map{ _ in letters.randomElement()! }) +
        String((0...2).map{_ in numbers.randomElement()! })
    }
    
}

//MARK: SORU 19 (Exercism - Robot Simulator)

/*
 
 Write a robot simulator.

 A robot factory's test facility needs a program to verify robot movements.

 The robots have three possible movements:

 turn right
 turn left
 advance
 Robots are placed on a hypothetical infinite grid, facing a particular direction (north, east, south, or west) at a set of {x,y} coordinates, e.g., {3,8}, with coordinates increasing to the north and east.

 The robot then receives a number of instructions, at which point the testing facility verifies the robot's new position, and in which direction it is pointing.

 The letter-string "RAALAL" means:
 Turn right
 Advance twice
 Turn left
 Advance once
 Turn left yet again
 Say a robot starts at {7, 3} facing north. Then running this stream of instructions should leave it at {9, 4} facing west.
 
*/

enum Bearing {
    case north
    case east
    case south
    case west
}

struct State {
    let x: Int
    let y: Int
    let bearing: Bearing
}

class SimulatedRobot {
    
    private var x: Int
    private var y: Int
    private var bearing: Bearing
    
    init(x: Int, y: Int, bearing: Bearing) {
        self.x = x
        self.y = y
        self.bearing = bearing
    }
    
    var state: State {
        return State(x: x, y: y, bearing: bearing)
    }
    
    func move(commands: String) {
        
        for command in commands {
            switch command {
            case "R":
                turnRight()
            case "L":
                turnLeft()
            case "A":
                advance()
            default:
                break
            }
        }
    }
    
    private func turnRight() {
        switch bearing {
        case .north:
            bearing = .east
        case .east:
            bearing = .south
        case .south:
            bearing = .west
        case .west:
            bearing = .north
        }
    }
    
    private func turnLeft() {
        switch bearing {
        case .north:
            bearing = .west
        case .west:
            bearing = .south
        case .south:
            bearing = .east
        case .east:
            bearing = .north
        }
    }
    
    private func advance() {
        switch bearing {
        case .north:
            y += 1
        case .east:
            x += 1
        case .south:
            y -= 1
        case .west:
            x -= 1
        }
    }
}

//MARK: SORU 20 (Exercism - Scrabble Score)

/*
 
 Scrabble is a word game where players place letter tiles on a board to form words. Each letter has a value. A word's score is the sum of its letters' values.

 Your task is to compute a word's Scrabble score by summing the values of its letters.

 The letters are valued as follows:

 Letter    Value
 A, E, I, O, U, L, N, R, S, T    1
 D, G    2
 B, C, M, P    3
 F, H, V, W, Y    4
 K    5
 J, X    8
 Q, Z    10
 For example, the word "cabbage" is worth 14 points:

 3 points for C
 1 point for A
 3 points for B
 3 points for B
 1 point for A
 2 points for G
 1 point for E
 
*/

func score(_ phrase: String) -> Int {
    
    var score: Int = 0
    
    for character in phrase{
        
        let char = character.lowercased()
        
        if char.isEmpty {
            continue
        }
        
        switch char {
        case "a", "e", "i", "o", "u", "l", "n", "r", "s", "t":
            score += 1
        case "d", "g":
            score += 2
        case "b", "c", "m", "p":
            score += 3
        case "f", "h", "v", "w", "y":
            score += 4
        case "k":
            score += 5
        case "j", "x":
            score += 8
        default:
            score += 10
        }
    }
    return score
}

//MARK: SORU 21 (Exercism - Secret Handshake)

/*
 
 You are starting a secret coding club with some friends and friends-of-friends. Not everyone knows each other, so you and your friends have decided to create a secret handshake that you can use to recognize that someone is a member. You don't want anyone who isn't in the know to be able to crack the code.

 You've designed the code so that one person says a number between 1 and 31, and the other person turns it into a series of actions.

 Your task is to convert a number between 1 and 31 to a sequence of actions in the secret handshake.

 The sequence of actions is chosen by looking at the rightmost five digits of the number once it's been converted to binary. Start at the right-most digit and move left.

 The actions for each number place are:

 00001 = wink
 00010 = double blink
 00100 = close your eyes
 01000 = jump
 10000 = Reverse the order of the operations in the secret handshake.
 Let's use the number 9 as an example:

 9 in binary is 1001.
 The digit that is farthest to the right is 1, so the first action is wink.
 Going left, the next digit is 0, so there is no double-blink.
 Going left again, the next digit is 0, so you leave your eyes open.
 Going left again, the next digit is 1, so you jump.
 That was the last digit, so the final code is:

 wink, jump
 Given the number 26, which is 11010 in binary, we get the following actions:

 double blink
 jump
 reverse actions
 The secret handshake for 26 is therefore:

 jump, double blink
 
*/

func commands(number: Int) -> [String] {
  
    var actions: [String] = []
    
    if number & 1 != 0 {
        actions.append("wink")
    }
    
    if number & 2 != 0 {
        actions.append("double blink")
    }
    
    if number & 4 != 0 {
        actions.append("close your eyes")
    }
    
    if number & 8 != 0 {
        actions.append("jump")
    }
    
    if number & 16 != 0 {
        actions.reverse()
    }
    
    return actions
}

//MARK: SORU 22 (Exercism - Sieve)

/*
 
 You are starting a secret coding club with some friends and friends-of-friends. Not everyone knows each other, so you and your friends have decided to create a secret handshake that you can use to recognize that someone is a member. You don't want anyone who isn't in the know to be able to crack the code.

 You've designed the code so that one person says a number between 1 and 31, and the other person turns it into a series of actions.

 Your task is to convert a number between 1 and 31 to a sequence of actions in the secret handshake.

 The sequence of actions is chosen by looking at the rightmost five digits of the number once it's been converted to binary. Start at the right-most digit and move left.

 The actions for each number place are:

 00001 = wink
 00010 = double blink
 00100 = close your eyes
 01000 = jump
 10000 = Reverse the order of the operations in the secret handshake.
 Let's use the number 9 as an example:

 9 in binary is 1001.
 The digit that is farthest to the right is 1, so the first action is wink.
 Going left, the next digit is 0, so there is no double-blink.
 Going left again, the next digit is 0, so you leave your eyes open.
 Going left again, the next digit is 1, so you jump.
 That was the last digit, so the final code is:

 wink, jump
 Given the number 26, which is 11010 in binary, we get the following actions:

 double blink
 jump
 reverse actions
 The secret handshake for 26 is therefore:

 jump, double blink
 
*/

func sieve(limit: Int) -> [Int] {
  
    guard limit >= 2 else { return [] }
  
    var primesFound: Set<Int> = Set([2])
    
    for i in 2...limit {
      
        var isPrime = true
      
        for j in 2..<i {
            if i % j == 0 {
                isPrime = false
                break
            }
        }
      
        if isPrime {
            primesFound.insert(i)
        }
      
    }
    
    return Array(primesFound).sorted()
}

//MARK: SORU 23 (Exercism - Strain)

/*
 
 Implement the keep and discard operation on collections. Given a collection and a predicate on the collection's elements, keep returns a new collection containing those elements where the predicate is true, while discard returns a new collection containing those elements where the predicate is false.

 For example, given the collection of numbers:

 1, 2, 3, 4, 5
 And the predicate:

 is the number even?
 Then your keep operation should produce:

 2, 4
 While your discard operation should produce:

 1, 3, 5
 Note that the union of keep and discard is all the elements.

 The functions may be called keep and discard, or they may need different names in order to not clash with existing functions or concepts in your language.

 Restrictions
 Keep your hands off that filter/reject/whatchamacallit functionality provided by your standard library! Solve this one yourself using other basic tools instead.

 Adding method to the Array structure
 This exercise focuses on adding methods to the Array structure in Swift. This is easiest done through using extensions.

 extension Array {
   // Write your code for the 'Strain' exercise in this file.
 }
 The Array documentation can be found here.
 
*/

extension Array {
    
    func keep(_ predicate: (Element) -> Bool) -> [Element] {
        
        var result: [Element] = []
        
        for element in self {
            if predicate(element) {
                result.append(element)
            }
        }
        
        return result
    }
    
    func discard(_ predicate: (Element) -> Bool) -> [Element] {
        
        var result: [Element] = []
        
        for element in self {
            if !predicate(element) {
                result.append(element)
            }
        }
        
        return result
    }
    
}

//MARK: SORU 23 (Exercism - Sublist)

/*
 
 Given any two lists A and B, determine if:

 List A is equal to list B; or
 List A contains list B (A is a superlist of B); or
 List A is contained by list B (A is a sublist of B); or
 None of the above is true, thus lists A and B are unequal
 Specifically, list A is equal to list B if both lists have the same values in the same order. List A is a superlist of B if A contains a contiguous sub-sequence of values equal to B. List A is a sublist of B if B contains a contiguous sub-sequence of values equal to A.

 Examples:

 If A = [] and B = [] (both lists are empty), then A and B are equal
 If A = [1, 2, 3] and B = [], then A is a superlist of B
 If A = [] and B = [1, 2, 3], then A is a sublist of B
 If A = [1, 2, 3] and B = [1, 2, 3, 4, 5], then A is a sublist of B
 If A = [3, 4, 5] and B = [1, 2, 3, 4, 5], then A is a sublist of B
 If A = [3, 4] and B = [1, 2, 3, 4, 5], then A is a sublist of B
 If A = [1, 2, 3] and B = [1, 2, 3], then A and B are equal
 If A = [1, 2, 3, 4, 5] and B = [2, 3, 4], then A is a superlist of B
 If A = [1, 2, 4] and B = [1, 2, 3, 4, 5], then A and B are unequal
 If A = [1, 2, 3] and B = [1, 3, 2], then A and B are unequal
 
*/

enum Comparison {
    case equal
    case sublist
    case superlist
    case unequal
}

func classifier(listOne: [Int], listTwo: [Int]) -> Comparison {
    
    if listOne == listTwo {
        return .equal
    } else if isSublist(listOne, of: listTwo) {
        return .sublist
    } else if isSublist(listTwo, of: listOne) {
        return .superlist
    } else {
        return .unequal
    }
    
}

private func isSublist(_ small: [Int], of big: [Int]) -> Bool {
    
    guard !small.isEmpty else { return true }
    guard small.count <= big.count else { return false }
    
    for i in 0...(big.count - small.count) {
        if big[i..<i+small.count].elementsEqual(small) {
            return true
        }
    }
    return false
}

//MARK: SORU 24 (Exercism - Triangle)

/*
 
 Determine if a triangle is equilateral, isosceles, or scalene.

 An equilateral triangle has all three sides the same length.

 An isosceles triangle has at least two sides the same length. (It is sometimes specified as having exactly two sides the same length, but for the purposes of this exercise we'll say at least two.)

 A scalene triangle has all sides of different lengths.

 Note
 For a shape to be a triangle at all, all sides have to be of length > 0, and the sum of the lengths of any two sides must be greater than or equal to the length of the third side.

 In equations:

 Let a, b, and c be sides of the triangle. Then all three of the following expressions must be true:

 a + b ≥ c
 b + c ≥ a
 a + c ≥ b
 
*/

struct Triangle {
    
    let a: Double
    let b: Double
    let c: Double
    
    init(_ sides: [Double]){
        a = sides[0]
        b = sides[1]
        c = sides[2]
    }
    
    var isValid:       Bool {
        a + b >= c && a + c >= b && b + c >= a && a > 0
    }
    
    var isEquilateral: Bool {
        isValid && a == b && a == c
    }
    
    var isIsosceles:   Bool {
        isValid && (a == b || a == c || b == c)
    }
    
    var isScalene:     Bool {
        isValid && !isIsosceles
    }
}

//MARK: SORU 25 (Exercism - Bottle Song)

/*
 
 Recite the lyrics to that popular children's repetitive song: Ten Green Bottles.

 Note that not all verses are identical.

 Ten green bottles hanging on the wall,
 Ten green bottles hanging on the wall,
 And if one green bottle should accidentally fall,
 There'll be nine green bottles hanging on the wall.

 Nine green bottles hanging on the wall,
 Nine green bottles hanging on the wall,
 And if one green bottle should accidentally fall,
 There'll be eight green bottles hanging on the wall.

 Eight green bottles hanging on the wall,
 Eight green bottles hanging on the wall,
 And if one green bottle should accidentally fall,
 There'll be seven green bottles hanging on the wall.

 Seven green bottles hanging on the wall,
 Seven green bottles hanging on the wall,
 And if one green bottle should accidentally fall,
 There'll be six green bottles hanging on the wall.

 Six green bottles hanging on the wall,
 Six green bottles hanging on the wall,
 And if one green bottle should accidentally fall,
 There'll be five green bottles hanging on the wall.

 Five green bottles hanging on the wall,
 Five green bottles hanging on the wall,
 And if one green bottle should accidentally fall,
 There'll be four green bottles hanging on the wall.

 Four green bottles hanging on the wall,
 Four green bottles hanging on the wall,
 And if one green bottle should accidentally fall,
 There'll be three green bottles hanging on the wall.

 Three green bottles hanging on the wall,
 Three green bottles hanging on the wall,
 And if one green bottle should accidentally fall,
 There'll be two green bottles hanging on the wall.

 Two green bottles hanging on the wall,
 Two green bottles hanging on the wall,
 And if one green bottle should accidentally fall,
 There'll be one green bottle hanging on the wall.

 One green bottle hanging on the wall,
 One green bottle hanging on the wall,
 And if one green bottle should accidentally fall,
 There'll be no green bottles hanging on the wall.
 
*/

class BottleSong {
    
    let bottles: Int
    
    let bottleDictionary = [
        0: "no green bottles",
        1: "One green bottle",
        2: "Two green bottles",
        3: "Three green bottles",
        4: "Four green bottles",
        5: "Five green bottles",
        6: "Six green bottles",
        7: "Seven green bottles",
        8: "Eight green bottles",
        9: "Nine green bottles",
        10: "Ten green bottles"
    ]
    
    init(bottles: Int) {
        self.bottles = bottles
    }
    
    func song(takedown: Int) -> [String] {
        let lastBottle = self.bottles - takedown + 1
        return (lastBottle...self.bottles).reversed()
            .flatMap { bottle in
                
                let capticalBottle = bottleDictionary[bottle]
                
                let nextBottle = bottleDictionary[bottle - 1]?.lowercased()
                
                let song = ["\(capticalBottle!) hanging on the wall,",
                            "\(capticalBottle!) hanging on the wall,",
                            "And if one green bottle should accidentally fall,",
                            "There'll be \(nextBottle!) hanging on the wall."]
                
                if bottle != lastBottle {
                    return song + [""]
                }
                
                return song
            }
    }
}

//MARK: SORU 26 (Exercism - Resistor Color Trio)

/*
 
 If you want to build something using a Raspberry Pi, you'll probably use resistors. For this exercise, you need to know only three things about them:

 Each resistor has a resistance value.

 Resistors are small - so small in fact that if you printed the resistance value on them, it would be hard to read. To get around this problem, manufacturers print color-coded bands onto the resistors to denote their resistance values.

 Each band acts as a digit of a number. For example, if they printed a brown band (value 1) followed by a green band (value 5), it would translate to the number 15. In this exercise, you are going to create a helpful program so that you don't have to remember the values of the bands. The program will take 3 colors as input, and outputs the correct value, in ohms. The color bands are encoded as follows:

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

 In Resistor Color Duo you decoded the first two colors. For instance: orange-orange got the main value 33. The third color stands for how many zeros need to be added to the main value. The main value plus the zeros gives us a value in ohms. For the exercise it doesn't matter what ohms really are. For example:

 orange-orange-black would be 33 and no zeros, which becomes 33 ohms.
 orange-orange-red would be 33 and 2 zeros, which becomes 3300 ohms.
 orange-orange-orange would be 33 and 3 zeros, which becomes 33000 ohms.
 (If Math is your thing, you may want to think of the zeros as exponents of 10. If Math is not your thing, go with the zeros. It really is the same thing, just in plain English instead of Math lingo.)

 This exercise is about translating the colors into a label:

 "... ohms"

 So an input of "orange", "orange", "black" should return:

 "33 ohms"

 When we get to larger resistors, a metric prefix is used to indicate a larger magnitude of ohms, such as "kiloohms". That is similar to saying "2 kilometers" instead of "2000 meters", or "2 kilograms" for "2000 grams".

 For example, an input of "orange", "orange", "orange" should return:

 "33 kiloohms"
 
*/

enum ResistorColorTrio {
    
    static func label(for colors: [String]) throws -> String {
        let colorValues: [String: Int] = [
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
        
        guard let first = colorValues[colors[0]],
              let second = colorValues[colors[1]],
              let zeros = colorValues[colors[2]] else {
            fatalError("Invalid colors")
        }
        
        let baseValue = first * 10 + second
        let value = baseValue * Int(pow(10.0, Double(zeros)))
        
        if value == 0 {
            return "0 ohms"
        }
        
        let units = ["ohms", "kiloohms", "megaohms", "gigaohms"]
        var displayValue = value
        var unitIndex = 0
        
        while displayValue % 1000 == 0 && unitIndex < units.count - 1 {
            displayValue /= 1000
            unitIndex += 1
        }
        
        return "\(displayValue) \(units[unitIndex])"
    }
}


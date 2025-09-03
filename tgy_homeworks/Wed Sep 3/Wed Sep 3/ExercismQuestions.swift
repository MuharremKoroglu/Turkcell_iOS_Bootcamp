//
//  ExercismQuestions.swift
//  Wed Sep 3
//
//  Created by Muharrem Köroğlu on 4.09.2025.
//

//MARK: ÖDEV SORULARI VE CEVAPLARI

//MARK: SORU 1 (Exercism - Pascal's Triangle)

/*
 
 With the weather being great, you're not looking forward to spending an hour in a classroom. Annoyed, you enter the class room, where you notice a strangely satisfying triangle shape on the blackboard. Whilst waiting for your math teacher to arrive, you can't help but notice some patterns in the triangle: the outer values are all ones, each subsequent row has one more value than its previous row and the triangle is symmetrical. Weird!

 Not long after you sit down, your teacher enters the room and explains that this triangle is the famous Pascal's triangle.

 Over the next hour, your teacher reveals some amazing things hidden in this triangle:

 It can be used to compute how many ways you can pick K elements from N values.
 It contains the Fibonacci sequence.
 If you color odd and even numbers differently, you get a beautiful pattern called the Sierpiński triangle.
 The teacher implores you and your classmates to look up other uses, and assures you that there are lots more! At that moment, the school bell rings. You realize that for the past hour, you were completely absorbed in learning about Pascal's triangle. You quickly grab your laptop from your bag and go outside, ready to enjoy both the sunshine and the wonders of Pascal's triangle.

 Instructions
 Your task is to output the first N rows of Pascal's triangle.

 Pascal's triangle is a triangular array of positive integers.

 In Pascal's triangle, the number of values in a row is equal to its row number (which starts at one). Therefore, the first row has one value, the second row has two values, and so on.

 The first (topmost) row has a single value: 1. Subsequent rows' values are computed by adding the numbers directly to the right and left of the current position in the previous row.

 If the previous row does not have a value to the left or right of the current position (which only happens for the leftmost and rightmost positions), treat that position's value as zero (effectively "ignoring" it in the summation).

 Example
 Let's look at the first 5 rows of Pascal's Triangle:

     1
    1 1
   1 2 1
  1 3 3 1
 1 4 6 4 1
 
 The topmost row has one value, which is 1.

 The leftmost and rightmost values have only one preceding position to consider, which is the position to its right respectively to its left. With the topmost value being 1, it follows from this that all the leftmost and rightmost values are also 1.

 The other values all have two positions to consider. For example, the fifth row's (1 4 6 4 1) middle value is 6, as the values to its left and right in the preceding row are 3 and 3:
 
 */

func pascalsTriangle(rows: Int) -> [[Int]] {
    
    if rows == 0 {
        return []
    }
    
    var triangle: [[Int]] = [[1]]
    
    for i in 1..<rows {
        var row: [Int] = [1]
        
        let prevRow = triangle[i - 1]
        
        for j in 1..<i {
            row.append(prevRow[j - 1] + prevRow[j])
        }
        
        row.append(1)
        triangle.append(row)
    }
    
    return triangle
}

//MARK: SORU 2 (Exercism - Prime Factors)

/*
 
 Compute the prime factors of a given natural number.

 A prime number is only evenly divisible by itself and 1.

 Note that 1 is not a prime number.

 Example
 What are the prime factors of 60?

 Our first divisor is 2. 2 goes into 60, leaving 30.
 2 goes into 30, leaving 15.
 2 doesn't go cleanly into 15. So let's move on to our next divisor, 3.
 3 goes cleanly into 15, leaving 5.
 3 does not go cleanly into 5. The next possible factor is 4.
 4 does not go cleanly into 5. The next possible factor is 5.
 5 does go cleanly into 5.
 We're left only with 1, so now, we're done.
 Our successful divisors in that computation represent the list of prime factors of 60: 2, 2, 3, and 5.

 You can check this yourself:

 2 * 2 * 3 * 5
 = 4 * 15
 = 60
 Success!
 
 */

func primeFactors(_ number: Int64) -> [Int64] {
    var n = number
    var factors: [Int64] = []
    
    if n < 2 {
        return []
    }
    
    var divisor: Int64 = 2
    
    while divisor * divisor <= n {
        while n % divisor == 0 {
            factors.append(divisor)
            n /= divisor
        }
        divisor += 1
    }
    
    if n > 1 {
        factors.append(n)
    }
    
    return factors
}

//MARK: SORU 3 (Exercism - Pythagorean Triplet)

/*
 
 You are an accomplished problem-solver, known for your ability to tackle the most challenging mathematical puzzles. One evening, you receive an urgent letter from an inventor called the Triangle Tinkerer, who is working on a groundbreaking new project. The letter reads:

 Dear Mathematician,

 I need your help. I am designing a device that relies on the unique properties of Pythagorean triplets — sets of three integers that satisfy the equation a² + b² = c². This device will revolutionize navigation, but for it to work, I must program it with every possible triplet where the sum of a, b, and c equals a specific number, N. Calculating these triplets by hand would take me years, but I hear you are more than up to the task.

 Time is of the essence. The future of my invention — and perhaps even the future of mathematical innovation — rests on your ability to solve this problem.

 Motivated by the importance of the task, you set out to find all Pythagorean triplets that satisfy the condition. Your work could have far-reaching implications, unlocking new possibilities in science and engineering. Can you rise to the challenge and make history?

 Instructions
 A Pythagorean triplet is a set of three natural numbers, {a, b, c}, for which,

 a² + b² = c²
 and such that,

 a < b < c
 For example,

 3² + 4² = 5².
 Given an input integer N, find all Pythagorean triplets for which a + b + c = N.

 For example, with N = 1000, there is exactly one Pythagorean triplet for which a + b + c = 1000: {200, 375, 425}.
 
 */

func tripletsWithSum(_ sum: Int) -> [[Int]] {
    var results: [[Int]] = []
    
    for a in 1..<(sum / 3) {
        for b in (a + 1)..<(sum / 2) {
            let c = sum - a - b
            if c > b && a * a + b * b == c * c {
                results.append([a, b, c])
            }
        }
    }
    
    return results
}


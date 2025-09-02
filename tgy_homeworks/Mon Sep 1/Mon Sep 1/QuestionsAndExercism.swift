//
//  QuestionsAndExercism.swift
//  Mon Sep 1
//
//  Created by Muharrem Köroğlu on 2.09.2025.
//

import Foundation

//MARK: ÖDEV SORULARI VE CEVAPLARI

//MARK: SORU 1

/*
 
 TableView'da indexPath.row ve indexPath.item arasındaki fark nedir?
 
 */

/*
 
 indexPath.row UITableView için standart kullanılan property’dir. Bir UITableView tek boyutlu olduğundan (section içinde sadece row’lar vardır), Apple row terimini kullanır.
 
 indexPath.item UICollectionView için kullanılır. CollectionView, “grid” mantığında çalışabildiği için Apple burada item terimini seçmiştir. Ama aslında IndexPath’in kendisi hem row hem item property’sine sahiptir. Yani UITableView’de indexPath.item çağırırsan, indexPath.row ile tamamen aynı değeri döner.
 
 */

//MARK: SORU 2

/*
 
 Frame ve bound arasındaki fark nedir?
 
 */

/*
 
 frame

 Süperview’in (üst view’in) koordinat sistemine göre view’in konumu ve boyutunu verir. Yani view’in ekrandaki yeri.

 Örnek:
 print(myView.frame)
 // (x: 50, y: 100, width: 200, height: 100)

 Bu, myView süperview’inin sol üst köşesinden 50 sağa, 100 aşağıda başlıyor demektir.
 
 bounds

 View’in kendi koordinat sistemine göre konum ve boyutunu verir. Çoğu zaman (0,0,width,height) şeklindedir. Ama özellikle scroll veya transform (scale/rotate) durumlarında fark ortaya çıkar.
 
 Örnek:

 print(myView.bounds)
 // (x: 0, y: 0, width: 200, height: 100)


 Burada (0,0) → view’in kendi sol üst köşesidir.
 
 | Özellik           | `frame`                               | `bounds`                                    |
 | ----------------- | ------------------------------------- | ------------------------------------------- |
 | Koordinat Sistemi | Süperview’e göre                      | Kendi view’e göre                           |
 | Kullanım          | View’in ekrandaki pozisyonu, boyutu   | İçerik konumu, çizim, scroll/zoom işlemleri |
 | Tipik Değer       | (x,y,width,height) → x,y ≠ 0 olabilir | (0,0,width,height) → genelde (0,0) başlar
 
 */

//MARK: SORU 3 (Exercism - Matrix)

/*
 
 Given a string representing a matrix of numbers, return the rows and columns of that matrix.

 So given a string with embedded newlines like:

 9 8 7
 5 3 2
 6 6 7
 representing this matrix:

     1  2  3
   |---------
 1 | 9  8  7
 2 | 5  3  2
 3 | 6  6  7
 your code should be able to spit out:

 A list of the rows, reading each row left-to-right while moving top-to-bottom across the rows,
 A list of the columns, reading each column top-to-bottom while moving from left-to-right.
 The rows for our example matrix:

 9, 8, 7
 5, 3, 2
 6, 6, 7
 And its columns:

 9, 5, 6
 8, 3, 6
 7, 2, 7
 
 
 */

struct Matrix {
    
    let rows: [[Int]]
    let columns: [[Int]]
    
    init(_ input: String) {

        self.rows = input
            .split(separator: "\n")
            .map { $0.split(separator: " ").compactMap { Int($0) } }
        
        if let firstRow = rows.first {
            
            var colums: [[Int]] = Array(repeating: [], count: firstRow.count)
            
            for row in rows {
                for (i, value) in row.enumerated() {
                    colums[i].append(value)
                }
            }
            
            self.columns = colums
            
        } else {
            
            self.columns = []
            
        }
    }
}

//MARK: SORU 4 (Exercism - Meetup)

/*
 
 Every month, your partner meets up with their best friend. Both of them have very busy schedules, making it challenging to find a suitable date! Given your own busy schedule, your partner always double-checks potential meetup dates with you:

 "Can I meet up on the first Friday of next month?"
 "What about the third Wednesday?"
 "Maybe the last Sunday?"
 In this month's call, your partner asked you this question:

 "I'd like to meet up on the teenth Thursday; is that okay?"
 Confused, you ask what a "teenth" day is. Your partner explains that a teenth day, a concept they made up, refers to the days in a month that end in '-teenth':

 13th (thirteenth)
 14th (fourteenth)
 15th (fifteenth)
 16th (sixteenth)
 17th (seventeenth)
 18th (eighteenth)
 19th (nineteenth)
 As there are also seven weekdays, it is guaranteed that each day of the week has exactly one teenth day each month.

 Now that you understand the concept of a teenth day, you check your calendar. You don't have anything planned on the teenth Thursday, so you happily confirm the date with your partner.

 Instructions
 Your task is to find the exact date of a meetup, given a month, year, weekday and week.

 There are six week values to consider: first, second, third, fourth, last, teenth.

 For example, you might be asked to find the date for the meetup on the first Monday in January 2018 (January 1, 2018).

 Similarly, you might be asked to find:

 the third Tuesday of August 2019 (August 20, 2019)
 the teenth Wednesday of May 2020 (May 13, 2020)
 the fourth Sunday of July 2021 (July 25, 2021)
 the last Thursday of November 2022 (November 24, 2022)
 the teenth Saturday of August 1953 (August 15, 1953)
 Teenth
 The teenth week refers to the seven days in a month that end in '-teenth' (13th, 14th, 15th, 16th, 17th, 18th and 19th).

 If asked to find the teenth Saturday of August, 1953, we check its calendar:

     August 1953
 Su Mo Tu We Th Fr Sa
                    1
  2  3  4  5  6  7  8
  9 10 11 12 13 14 15
 16 17 18 19 20 21 22
 23 24 25 26 27 28 29
 30 31
 
 From this we find that the teenth Saturday is August 15, 1953.
 
 
 */

class Meetup {
    let date: Date

    init(year: Int, month: Int, week: String, weekday: String) {
        
        let calendar = Calendar.current
        let weekdays = [
            "Sunday": 1, "Monday": 2, "Tuesday": 3, "Wednesday": 4,
            "Thursday": 5, "Friday": 6, "Saturday": 7
        ]
        guard let weekdayNumber = weekdays[weekday] else {
            fatalError("Invalid weekday")
        }

        var components = DateComponents()
        components.year = year
        components.month = month
        components.day = 1
        guard let firstOfMonth = calendar.date(from: components),
              let range = calendar.range(of: .day, in: .month, for: firstOfMonth) else {
            fatalError("Invalid date")
        }

        var candidates: [Date] = []
        for day in range {
            components.day = day
            if let date = calendar.date(from: components),
               calendar.component(.weekday, from: date) == weekdayNumber {
                candidates.append(date)
            }
        }

        switch week {
        case "first": self.date = candidates[0]
        case "second": self.date = candidates[1]
        case "third": self.date = candidates[2]
        case "fourth": self.date = candidates[3]
        case "last": self.date = candidates.last!
        case "teenth":
            self.date = candidates.first { d in
                let day = calendar.component(.day, from: d)
                return day >= 13 && day <= 19
            }!
        default:
            fatalError("Invalid week")
        }
    }

    var description: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: date)
    }
}

//MARK: SORU 5 (Exercism - Pangram)

/*
 
 You work for a company that sells fonts through their website. They'd like to show a different sentence each time someone views a font on their website. To give a comprehensive sense of the font, the random sentences should use all the letters in the English alphabet.

 They're running a competition to get suggestions for sentences that they can use. You're in charge of checking the submissions to see if they are valid.

 Note
 Pangram comes from Greek, παν γράμμα, pan gramma, which means "every letter".

 The best known English pangram is:

 The quick brown fox jumps over the lazy dog.
 
 Your task is to figure out if a sentence is a pangram.

 A pangram is a sentence using every letter of the alphabet at least once. It is case insensitive, so it doesn't matter if a letter is lower-case (e.g. k) or upper-case (e.g. K).

 For this exercise, a sentence is a pangram if it contains each of the 26 letters in the English alphabet.
 
 */

func isPangram(_ text: String) -> Bool {
    
    let lowercasedText = text.lowercased()
    
    let letters = lowercasedText.filter { $0 >= "a" && $0 <= "z" }
    
    let uniqueLetters = Set(letters)
    
    return uniqueLetters.count == 26
    
}


#!/usr/bin/env swift

import Foundation

//MARK: ÖDEV SORUSU VE CEVABI

/*
 
 Twitterdan "Geleceği Yazanlar" ve kerim çağlar kullanıcı adlı hesapların son tweetini çeken bir script yazın
 
 */

let token: String = "AAAAAAAAAAAAAAAAAAAAAKv93gEAAAAAn%2BWqv8T5MqYVtiyx7DQ8Bsq2vrk%3Dtjt3156SKN5H3hCUHFJO5mFzDcwfL66Nxe9iqAo7Lw3mgrwwCS"

//TODO: Önce kullanıcının id numarasını alıyoruz.
//https://docs.x.com/x-api/users/get-user-by-username

struct UserData: Decodable {
    let data: User
}

struct User: Decodable {
    let id: String?
    let name: String?
    let userName: String?
    
}

func getUserId(for userName: String, completion: @escaping (String?) -> Void) {
    
    let baseUrl: URL = URL(string: "https://api.x.com/2/users/by/username/\(userName)")!
    var request: URLRequest = URLRequest(url: baseUrl)
    request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization:")
    
    let task = URLSession.shared.dataTask(with: request) { (data, response, error) in
        guard let data = data, error == nil else {
            completion(nil)
            return
        }
        
        let userResponse = try? JSONDecoder().decode(UserData.self, from: data)
        completion(userResponse?.data.id)
    }
    
    task.resume()
}

//TODO: Ardından kullanıcının id numarasına göre tweet'lerini alıyoruz.
//https://docs.x.com/x-api/posts/get-posts

struct TweetsData: Decodable {
    let data: [Tweet]
}

struct Tweet: Decodable {
    let id: String?
    let text: String?
}

func fetchLastTweet(with userId: String, completion: @escaping (Tweet?) -> Void) {
    
    let baseUrl: URL = URL(string: "https://api.twitter.com/2/users/\(userId)/tweets?max_results=3")!
    var request: URLRequest = URLRequest(url: baseUrl)
    request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization:")
    
    let task = URLSession.shared.dataTask(with: request) { (data, response, error) in
        guard let data = data, error == nil else {
            completion(nil)
            return
        }
        
        let tweetResponse = try? JSONDecoder().decode(TweetsData.self, from: data)
        completion(tweetResponse?.data.first)
    }
    
    task.resume()
    
}

//TODO: Deneme

let userName: String = "kerimcaglar_ios"

getUserId(for: userName) { userId in
    guard let userID = userId else {
        print("Kullanıcı bulunamadı")
        return
    }
    
    fetchLastTweet(with: userID) { tweet in
        if let tweet = tweet {
            print("Son Tweet: \(String(describing: tweet.text))")
        } else {
            print("Tweet bulunamadı")
        }
    }
}

//MARK: DERS NOTLARI

print("Adınızı girin:")

if let name = readLine() {
    print("Adınız: \(name)")
}

func sum(_ a: Int, _ b: Int) -> Int {
    a + b
}

let result = sum(5, 3)
print("Toplam: \(result)")

let filePath = "result.txt"
let text = "En eğlenceli Swift dersleri, Kerim'le Swift"

do {
    try text.write(toFile: filePath, atomically: true, encoding: .utf8)
    print("File created!")
} catch {
    print(error)
}

if let readFile = try? String(contentsOfFile: filePath, encoding: .utf8) {
    print("Reading... : \(readFile)")
}

struct Person: Codable {
    let name: String
    let age: Int
}

let user = Person(name: "Muharrem", age: 25)

let encoder = JSONEncoder()

if let jsonData = try? encoder.encode(user),
   let jsonString = String(data: jsonData, encoding: .utf8) {
    print("JSON: \(jsonString)")
}

let json = """
    {"name":"Şeyma","age":23}
    """

if let jsonData = json.data(using: .utf8),
   let user = try? JSONDecoder().decode(Person.self, from: jsonData) {
    print("User: \(user.name), \(user.age)")
}

func pomodoro(minute: Int = 25) {
    let second = minute * 60
    
    print("⏰ Pomodoro başladı: \(minute) dakika sürecek")
    
    for remain in (1...second).reversed() {
        print("\Kaldı: \(remain / 60) : \(remain % 60)", terminator: "")
        fflush(__stdoutp)
        sleep(1)
    }
    
    print("\nSüre bitti, dinlenme zamanı 🎉")
    
}

pomodoro(minute: 1)

func generatePassword(length: Int = 8) -> String {
    let characters = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!#$%&'()*+,-./:;<=>?@[\]^_`{|}~"
    
    return String((0..<length).map { _ in characters.randomElement()! })
    
}

print("Password: \(generatedPassword())")

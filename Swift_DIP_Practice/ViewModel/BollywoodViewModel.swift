//
//  BollywoodViewModel.swift
//  Swift_DIP_Practice
//
//  Created by Aditya Machhaiya on 29/03/26.
//


import Foundation

// Feature A: Bollywood
class BollywoodViewModel: MusicProvider {
    let genreTitle = "Bollywood Songs"
    
    func fetchSongs() -> [Song] {
        return [
            Song(title: "Kesariya", artist: "Arijit Singh"),
            Song(title: "Sahiba", artist: "Aditya Rikhari"),
            Song(title: "Husn", artist: "Anuv Jain")
        ]
    }
}

//
//  KPopViewModel.swift
//  Swift_DIP_Practice
//
//  Created by Aditya Machhaiya on 29/03/26.
//
import Foundation

class KPopViewModel: MusicProvider {
    let genreTitle = "K-Pop Songs"
    
    func fetchSongs() -> [Song] {
        return [
            Song(title: "Dynamite", artist: "BTS"),
            Song(title: "How You Like That", artist: "Blackpink"),
            Song(title: "Hype Boy", artist: "NewJeans")
        ]
    }
}

//
//  RockViewModel.swift
//  Swift_DIP_Practice
//
//  Created by Aditya Machhaiya on 29/03/26.
//

import Foundation

class RockViewModel: MusicProvider {
    let genreTitle = "Rock Songs"
    
    func fetchSongs() -> [Song] {
        return [
            Song(title: "Bohemian Rhapsody", artist: "Queen"),
            Song(title: "Back in Black", artist: "AC/DC"),
            Song(title: "Dead!", artist: "My Chemical Romance")
        ]
    }
}

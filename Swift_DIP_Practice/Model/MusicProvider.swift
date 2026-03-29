//
//  MusicProvider.swift
//  Swift_DIP_Practice
//
//  Created by Aditya Machhaiya on 29/03/26.
//
import Foundation

// The Abstraction Layer
protocol MusicProvider {
    var genreTitle: String { get }
    func fetchSongs() -> [Song]
}

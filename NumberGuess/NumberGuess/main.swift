//
//  main.swift
//  NumberGuess
//
//  Created by Biran Arslan on 05.11.24.
//

import Foundation

var tries: Int = 0
var max = 1000
var min = 0
var exit  = false
var currentValue = min + (max - min) / 2

print("Please think about a number between 0 and 1000 \n")

while !exit {
    
    print("Is the number \(currentValue) (g)reater or (s)maller than your number or is it (c)orrect?")
    let textInput = readLine()!
    
    tries += 1
    
    switch textInput {
    case "g":
        max = currentValue
        currentValue = min + (max - min) / 2
    case "s":
        min = currentValue
        currentValue = min + (max - min) / 2
    case "c":
        print("yippieh! Only \(tries) tries needed")
    default:
        print("Please choose between 'g', 's', or 'c'")
        tries -= 1
    }
    
    if textInput == "c"{
        break
    }
}


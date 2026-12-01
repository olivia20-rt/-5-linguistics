//
//  LinguisticsModels.swift
//  MyApp
//
//  Created by 115-1student20 on 2026/12/1.
//

import Foundation


// 1. 語言學分支的資料結構
struct LinguisticsBranch: Identifiable {
    let id = UUID()
    let title: String          // 英文名稱，如 Phonetics
    let chineseTitle: String   // 中文名稱，如 語音學
    let icon: String           // SF Symbol 圖示名稱
    let summary: String        // 簡短介紹
    let keyConcepts: [String]  // 核心概念
}

// 2. 語言學家的資料結構
struct Linguist: Identifiable {
    let id = UUID()
    let name: String
    let contribution: String
    let wikiURL: String        // 維基百科網址（給 WebView 用）
}

// 範例資料 Array
let branchesData: [LinguisticsBranch] = [
    LinguisticsBranch(
        title: "Phonetics",
        chineseTitle: "語音學",
        icon: "waveform",
        summary: "研究人類說話聲音的物理屬性、發音器官的運作方式，以及人耳如何接收與感知語音。",
        keyConcepts: ["Articulatory Phonetics (發音語音學)", "IPA 國際音標", "Consonants & Vowels (子音與母音)"]
    ),
    LinguisticsBranch(
        title: "Morphology",
        chineseTitle: "構詞學",
        icon: "puzzlepiece.extension",
        summary: "研究詞彙的內部結構與造詞規則，探討最小意義單位「詞素 (Morpheme)」如何組合成單字。",
        keyConcepts: ["Morpheme (詞素)", "Prefixes & Suffixes (前綴與後綴)", "Inflection vs. Derivation (屈折與衍生)"]
    ),
    LinguisticsBranch(
        title: "Syntax",
        chineseTitle: "句法學",
        icon: "tree",
        summary: "研究詞語如何組合成片語與句子的規則，分析句子的層級結構與語法關係。",
        keyConcepts: ["Syntax Tree (句法樹)", "Phrase Structure Rules (片語結構規則)", "Ambiguity (結構歧義)"]
    )
]

let linguistsData: [Linguist] = [
    Linguist(
        name: "Noam Chomsky",
        contribution: "現代語言學之父，提出生成文法（Generative Grammar）與普遍文法（Universal Grammar）理論。",
        wikiURL: "https://en.wikipedia.org/wiki/Noam_Chomsky"
    ),
    Linguist(
        name: "Ferdinand de Saussure",
        contribution: "結構主義語言學創始人，區分了語言系統（Langue）與言語行為（Parole），以及能指與所指。",
        wikiURL: "https://en.wikipedia.org/wiki/Ferdinand_de_Saussure"
    )
]

//
//  LinguisticsModels.swift
//  MyApp
//
//  Created by 115-1student20 on 2026/12/1.
//

import Foundation

// 1. 參考資源資料結構
struct LearningResource: Identifiable {
    let id = UUID()
    let title: String
    let type: String
    let icon: String
    let url: String
}

// 2. 語言學分支資料結構
struct LinguisticsBranch: Identifiable {
    let id = UUID()
    let title: String
    let chineseTitle: String
    let icon: String
    let summary: String
    let keyConcepts: [String]
    let resources: [LearningResource]
}

// 3. 語言學家資料結構
struct Linguist: Identifiable {
    let id = UUID()
    let name: String
    let field: String
    let detailBio: String
    let notableWorks: [String]
    let wikiURL: String
}

// 核心分支 + 參考資料網址 Array
let branchesData: [LinguisticsBranch] = [
    LinguisticsBranch(
        title: "Phonetics",
        chineseTitle: "語音學",
        icon: "waveform",
        summary: "研究人類說話聲音的物理屬性、發音器官的運作方式，以及人耳如何接收與感知語音。",
        keyConcepts: [
            "Articulatory Phonetics (發音語音學)", "IPA 國際音標",
            "Consonants & Vowels (子音與母音)",
        ],
        resources: [
            LearningResource(
                title: "Interactive IPA Chart (互動式國際音標表)",
                type: "互動發音網站",
                icon: "globe",
                url: "https://www.ipachart.com/"
            ),
            LearningResource(
                title: "CrashCourse Linguistics: Phonetics",
                type: "YouTube 教學影片",
                icon: "play.rectangle.fill",
                url: "https://www.youtube.com/watch?v=u7jQ8FELbIo"
            ),
            LearningResource(
                title: "Wikipedia: Phonetics",
                type: "百科概念總覽",
                icon: "book.closed",
                url: "https://en.wikipedia.org/wiki/Phonetics"
            ),
        ]
    ),
    LinguisticsBranch(
        title: "Morphology",
        chineseTitle: "構詞學",
        icon: "puzzlepiece.extension",
        summary: "研究詞彙的內部結構與造詞規則，探討最小意義單位「詞素 (Morpheme)」如何組合成單字。",
        keyConcepts: [
            "Morpheme (詞素)", "Prefixes & Suffixes (前綴與後綴)",
            "Inflection vs. Derivation (屈折與衍生)",
        ],
        resources: [
            LearningResource(
                title: "CrashCourse Linguistics: Morphology",
                type: "YouTube 教學影片",
                icon: "play.rectangle.fill",
                url: "https://www.youtube.com/watch?v=93sK4jwrYsE"
            ),
            LearningResource(
                title: "Online Etymology Dictionary (線上字源詞典)",
                type: "詞根與字源查詢網站",
                icon: "magnifyingglass",
                url: "https://www.etymonline.com/"
            ),
            LearningResource(
                title: "Wikipedia: Morphology (Linguistics)",
                type: "百科概念總覽",
                icon: "book.closed",
                url: "https://en.wikipedia.org/wiki/Morphology_(linguistics)"
            ),
        ]
    ),
    LinguisticsBranch(
        title: "Syntax",
        chineseTitle: "句法學",
        icon: "tree",
        summary: "研究詞語如何組合成片語與句子的規則，分析句子的層級結構與語法關係。",
        keyConcepts: [
            "Syntax Tree (句法樹)", "Phrase Structure Rules (片語結構規則)",
            "Ambiguity (結構歧義)",
        ],
        resources: [
            LearningResource(
                title: "Syntax Tree Generator (線上句法樹產生器)",
                type: "實用工具網站",
                icon: "globe",
                url: "https://mshang.ca/syntree/"
            ),
            LearningResource(
                title: "CrashCourse Linguistics: Syntax",
                type: "YouTube 教學影片",
                icon: "play.rectangle.fill",
                url: "https://www.youtube.com/watch?v=B1r1grQiLdk"
            ),
            LearningResource(
                title: "Wikipedia: Syntax",
                type: "百科概念總覽",
                icon: "book.closed",
                url: "https://en.wikipedia.org/wiki/Syntax"
            ),
        ]
    ),
]

// 語言學家資料 Array
let linguistsData: [Linguist] = [
    Linguist(
        name: "Noam Chomsky",
        field: "生成文法與認知語言學 (Generative Grammar)",
        detailBio:
            "被譽為「現代語言學之父」。他主張人類大腦天生具備一套「普遍文法（Universal Grammar）」機制，使兒童能夠在有限的語言輸入下，快速習得並創造出無限多合乎語法的句子，徹底改變了二十世紀語言學與認知科學的發展。",
        notableWorks: [
            "Syntactic Structures (1957)", "普遍文法 (Universal Grammar)",
            "轉換-生成文法理論",
        ],
        wikiURL: "https://en.wikipedia.org/wiki/Noam_Chomsky"
    ),
    Linguist(
        name: "Ferdinand de Saussure",
        field: "結構主義語言學 (Structural Linguistics)",
        detailBio:
            "瑞士語言學家，現代結構主義與符號學的奠基者。他提出語言是一個由差異構成的符號系統，並區分了抽象的社會語言規則（Langue）與個人實際的言語行為（Parole），以及符號中「能指（Signifier）」與「所指（Signified）」的關係。",
        notableWorks: [
            "Course in General Linguistics (普通語言學教程)",
            "能指與所指 (Signifier & Signified)", "共時與歷時語言學",
        ],
        wikiURL: "https://en.wikipedia.org/wiki/Ferdinand_de_Saussure"
    ),
    Linguist(
        name: "William Labov",
        field: "社會語言學 (Sociolinguistics)",
        detailBio:
            "美國語言學家，現代變異社會語言學的開創者。他透過著名的紐約百貨公司 r 音田野調查，證明語言變異並非隨機錯誤，而是與說話者的社會階級、年齡、性別及語境高度相關，建立起嚴謹的量化研究方法。",
        notableWorks: [
            "紐約百貨公司 (r) 音研究", "Martha's Vineyard 語音變遷研究", "變異社會語言學方法論",
        ],
        wikiURL: "https://en.wikipedia.org/wiki/William_Labov"
    ),
    Linguist(
        name: "George Lakoff",
        field: "認知語言學與隱喻理論 (Cognitive Linguistics)",
        detailBio:
            "美國認知語言學家，以「概念隱喻理論（Conceptual Metaphor Theory）」聞名。他指出隱喻不只是文學修辭，更是人類日常思維的核心運作方式，我們常透過具體的身體經驗（如空間、戰爭）來理解抽象概念（如時間、爭論）。",
        notableWorks: [
            "Metaphors We Live By (我們賴以生存的隱喻)", "概念隱喻理論", "框架語意學與認知語法",
        ],
        wikiURL: "https://en.wikipedia.org/wiki/George_Lakoff"
    ),
]

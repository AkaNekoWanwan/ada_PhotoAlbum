//
//  Untitled.swift
//  TestMyApp
//
//  Created by 赤猫 on 2026/11/24.
//　画像グループのデータ
//
import SwiftUI

struct GroupData: Identifiable{
    
    let id: UUID = UUID()
    var name: String
    var photoCount: Int
    var coverImageName: String
    
}

extension GroupData{
    static let dummyList: [GroupData] = [
        GroupData(name: "お気に入り", photoCount: 12, coverImageName: "star.fill"),
        GroupData(name: "秘密のフォルダ", photoCount: 8, coverImageName: "lock.fill"),
        GroupData(name: "旅行・お出かけ", photoCount: 24, coverImageName: "airlane"),
        GroupData(name: "メモ・控え", photoCount: 8, coverImageName: "doc.text.image"),
        GroupData(name: "未分類", photoCount: 0, coverImageName: "photo.on.rectangle")
    ]
}

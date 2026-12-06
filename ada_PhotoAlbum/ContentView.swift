import SwiftUI
import Playgrounds

struct ContentView: View {
//    まずはダミーデータを保存
    @State private var groups: [GroupData] = GroupData.dummyList
    @State private var columsNum: Int = 3
//    private let space: Int = 2
    
//    列数は2~5の範囲でユーザー指定可能にする。デフォルトは3
    private var columns: [GridItem]{ Array(repeating: GridItem(.flexible(), spacing: 2), count: columsNum) }

    
    var body: some View {
        
        NavigationStack{
            ScrollView {
                LazyVGrid(columns: columns, spacing: 2){
                    ForEach(groups){
                        group in GroupCardView(group: group)
                    }
                }
//                .padding()
            }
            .navigationTitle("グループ一覧")
        }
    }
}

//アルバム一覧画面
struct GroupCardView: View{
    let group: GroupData
    
    var body: some View{
        VStack(alignment: .leading, spacing: 2){
//            窓絵エリア(まずはSF Symbolsで仮表示)
            ZStack{
                RoundedRectangle(cornerRadius: 12).fill(.gray.opacity(0.15))
                
                Image(systemName: group.coverImageName).font(.system(size: 36))
                //           グループ名と枚数
                Text(group.name).font(.headline).lineLimit(1)
                Text("\(group.photoCount)枚").font(.caption).foregroundStyle(.secondary)
            }
//            アスペクト比1:1に設定
            .aspectRatio(1, contentMode: .fit)
//            影の設定。要らないと感じたらオミット
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(.background)
                    .shadow(color: .black.opacity(0.06), radius: 6, x: 0, y: 2)
            )
        }
    }
}

// 画像一覧画面
struct GroupPhotoPlaceholderView: View{
    let group: GroupData
    
    var body: some View{
        VStack(spacing: 12){
            
        }
    }
}

// 学習メモ：以下がビューの基本の形
//struct Hoge: View{
//    var body: some View{
//        
//    }
//}

#Preview {
    ContentView().preferredColorScheme(.dark).frame(width: 393, height: 852)
}

#Playground {
    _ = 1 + 2
}

import Foundation
import SwiftUI

struct FireKeepersEntryScreen: View {
    @StateObject private var loader: FireKeepersWebLoader

    init(loader: FireKeepersWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            FireKeepersWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                FireKeepersProgressIndicator(value: percent)
            case .failure(let err):
                FireKeepersErrorIndicator(err: err)  // err теперь String
            case .noConnection:
                FireKeepersOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct FireKeepersProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            FireKeepersLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct FireKeepersErrorIndicator: View {
    let err: String  // было Error, стало String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct FireKeepersOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}

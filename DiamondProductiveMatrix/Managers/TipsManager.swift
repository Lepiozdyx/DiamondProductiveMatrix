import Foundation

final class TipsManager {
    private let tips: [Tip]
    
    init() {
        guard let url = Bundle.main.url(forResource: "tips", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let loadedTips = try? JSONDecoder().decode([Tip].self, from: data) else {
            tips = []
            return
        }
        tips = loadedTips
    }
    
    func getTip(for seed: Int) -> Tip? {
        guard !tips.isEmpty else { return nil }
        let index = abs(seed) % tips.count
        return tips[index]
    }
}


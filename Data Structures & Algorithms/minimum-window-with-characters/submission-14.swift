class Solution {
    func minWindow(_ s: String, _ t: String) -> String {
        let s = Array(s)
        let n = s.count
        var dictT = [Character: Int]()
        var dict = [Character: Int]()          // 1. outside the loop
        var idx = (0, 0)
        var len = Int.max
        var l = 0
        var have = 0

        for char in t {
            dictT[char, default: 0] += 1
        }
        let need = dictT.count

        for r in 0..<n {
            dict[s[r], default: 0] += 1

            if let count = dictT[s[r]], dict[s[r]]! == count {   // 2. if, not while
                have += 1
            }

            while have == need {               // 3. while, not if
                if r - l + 1 < len {
                    idx = (l, r)
                    len = r - l + 1
                }

                dict[s[l]]! -= 1
                if let count = dictT[s[l]], dict[s[l]]! < count {
                    have -= 1
                }
                l += 1                         // 4. move l last
            }
        }

        return len == Int.max ? "" : String(s[idx.0...idx.1])
    }
}
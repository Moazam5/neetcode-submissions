class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {
        var map1: [Character: Int] = [:]
        var map2: [Character: Int] = [:]

        for char in s { 
            map1[char, default: 0] += 1
        }
        for char in t { 
            map2[char, default: 0] += 1
        }
        return map1 == map2
    }
}

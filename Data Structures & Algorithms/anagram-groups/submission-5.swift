class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        var anagrams = [[Int]: [String]]()

        for str in strs { 
            var key = Array(repeating: 0, count: 26)
            for char in str { 
                key[Int(char.asciiValue!) - 97] += 1
            }
            anagrams[key, default: []].append(str)
        }

        return Array(anagrams.values)
    }
}

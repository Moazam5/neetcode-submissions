class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {
        guard s.count == t.count else { 
            return false 
        }
        var count = Array(repeating: 0, count: 26)
        var s = Array(s)
        var t = Array(t)

        for i in 0..<s.count { 
            count[Int(s[i].asciiValue!) - 97] += 1
            count[Int(t[i].asciiValue!) - 97] -= 1
        }

        for val in count { if val != 0 { return false } }  
        return true 
    }
}

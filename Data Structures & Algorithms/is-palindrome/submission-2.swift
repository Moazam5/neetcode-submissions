class Solution {
    func isPalindrome(_ s: String) -> Bool {
        let n = s.count
        var l = 0
        var r = n - 1
        let s = Array(s)
        while l < r { 
            while l < r && !isAlphaNum(s[l]) {
                l += 1
            }
            while r > l && !isAlphaNum(s[r]) {
                r -= 1
            }
            if s[l].lowercased() != s[r].lowercased() {
                return false 
            }
            l += 1
            r -= 1
        }

        return true
    }
    private func isAlphaNum(_ c: Character) -> Bool {
        return c.isLetter || c.isNumber
    }
}

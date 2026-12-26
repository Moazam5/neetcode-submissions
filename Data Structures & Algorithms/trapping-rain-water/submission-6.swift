class Solution {
    func trap(_ height: [Int]) -> Int {
        let n = height.count
        var prefix = Array(repeating: 0, count: n)
        var suffix = Array(repeating: 0, count: n)
        prefix[0] = height[0]    
        for i in 1..<n { 
            prefix[i] = max(prefix[i - 1], height[i])
        }
        suffix[n - 1] = height[n - 1]
        for i in stride(from: n - 2, through: 0, by: -1) { 
            suffix[i] = max(suffix[i + 1], height[i])
        }
        var res = 0
        for i in 0..<n { 
            res += min(suffix[i], prefix[i]) - height[i]
        }
        return res
    }
}

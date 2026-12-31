class Solution {
    // Brute Force
    func characterReplacement(_ s: String, _ k: Int) -> Int {
        let arr = Array(s)
        let n = arr.count
        var res = 0
        var counts = [Character: Int]()
        var l = 0 
        for r in 0..<n {
            counts[arr[r], default: 0] += 1
            while (r - l + 1) - counts.values.max()! > k {
                counts[arr[l]]! -= 1
                l += 1
            }
            res = max(res, (r - l + 1))
        }
        return res
    }
}
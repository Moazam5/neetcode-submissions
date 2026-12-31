class Solution {
    func maxSlidingWindow(_ nums: [Int], _ k: Int) -> [Int] {
        var res = [Int]()
        var dq = [Int]()
        var l = 0 
        
        for r in 0..<nums.count {
            let num = nums[r]
            while !dq.isEmpty, num > nums[dq.last!] {
                dq.removeLast()
            }

            dq.append(r)

            if l > dq.first! {
                dq.removeFirst()
            }
            if (r + 1) >= k {
                res.append(nums[dq.first!])
                l += 1
            }

        }

        return res
    }
}

class Solution {
    func findDuplicate(_ nums: [Int]) -> Int {
        var slow = nums[0]
        var fast = nums[0]

        while true {
            // Phase 1: find where they meet
            slow = nums[slow]
            fast = nums[nums[fast]]

            if slow == fast {
                // Phase 2: walk to the start of the cycle
                var trav = nums[0]
                while trav != slow {
                    trav = nums[trav]
                    slow = nums[slow]
                }
                return trav
            }
        }
    }
}

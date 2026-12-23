/**
 * Definition for singly-linked list.
 * class ListNode {
 *     var val: Int
 *     var next: ListNode?
 *     init(_ val: Int) {
 *         self.val = val
 *         self.next = nil
 *     }
 * }
 */

class Solution {
    func addTwoNumbers(_ l1: ListNode?, _ l2: ListNode?) -> ListNode? {
        var l1 = l1, l2 = l2
        var dummy = ListNode(0)
        var res = dummy 
        var rem = 0
        while l1 != nil || l2 != nil || rem != 0 { 
            let v1 = l1?.val ?? 0 
            let v2 = l2?.val ?? 0
            
            let curr = v1 + v2 + rem
            res.next = ListNode(curr % 10)
            rem = curr / 10
           
            res = res.next!
            l1 = l1?.next
            l2 = l2?.next
        }
        // res.next = l1 == nil ? l2 : l1
        return dummy.next
    }
}

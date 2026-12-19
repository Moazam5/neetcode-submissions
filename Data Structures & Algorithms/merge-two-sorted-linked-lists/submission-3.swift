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
    func mergeTwoLists(_ list1: ListNode?, _ list2: ListNode?) -> ListNode? {
        let res = ListNode(0)
        var curr: ListNode? = res 
        var list1 = list1 
        var list2 = list2
        while let val1 = list1?.val, let val2 = list2?.val { 
            if val1 < val2 { 
                curr?.next = list1
                list1 = list1?.next
            } else { 
                curr?.next = list2
                list2 = list2?.next
            }
            curr = curr?.next
        }
        curr?.next = list1 == nil ? list2 : list1
        return res.next
    }
}

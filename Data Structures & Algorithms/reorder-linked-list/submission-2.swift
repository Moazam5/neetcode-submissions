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
    func reorderList(_ head: ListNode?) {
        var slow = head 
        var fast = head

        while fast != nil, fast?.next != nil { 
            fast = fast?.next?.next 
            slow = slow?.next
        }
        var mid = slow?.next
        slow?.next = nil 
        
        var prev: ListNode? = nil 
        while mid != nil {
            let temp = mid?.next
            mid?.next = prev
            prev = mid 
            mid = temp
        }

        var first = head
        mid = prev

        while mid != nil { 
            let tmp1 = first?.next
            let tmp2 = mid?.next
        
            first?.next = mid
            mid?.next = tmp1
            first = tmp1
            mid = tmp2
        }
        


    }
}

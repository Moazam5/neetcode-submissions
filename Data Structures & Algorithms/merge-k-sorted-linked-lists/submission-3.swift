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
    func mergeKLists(_ lists: [ListNode?]) -> ListNode? {
        guard !lists.isEmpty else {
            return nil 
        }

         guard lists.count > 1 else { return lists[0] } 

        let mid = lists.count / 2
        let left = mergeKLists(Array(lists[..<mid]))
        let right = mergeKLists(Array(lists[mid...]))
        return merge(left, right) ?? nil 
    }

    func merge(_ left: ListNode?, _ right: ListNode?) -> ListNode? {
        let dummy = ListNode(0)
        var (l1, l2) = (left, right)
        var head = dummy

        while let node1 = l1, let node2 = l2 {
            if node1.val < node2.val {
                head.next = node1
                l1 = node1.next
            } else {
                head.next = node2 
                l2 = node2.next
            }
            head = head.next!
        }

        head.next = l1 ?? l2 
        return dummy.next
    }
}

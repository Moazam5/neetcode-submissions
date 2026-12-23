/*
// Definition for a Node.
class Node {
    var val: Int
    var next: Node?
    var random: Node?
    init(_ val: Int) {
        self.val = val
        self.next = nil
        self.random = nil
    }
}
*/

class Solution {
       func copyRandomList(_ head: Node?) -> Node? {
        guard let head else { return nil }
        var oldToNew = [Node: Node]()

        // Pass 1: make the copies
        var trav: Node? = head
        while let t = trav {
            oldToNew[t] = Node(t.val)
            trav = t.next
        }

        // Pass 2: connect them
        trav = head
        while let t = trav {
            let copy = oldToNew[t]
            if let next = t.next { copy?.next = oldToNew[next] }
            if let random = t.random { copy?.random = oldToNew[random] }
            trav = t.next
        }
        return oldToNew[head]
    }
}

class Solution {
    func largestRectangleArea(_ heights: [Int]) -> Int {
        var res = 0 
        var stack = [(height: Int, index: Int)]()

        for (i, h) in heights.enumerated() { 
            var start = i
            while !stack.isEmpty, stack.last!.height > h { 
                let (height, index) = stack.removeLast()
                res = max(res, height * (i - index))
                start = index
            }
            stack.append((h, start))
        }

        for (h, i) in stack {
            res = max(res, h * (heights.count - i))
        }
        return res
    }
}

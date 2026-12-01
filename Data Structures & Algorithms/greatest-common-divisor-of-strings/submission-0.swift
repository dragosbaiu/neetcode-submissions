class Solution {
    func gcdOfStrings(_ str1: String, _ str2: String) -> String {
        func gcd(_ a: Int, _ b: Int) -> Int {
            return b == 0 ? a : gcd(b, a % b)
        }
        let g = gcd(str1.count, str2.count)
        let s1 = Array(str1)
        let s2 = Array(str2)

        for i in 0..<s1.count {
            if s1[i] != s1[i % g] {
                return ""
            }
        }

        for i in 0..<s2.count {
            if s2[i] != s1[i % g] {
                return ""
            }
        }

        return String(s1[0..<g])
    }
}
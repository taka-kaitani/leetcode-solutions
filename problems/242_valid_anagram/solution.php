<?php
/**
 * 242. Valid Anagram
 * https://leetcode.com/problems/valid-anagram/
 *
 * Time:  O(n)
 * Space: O(1)
 */
class Solution {

    /**
     * @param string $s
     * @param string $t
     * @return boolean
     */
    function isAnagram($s, $t) {
        $n = strlen($s);
        if ($n !== strlen($t)) {
            return false;
        }

        // $s, $t は lowercase alphabet のみ
        $freqS = array_fill(0, 26, 0);
        $freqT = array_fill(0, 26, 0);

        $codeA = ord('a');
        for ($i = 0; $i < $n; $i++) {
            $freqS[ord($s[$i]) - $codeA]++;
            $freqT[ord($t[$i]) - $codeA]++;
        }

        return $freqS === $freqT;
    }
}


<?php
/**
 * 49. Group Anagrams
 * https://leetcode.com/problems/group-anagrams/
 *
 * Time:  O(n·klogk)
 * Space: O(n·k)
 */
class Solution {

    /**
     * @param string[] $strs
     * @return string[][]
     */
    function groupAnagrams($strs) {
        // str を sort してkey にする
        $groups = [];
        foreach ($strs as $s) {
            $chars = str_split($s);
            sort($chars);
            $key = implode('', $chars);
            $groups[$key][] = $s; // anagram を追加
        }

        return array_values($groups);
    }
}

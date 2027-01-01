<?php
/**
 * 1. Two Sum
 * https://leetcode.com/problems/two-sum/
 *
 * Time:  O(n)
 * Space: O(n)
 */
class Solution {

    /**
     * @param Integer[] $nums
     * @param Integer $target
     * @return Integer[]
     */
    function twoSum($nums, $target) {
        $map = [];

        foreach ($nums as $i => $num) {
            $diff = $target - $num;
            if (array_key_exists($diff, $map)) {
                return [$map[$diff], $i];
            }

            // 見つからなかったらmapに登録
            $map[$num] = $i;
        }

        return [];
    }
}

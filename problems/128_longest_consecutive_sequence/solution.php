<?php
/**
 * 128. Longest Consecutive Sequence
 * https://leetcode.com/problems/longest-consecutive-sequence/
 *
 * Time:  O(n)
 * Space: O(n)
 */
class Solution {

    /**
     * @param integer[] $nums
     * @return integer
     */
    function longestConsecutive($nums) {
        $hash = [];
        foreach ($nums as $i => $num) {
            $hash[$num] = true; // $num は重複してても上書きして問題ない
        }

        // graph = [$num => [前の数字が存在するか, 次の数字のindex]]
        $max = 0;
        foreach ($hash as $num => $_) {
            if (isset($hash[$num - 1])) continue;

            $count = 1;
            while (isset($hash[$num + 1])) {
                $count++;
                $num++;
            }
            $max = max($max, $count);
        }

        return $max;
    }
}

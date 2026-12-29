class Solution:
    def containsDuplicate(self, nums: list[int]) -> bool:
        set_duplicate = set()
        for num in nums:
            if num in set_duplicate:
                return True
            else:
                set_duplicate.add(num)
        return False
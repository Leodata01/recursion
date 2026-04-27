module Recursive
  def self.merge_sort(array)
    return array if array.size <= 1 


    mid = array.size / 2 
    left = array.take mid 
    right = array.drop mid 

    left_sorted = merge_sort(left)
    right_sorted= merge_sort(right)
    # merge
    # compare one by one adding the smaller value to merge_sorted array 
    merged_sorted = []
    until merged_sorted.size == array.size do 
      if left_sorted[0].nil? 
        merged_sorted += right_sorted
        break
      elsif right_sorted[0].nil? 
        merged_sorted += left_sorted
        break
      end
      half = left_sorted[0] < right_sorted[0] ? left_sorted : right_sorted
      merged_sorted << half.shift
    end 
    merged_sorted
  end
end

p Recursive.merge_sort([1,2,3])
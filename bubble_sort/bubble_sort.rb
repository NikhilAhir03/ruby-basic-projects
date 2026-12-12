# frozen_string_literal: true

# Sorts an array with bubble sort and returns a new sorted array.
# Each pass moves the largest remaining value to the end, and the loop stops
# early as soon as a pass makes no swaps.
def bubble_sort(array)
  sorted = array.dup
  unsorted_end = sorted.length - 1

  loop do
    swapped = false
    (0...unsorted_end).each do |index|
      next unless sorted[index] > sorted[index + 1]

      sorted[index], sorted[index + 1] = sorted[index + 1], sorted[index]
      swapped = true
    end
    unsorted_end -= 1
    break unless swapped
  end

  sorted
end

p bubble_sort([4, 3, 78, 2, 0, 2]) if $PROGRAM_NAME == __FILE__

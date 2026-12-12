# Bubble Sort

`bubble_sort(array)` returns a sorted copy of `array` using bubble sort.

```ruby
bubble_sort([4, 3, 78, 2, 0, 2])
# => [0, 2, 2, 3, 4, 78]
```

On each pass, neighbouring values that are in the wrong order swap places, so the largest
value "bubbles" to the end. The next pass can stop one place earlier, and sorting stops as
soon as a pass makes no swaps. The original array is not changed.

Run the example with `ruby bubble_sort/bubble_sort.rb`. The tests are in
`spec/bubble_sort_spec.rb`.

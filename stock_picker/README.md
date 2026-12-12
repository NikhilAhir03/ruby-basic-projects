# Stock Picker

`stock_picker(prices)` takes an array of stock prices, one for each day, and returns the pair
of days `[buy, sell]` that gives the biggest profit. You have to buy before you sell.

```ruby
stock_picker([17, 3, 6, 9, 15, 8, 6, 1, 10])
# => [1, 4]  # buy at 3, sell at 15, profit 12
```

It goes through the prices once, remembering the cheapest day seen so far, so it runs in
linear time. If prices only fall, there is no profit to make and it returns `nil`.

Run the example with `ruby stock_picker/stock_picker.rb`. The tests are in
`spec/stock_picker_spec.rb`.

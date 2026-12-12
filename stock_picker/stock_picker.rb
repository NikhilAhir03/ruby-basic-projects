# frozen_string_literal: true

# Takes one price per day and returns the best day to buy and the best day to
# sell, as [buy_day, sell_day]. The buy day always comes before the sell day.
# Returns nil when there is no way to make a profit.
def stock_picker(prices)
  best = nil
  lowest_day = 0

  prices.each_with_index do |price, day|
    lowest_day = day if price < prices[lowest_day]
    profit = price - prices[lowest_day]
    best = [lowest_day, day, profit] if profit.positive? && (best.nil? || profit > best[2])
  end

  best&.first(2)
end

p stock_picker([17, 3, 6, 9, 15, 8, 6, 1, 10]) if $PROGRAM_NAME == __FILE__

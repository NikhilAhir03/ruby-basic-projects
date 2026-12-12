# frozen_string_literal: true

require_relative '../stock_picker/stock_picker'

RSpec.describe '#stock_picker' do
  it 'solves the example from the assignment' do
    expect(stock_picker([17, 3, 6, 9, 15, 8, 6, 1, 10])).to eq([1, 4])
  end

  it 'does not sell before buying when the lowest price is on the first day' do
    expect(stock_picker([1, 5, 3, 8])).to eq([0, 3])
  end

  it 'ignores a low price at the end that has no later day to sell on' do
    expect(stock_picker([4, 9, 2, 6, 1])).to eq([0, 1])
  end

  it 'returns nil when prices only fall' do
    expect(stock_picker([9, 7, 4, 1])).to be_nil
  end
end

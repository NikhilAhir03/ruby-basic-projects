# frozen_string_literal: true

require_relative '../bubble_sort/bubble_sort'

RSpec.describe '#bubble_sort' do
  it 'sorts the example from the assignment' do
    expect(bubble_sort([4, 3, 78, 2, 0, 2])).to eq([0, 2, 2, 3, 4, 78])
  end

  it 'handles an empty array and a single value' do
    expect(bubble_sort([])).to eq([])
    expect(bubble_sort([7])).to eq([7])
  end

  it 'sorts an array that is in reverse order' do
    expect(bubble_sort([5, 4, 3, 2, 1])).to eq([1, 2, 3, 4, 5])
  end

  it 'does not change the original array' do
    original = [3, 1, 2]
    bubble_sort(original)
    expect(original).to eq([3, 1, 2])
  end
end

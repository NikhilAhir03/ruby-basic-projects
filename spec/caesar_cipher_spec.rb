# frozen_string_literal: true

require_relative '../caesar_cipher/caesar_cipher'

RSpec.describe '#caesar_cipher' do
  it 'shifts the example from the assignment' do
    expect(caesar_cipher('What a string!', 5)).to eq('Bmfy f xywnsl!')
  end

  it 'wraps from z back to a' do
    expect(caesar_cipher('xyz', 3)).to eq('abc')
  end

  it 'keeps upper and lower case' do
    expect(caesar_cipher('Hello World', 1)).to eq('Ifmmp Xpsme')
  end

  it 'leaves punctuation, digits and spaces alone' do
    expect(caesar_cipher('a1, b2!', 2)).to eq('c1, d2!')
  end

  it 'decodes with a negative shift' do
    expect(caesar_cipher('Bmfy f xywnsl!', -5)).to eq('What a string!')
  end

  it 'handles shifts larger than the alphabet' do
    expect(caesar_cipher('abc', 27)).to eq('bcd')
  end
end

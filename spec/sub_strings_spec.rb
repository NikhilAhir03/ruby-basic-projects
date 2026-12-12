# frozen_string_literal: true

require_relative '../sub_strings/sub_strings'

RSpec.describe '#substrings' do
  let(:dictionary) { %w[below down go going horn how howdy it i low own part partner sit] }

  it 'finds words inside a single word' do
    expect(substrings('below', dictionary)).to eq('below' => 1, 'low' => 1)
  end

  it 'counts every match in a sentence, ignoring case' do
    result = substrings("Howdy partner, sit down! How's it going?", dictionary)
    expect(result).to eq(
      'down' => 1, 'go' => 1, 'going' => 1, 'how' => 2, 'howdy' => 1, 'it' => 2,
      'i' => 3, 'own' => 1, 'part' => 1, 'partner' => 1, 'sit' => 1
    )
  end

  it 'returns an empty hash when nothing matches' do
    expect(substrings('xyz', dictionary)).to eq({})
  end
end

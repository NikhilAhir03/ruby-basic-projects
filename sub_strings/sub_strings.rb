# frozen_string_literal: true

# Counts how many times each dictionary word appears inside the text,
# ignoring case. Words that never appear are left out of the result.
def substrings(text, dictionary)
  lowered = text.downcase
  dictionary.each_with_object({}) do |word, counts|
    found = lowered.scan(word.downcase).length
    counts[word] = found if found.positive?
  end
end

if $PROGRAM_NAME == __FILE__
  dictionary = %w[below down go going horn how howdy it i low own part partner sit]
  p substrings('below', dictionary)
  p substrings("Howdy partner, sit down! How's it going?", dictionary)
end

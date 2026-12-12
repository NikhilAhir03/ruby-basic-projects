# frozen_string_literal: true

# Shifts every letter in a string by a number of places, wrapping from z back
# to a and keeping the case of each letter. Other characters stay the same.
def caesar_cipher(text, shift)
  text.chars.map { |char| shift_char(char, shift) }.join
end

def shift_char(char, shift)
  return char unless char.match?(/[a-zA-Z]/)

  base = char.match?(/[a-z]/) ? 'a'.ord : 'A'.ord
  (((char.ord - base + shift) % 26) + base).chr
end

if $PROGRAM_NAME == __FILE__
  print 'Text to encode: '
  text = gets.chomp
  print 'Shift: '
  shift = gets.to_i
  puts caesar_cipher(text, shift)
end

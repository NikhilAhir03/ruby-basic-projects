# Sub Strings

`substrings(text, dictionary)` returns a hash of every dictionary word found inside `text`
and how many times it was found. Matching ignores case.

```ruby
dictionary = %w[below down go going horn how howdy it i low own part partner sit]

substrings('below', dictionary)
# => { "below" => 1, "low" => 1 }

substrings("Howdy partner, sit down! How's it going?", dictionary)
# => { "down" => 1, "go" => 1, "going" => 1, "how" => 2, "howdy" => 1, "it" => 2,
#      "i" => 3, "own" => 1, "part" => 1, "partner" => 1, "sit" => 1 }
```

Run the examples with `ruby sub_strings/sub_strings.rb`. The tests are in
`spec/sub_strings_spec.rb`.

# Ruby Basic Projects

Four small Ruby programs from the Basic Ruby section of The Odin Project's Ruby course. Each
one lives in its own folder with a README, and all of them have RSpec tests in `spec/`.

| Project | What it does |
| --- | --- |
| [Caesar Cipher](caesar_cipher) | Shifts every letter of a message by a number of places |
| [Sub Strings](sub_strings) | Counts which dictionary words appear inside a piece of text |
| [Stock Picker](stock_picker) | Finds the best day to buy and the best day to sell a stock |
| [Bubble Sort](bubble_sort) | Sorts an array with bubble sort |

## Run it

You need Ruby 3.2 or newer.

```bash
bundle install
bundle exec rspec      # run the tests
bundle exec rubocop    # check the style
ruby caesar_cipher/caesar_cipher.rb
```

The tests and RuboCop also run on GitHub Actions after every push.

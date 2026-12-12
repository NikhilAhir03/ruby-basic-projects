# Caesar Cipher

`caesar_cipher(text, shift)` moves every letter of `text` by `shift` places in the alphabet.

```ruby
caesar_cipher('What a string!', 5)
# => "Bmfy f xywnsl!"
```

- Letters wrap around: `z` shifted by 1 becomes `a`.
- Upper and lower case are kept.
- Spaces, digits and punctuation are left alone.
- Negative shifts decode a message.

Run it interactively with `ruby caesar_cipher/caesar_cipher.rb`. The tests are in
`spec/caesar_cipher_spec.rb`.

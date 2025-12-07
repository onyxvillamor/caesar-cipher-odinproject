def caesar_cipher(text, shift)
  result = ""

  text.each_char do |char|
    if char =~ /[A-Z]/    
      base = "A".ord
      shifted = ((char.ord - base + shift) % 26) + base
      result += shifted.chr
    elsif char =~ /[a-z]/  
      base = "a".ord
      shifted = ((char.ord - base + shift) % 26) + base
      result += shifted.chr
    else
      result += char      
    end
  end

  result
end

# Example usage:
puts caesar_cipher("D E F", 3)       
puts caesar_cipher("Hello, World!", 5)

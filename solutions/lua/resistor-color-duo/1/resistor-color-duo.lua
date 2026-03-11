return {
  value = function(colors)
    local band_values = {
      black = 0, brown = 1, red = 2, orange = 3, yellow = 4,
      green = 5, blue = 6, violet = 7, grey = 8, white = 9
    }
    local first_color = colors[1]
    local second_color = colors[2]

    local first_digit = band_values[first_color]
    local second_digit = band_values[second_color]
    return (10*first_digit)+second_digit
  end
}

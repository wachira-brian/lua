return {
  decode = function(c1, c2, c3)
    local band_values = {
      black = 0, brown = 1, red = 2, orange = 3, yellow = 4,
      green = 5, blue = 6, violet = 7, grey = 8, white = 9
    }
    
    local d1 = band_values[c1]
    local d2 = band_values[c2]
    local mult = band_values[c3]
    
    local ohms = ((d1 * 10) + d2) * (10 ^ mult)
    local unit = "ohms"

    -- Check largest units first
    if ohms >= 1000000000 then
      ohms = ohms/1000000000
      unit = "gigaohms"
    elseif ohms >= 1000000 then
      ohms = ohms / 1000000
      unit = "megaohms"
    elseif ohms >= 1000 then
      ohms = ohms / 1000
      unit = "kiloohms"
    end
    
    return ohms, unit
  end
}

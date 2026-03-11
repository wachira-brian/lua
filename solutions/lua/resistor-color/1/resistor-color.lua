return {
  color_code = function(color)
  local band_value={
      {"black",0},
      {"brown",1},
      {"red",2},
      {"orange",3},
      {"yellow",4},
      {"green",5},
      {"blue",6},
      {"violet",7},
      {"grey",8},
      {"white",9}   
    }
    for i=1,#band_value do
        if band_value[i][1]== color then
          return band_value[i][2]
        end
    end
  end
}

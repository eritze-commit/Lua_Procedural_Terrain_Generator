
local array2 = {}
local Y_Value = 50
local X_Value = 240
local snumber = 3
local skin = {{"..","[]"},{" ","[]"},{" ","#"},{" ","@"},{" ","="},{" ","•"},{".","+"},{"~","|"},
  {":","÷"},{"A","_"},{" ","o"},{"_","^"}
}

local noise_param = {
  seed = os.time(),
  center_weight = 2,
  population = 100,
  passes = 7
}

math.randomseed(noise_param.seed)

function Noise_Generator()
  local noise_map2 = {}
  for y=1, Y_Value do
    noise_map2[y] = {}
    for x=1, X_Value do
      local rnd_nbr = math.random(200)
        noise_map2[y][x] = rnd_nbr
    end
  end
  return noise_map2
end
function Noise_gen_visualisez()
  local map2 = Noise_Generator() 
  for y, collum in ipairs(map2) do
    io.write(map2[y])
    for x, row in ipairs(collum) do
    io.write(map2[y][x])  
    end
  end
end
function NotPerlin_noise_mapper_avrager()
  local Map2 = Noise_Generator()
  local get_cur_cell = 0
  local sum = 0
  local multiply_rad = 0
  for i=1, noise_param.passes do
  for y, collum in ipairs(Map2) do
    for x, row in ipairs(collum) do
      local cur_cell = Map2[y][x]
      if Map2[y-1] and Map2[y-1][x] then
        get_cur_cell = Map2[y-1][x]
        sum = sum + get_cur_cell
        multiply_rad = multiply_rad + 1
      end
      if Map2[y+1] and Map2[y+1][x] then
        get_cur_cell = Map2[y+1][x]
        sum = sum + get_cur_cell 
        multiply_rad = multiply_rad + 1
      end
      if Map2[y][x-1] then
        get_cur_cell = Map2[y][x-1]
        sum = sum + get_cur_cell
        multiply_rad = multiply_rad + 1
      end
      if Map2[y][x+1] then
        get_cur_cell = Map2[y][x+1]
        sum = sum + get_cur_cell
        multiply_rad = multiply_rad + 1
      end
      sum = sum + cur_cell*noise_param.center_weight
      Map2[y][x] = sum / ( multiply_rad+noise_param.center_weight)
      sum = 0
      multiply_rad = 0
    end
  end
  end
  return Map2
end

function Change_Grid_Size()
  array2 = {}
  for y=1, Y_Value do
    array2[y] = {}
    for x=1, X_Value do
      array2[y][x] = "e"
    end
  end
end

function draw_grid()
  for y, collum in ipairs(array2) do
    for x, row in ipairs(collum) do
      if type(array2[y][x]) == "string" then
      if array2[y][x] == "e" then
        io.write("..")
      else
        io.write("[]")
      end
      else
        if array2[y][x] <= noise_param.population then
          io.write(skin[snumber][2])
        else
        io.write(skin[snumber][1])
      end
      end
    end
    io.write("\n")
  end
end
function blank()
  
end
function xy_change(Value)
  io.write("- "..Value.." Value - ")
  local value = io.read()
  value = tonumber(value)
  if value == nil then
    print("invalid")
    value = 1
  end
  if Value == "X" then
    X_Value = value
  else 
    Y_Value = value
  end
  Change_Grid_Size()
end
function regen()
  array2 = {}
  array2 = NotPerlin_noise_mapper_avrager()
end
function rrgen()
 for i=1, 2  do
  array2 = {}
  array2 = NotPerlin_noise_mapper_avrager()
   draw_grid()
  --os.execute("sleep 0.05")
   draw_grid()
  -- os.execute("clear")
end
io.write("exit ?")
io.read()
end
function Param_Change(Value)
  io.write("- "..Value.." Value - ")
  local value = io.read()
  value = tonumber(value)
  if value == nil then
    print("invalid")
    value = 10
  end
  if Value == "seed" then
    if value == 0 then
      noise_param.seed = math.randomseed(math.random(1,9999999))
    else
      noise_param.seed = value
    end
  end
    if Value == "cw" then
      noise_param.center_weight = value
    elseif Value == "pass" then
      noise_param.passes = value
    elseif Value == "popu" then
      noise_param.population = value
    elseif Value == "skin" then
      if value <= #skin then
      snumber = value
      end
    end
end
function rst()
  os.execute("cls")
end
function write_to_file()
    local file = io.open("output.txt", "w")
    regen()
    for y,k in ipairs(array2) do 
        for x,d in ipairs(k) do
            if array2[y][x] <= noise_param.population then
                file:write(0)
            else 
                file:write(1)
            end
        end
        file:write("\r\n")
    end
    file:close()
     print(#array2, type(array2[1]))
    print("writing_to_file_finished") 
    io.read()
    
end


local Cmds = {
  y = function() xy_change("Y") end,
  x = function() xy_change("X") end,
  r = regen,
  rr = rrgen,
  cw = function() Param_Change("cw") end,
  seed = function() Param_Change("seed") end,
  popu = function() Param_Change("popu") end,
  pass = function() Param_Change("pass") end,
  skin = function() Param_Change("skin") end,
  rst = function()  rst() end,
  writetf = function() write_to_file() end,
  nbr = function() Noise_gen_visualisez() end,
}
Change_Grid_Size()
while true do
  print("___ Y - "..Y_Value..",X - "..X_Value.." _____________")
  print(",seed - "..noise_param.seed.."\n,Center Weight - "..noise_param.center_weight..
  "\n,population - "..noise_param.population.."\n,passes - "..noise_param.passes)
  print("______________")
  draw_grid()
  io.write("comands/y/x/r//cw/popu/seed/pass/skin/ :")
  local act = io.read()
  if Cmds[act] == nil then
    io.write("Invalid \n")
  else
    execute = Cmds[act]
    execute()
  end
  os.execute("cls")
end


  

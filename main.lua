function love.load()
  -- Runs once when the game starts.
  realX, realY = 100, 100
  gameX, gameY = 5, 5
  hasBeenMovingFor = 0
  moving = "no"
  sprDirection = 2 -- 1 = up, 2 = down, 3 is right 4 is left
  swordVisible = false;
  -- sprites/playerUp.png: 32×32
  playerSpr = { image = love.graphics.newImage("sprites/player.png"), quads = {}, fps = 1, time = 0 }
  playerSpr.image:setFilter("nearest", "nearest")
  for i = 0, 3 do
    playerSpr.quads[i + 1] = love.graphics.newQuad(i * 20, 0, 20, 20, playerSpr.image)
  end
  groundImg = love.graphics.newImage("sprites/grounds.png")
  groundImg:setFilter("nearest", "nearest")
  groundQuads = {}
  for i = 0, 3 do
    groundQuads[i + 1] = love.graphics.newQuad(i * 20, 0, 20, 20, groundImg)
  end

  -- sprites/sword.png: 6 frames of 30×20, 15 fps
  sword = { image = love.graphics.newImage("sprites/sword.png"), quads = {}, fps = 15, time = 0 }
  sword.image:setFilter("nearest", "nearest")
  for i = 0, 5 do
    sword.quads[i + 1] = love.graphics.newQuad(i * 30, 0, 30, 20, sword.image)
  end

  mapMt = {}
  mapMt[1] = {}
  mapMt[2] = {}
  mapMt[3] = {}
  mapMt[4] = {}
  mapMt[5] = {}
  mapMt[6] = {}
  mapMt[7] = {}
  mapMt[8] = {}
  mapMt[9] = {}
  mapMt[10] = {}
  mapMt[11] = {}
  mapMt[12] = {}
  mapMt[13] = {}
  mapMt[14] = {}
  mapMt[15] = {}
  mapMt[16] = {}
  mapMt[17] = {}
  mapMt[18] = {}
  mapMt[19] = {}
  mapMt[20] = {}
  mapMt[21] = {}
  mapMt[22] = {}
  mapMt[23] = {}
  mapMt[24] = {}
  mapMt[25] = {}
  mapMt[26] = {}
  mapMt[27] = {}
  mapMt[28] = {}
  mapMt[29] = {}
  mapMt[30] = {}
  mapMt[31] = {}
  mapMt[32] = {}
  mapMt[33] = {}
  mapMt[34] = {}
  mapMt[35] = {}
  mapMt[36] = {}
  mapMt[37] = {}
  mapMt[38] = {}
  mapMt[39] = {}
  mapMt[40] = {}
  mapMt[41] = {}
  mapMt[42] = {}
  mapMt[43] = {}
  mapMt[44] = {}
  mapMt[45] = {}
  mapMt[46] = {}
  mapMt[47] = {}
  mapMt[48] = {}
  mapMt[49] = {}
  mapMt[50] = {}

  for j = 1, 60 do
      mapMt[1][j] = 1
  end

  for i = 2, 50 do
      mapMt[i][1] = 1
  end

  for i = 2, 49 do
      for j = 2, 59 do
          mapMt[i][j] = 0
      end
  end

  for i = 2, 50 do
      mapMt[i][60] = 1
  end

  for j = 2, 59 do
      mapMt[50][j] = 1
  end

  groundTxt = {[1] = ground1, [2] = ground2, [3] = ground3, [4] = ground4}

  -- generate seed for variated textures like ground. doing this in draw will just make it flash
  rngMapMt = {}
  for i=1,50 do
    rngMapMt[i] = {}
    for j=1,60 do
      local rngGroundTxtIndx = math.random(4)
      rngMapMt[i][j] = rngGroundTxtIndx
    end
  end
end

local function approach(value, target, step)
  if value < target then return math.min(value + step, target) end
  return math.max(value - step, target)
end

function love.update(dt)
  -- Runs every frame. dt is the time since the last frame, in seconds.
  if moving ~= "no" then
    local tx, ty = gameX * 20, gameY * 20
    realX = approach(realX, tx, 60 * dt)
    realY = approach(realY, ty, 60 * dt)
    if realX == tx and realY == ty then moving = "no" end
  end
  local speed = 100
  if moving == "no" then
    if love.keyboard.isDown("left") then
      moving = "left"
      hasBeenMovingFor = 0
      gameX = gameX - 1
      sprDirection = 4
    elseif love.keyboard.isDown("right") then
      moving = "right"
      hasBeenMovingFor = 0
      gameX = gameX + 1
      sprDirection = 3
    elseif love.keyboard.isDown("up") then
      moving = "up"
      hasBeenMovingFor = 0
      gameY = gameY - 1
      sprDirection = 1
    elseif love.keyboard.isDown("down") then
      moving = "down"
      hasBeenMovingFor = 0
      gameY = gameY + 1
      sprDirection = 2
    elseif love.keyboard.isDown("a") and not swordVisible then
      -- in love.update(dt):
      sword.time = 0
      swordVisible = true;
    end
    if swordVisible then
      sword.time = sword.time + dt
      if sword.time * sword.fps >= #sword.quads then
        swordVisible = false
        sword.time = 0
      end
    end
  else
    swordVisible = false
    sword.time = 0
  end
end

function love.draw()
  --map
  local w, h = love.graphics.getDimensions()
  local firstCol = math.max(1, math.floor(realX / 20) + 1)
  local lastCol  = math.min(60, math.floor((realX + w) / 20) + 1)
  local firstRow = math.max(1, math.floor(realY / 20) + 1)
  local lastRow  = math.min(50, math.floor((realY + h) / 20) + 1)

  for row = firstRow, lastRow do
    for col = firstCol, lastCol do
      if mapMt[row][col] == 0 then
        love.graphics.draw(groundImg, groundQuads[rngMapMt[row][col]],
          (col - 1) * 20 - realX, (row - 1) * 20 - realY)
      end
    end
  end
  -- Runs every frame after update. Draw everything here.
  love.graphics.setColor(1, 1, 1)
  love.graphics.print("Use the arrow keys to move", 10, 10)
  love.graphics.draw(playerSpr.image, playerSpr.quads[sprDirection], 120, 80, 0, 1, 1)

  if swordVisible then
    local frame = math.floor(sword.time * sword.fps) + 1

    -- centre of the player sprite
    local px, py = 130, 90
    local dist = 18 -- how far the sword sits from the player's centre

    local swordX, swordY, angle
    if sprDirection == 1 then      -- up
      swordX, swordY, angle = px, py - dist, 0
    elseif sprDirection == 2 then  -- down
      swordX, swordY, angle = px, py + dist, math.pi
    elseif sprDirection == 3 then  -- right
      swordX, swordY, angle = px + dist, py, math.pi / 2
    else                           -- left
      swordX, swordY, angle = px - dist, py, -math.pi / 2
    end

    love.graphics.draw(sword.image, sword.quads[frame], swordX, swordY, angle, 1, 1, 15, 10)
  end
end

function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  end
end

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
  -- sprites/ground.png: 20×20
  ground = love.graphics.newImage("sprites/ground.png")
  ground:setFilter("nearest", "nearest") -- keeps the pixels sharp when the image is scaled

  -- sprites/sword.png: 6 frames of 30×20, 15 fps
  sword = { image = love.graphics.newImage("sprites/sword.png"), quads = {}, fps = 15, time = 0 }
  sword.image:setFilter("nearest", "nearest")
  for i = 0, 5 do
    sword.quads[i + 1] = love.graphics.newQuad(i * 30, 0, 30, 20, sword.image)
  end

  -- generate map
  mapMt = {}
  for i=1,50 do
    mapMt[i] = {}
    for j=1,60 do
      mapMt[i][j] = 0 -- lets say ground = 0
    end
  end

  textures = {[0] = ground}
end

function love.update(dt)
  -- Runs every frame. dt is the time since the last frame, in seconds.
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
    if hasBeenMovingFor == 20 then
      hasBeenMovingFor = 0
      moving = "no"
    end
    if moving == "up" then
      realY = realY - 1
      hasBeenMovingFor = hasBeenMovingFor + 1
    end
    if moving == "down" then
      realY = realY + 1
      hasBeenMovingFor = hasBeenMovingFor + 1
    end
    if moving == "left" then
      realX = realX - 1
      hasBeenMovingFor = hasBeenMovingFor + 1
    end
    if moving == "right" then
      realX = realX + 1
      hasBeenMovingFor = hasBeenMovingFor + 1
    end
  end
end

function love.draw()
  --map
  for row=1,50 do
    for cell=1,60 do
      love.graphics.draw(textures[mapMt[row][cell]], (cell - 1) * 20 - realX, (row - 1) * 20 - realY, 0, 1, 1)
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

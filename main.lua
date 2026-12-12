function love.load()
    stage = 1
    love.graphics.setDefaultFilter("nearest", "nearest")
    playerWhole = love.graphics.newImage("assets/Sprite-0002.png")
    playerFrames = {}
    frame_width = 100
    local frame_height = 40
    local playerWholeHeight = playerWhole:getHeight()
    local playerWholeWidth = playerWhole:getWidth()
    
    for i=0,5 do
        table.insert(playerFrames, love.graphics.newQuad(i*frame_width, 0, frame_width, frame_height, playerWholeWidth, playerWholeHeight))
    end

    playerNumFrame = 1

    playerX = 200
    playerY = 400
    playerSpeed = 100
    playerSpeedD = 100
    playerSpeedBoost = 250
    playerScale = 3

    introWhole = love.graphics.newImage("assets/Sprite-0001.png")
    introFrames = {}
    local introWidth = 384
    local introWholeHeight = introWhole:getHeight()
    local introWholeWidth = introWhole:getWidth()
    introTick = love.audio.newSource("assets/tiktok.mp3", "stream")

    for i=0,42 do
        table.insert(introFrames, love.graphics.newQuad(i*introWidth, 0, introWidth,introWholeHeight,introWholeWidth,introWholeHeight))
    end
    introNumFrame = 1
    introSpeed = 1
    introScaleY = (love.graphics.getHeight()/introWholeHeight)
    introScaleX = (love.graphics.getWidth()/introWidth)
end

function love.update(dt)

    -- Stage 1, intro --
    if stage == 1 then
        introNumFrame = introNumFrame+(dt*introSpeed)
        if introNumFrame < 7 then
            introTick:play()
        end
        if introNumFrame >= 43 then
            introNumFrame = 1
            stage = 2
        end
        if introNumFrame > 7 then
            introSpeed = 10
        end
    end
    -- Stage 1 end --
    -- Stage 2, done w/ intro --  
    if stage == 2 then
        
    if love.keyboard.isDown("d") or love.keyboard.isDown("a") then
        playerNumFrame=playerNumFrame+(dt*10*(math.ceil(playerSpeed/50))/2)
        if playerNumFrame >= 6 then
            playerNumFrame = 1
        end




        if love.keyboard.isDown("d") then
            playerX = playerX + playerSpeed*dt
        elseif love.keyboard.isDown("a") then
            playerX = playerX - playerSpeed*dt
        end

        if love.keyboard.isDown("space") then
            playerSpeed = playerSpeedBoost
        else
            playerSpeed = playerSpeedD
        end
    end

    if (playerX+(frame_width*playerScale)) >= love.graphics.getWidth() then
        playerX = (love.graphics.getWidth()-(frame_width*playerScale))
    elseif playerX < 0 then
        playerX = 0
    end


    end
    -- Stage 2 end--
end

function love.draw()
    love.graphics.draw(playerWhole, playerFrames[math.floor(playerNumFrame)], math.floor(playerX), math.floor(playerY), 0, playerScale, playerScale)

    if stage == 1 then
        love.graphics.draw(introWhole, introFrames[math.floor(introNumFrame)], 0, 0, 0, introScaleX, introScaleY)
    end
    
    
end


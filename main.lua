function love.load()
    stage = 1
    love.graphics.setDefaultFilter("nearest", "nearest")
    playerWhole = love.graphics.newImage("assets/Sprite-0002.png")
    playerFrames = {}
    frame_width = 100
    local frame_height = 40
    playerWholeHeight = playerWhole:getHeight()
    local playerWholeWidth = playerWhole:getWidth()
    
    for i=0,5 do
        table.insert(playerFrames, love.graphics.newQuad(i*frame_width, 0, frame_width, frame_height, playerWholeWidth, playerWholeHeight))
    end

    playerNumFrame = 1

    playerX = 200
    playerY = 350
    playerSpeed = 100
    playerSpeedD = 100
    playerSpeedBoost = 250
    playerScale = 3

    introWhole = love.graphics.newImage("assets/Sprite-0001-sheet.png")
    introFrames = {}
    local cols = 7
    local rows = 6

    local introWholeHeight = introWhole:getHeight()
    local introWholeWidth = introWhole:getWidth()
    local introHeight = introWholeHeight/rows
    local introWidth = introWholeWidth/cols
    bgMusic = love.audio.newSource("assets/tiktok.mp3", "static")
    --legit gotta speed one who cares about var naming --

    local col = 0
    local row = 0
    for i = 0, 41 do
        table.insert(introFrames, love.graphics.newQuad(col * introWidth,row * introHeight,introWidth,introHeight,introWholeWidth,introWholeHeight))

        col = col + 1
        if col >= cols then
            col = 0
            row = row + 1
        
    end
end

    introNumFrame = 1
    introSpeed = 1
    introScaleY = (love.graphics.getHeight()/introHeight)
    introScaleX = (love.graphics.getWidth()/introWidth)


    startScreenWhole = love.graphics.newImage("assets/Sprite-bg-0003.png")
    startScreenFrames = {}
    local startScreenWidth = 160
    local startScreenWholeHeight = startScreenWhole:getHeight()
    local startScreenWholeWidth = startScreenWhole:getWidth()
    for i=0,27  do
        table.insert(startScreenFrames, love.graphics.newQuad(i*startScreenWidth, 0, startScreenWidth, startScreenWholeHeight, startScreenWholeWidth, startScreenWholeHeight))
    end
    startScreenFrame = 1
    startScreenScaleX = (love.graphics.getHeight()/startScreenWholeHeight)
    startScreenScaleY = (love.graphics.getWidth()/startScreenWidth)
    startScreenTimer = 10
    s2LightingImage = love.graphics.newImage("assets/s2Lighting.png")
    s2LightingSFX = love.audio.newSource("assets/lighting.mp3", "static")

    startButton = love.graphics.newImage("assets/startButton.png")
    startButtonY = love.graphics.getHeight()
    startButtonX = 200
    startButtonScale1 = (2)
    -- actual game stuff :fear: :sob: --

    ballonWhole = love.graphics.newImage("assets/ballon.png")
    ballonFrames = {}
    ballonWidth = 37
    ballonWholeHeight = ballonWhole:getHeight()
    local ballonWholeWidth = ballonWhole:getWidth()
    for i=0,15 do
        table.insert(ballonFrames, love.graphics.newQuad(i*ballonWidth,0,ballonWidth,ballonWholeHeight,ballonWholeWidth, ballonWholeHeight))
    end
    ballonFrame = 1
    ballonY = 0
    ballonX = 0
    ballonTimer = 2
    ballonActive = false

    Diff = 1
    score = 0

    groundImg = love.graphics.newImage("assets/ground.png")

    counterWhole = love.graphics.newImage("assets/counter.png")
    counterFrames = {}
    counterWidth = 146
    counterWholeHeight = counterWhole:getHeight()
    local counterWholeWidth = counterWhole:getWidth()
    for i=0,10 do
        table.insert(counterFrames, love.graphics.newQuad(i*counterWidth,0,counterWidth,counterWholeHeight,counterWholeWidth,counterWholeHeight))
    end
    counterFrame = 1

    counterX=600
    counterY = 200
    debug = true
end

function love.update(dt)
    mouseX, mouseY = love.mouse.getPosition()
    -- Stage 1, intro --
    if stage == 1 then
        bgMusic:play()
        introNumFrame = introNumFrame+(dt*introSpeed)
        if introNumFrame >= 43 then
            introNumFrame = 1
            stage = 2
        end
        if introNumFrame > 7 then
            introSpeed = 10
        end

        if introNumFrame > 37 then
            introSpeed = 4
        end
        if love.keyboard.isDown("space") and debug then
            stage = 2
        end
    end
    -- Stage 1 end --

    -- Stage 2 Start --
    if stage == 2 then
        bgMusic:play()
        startScreenFrame = startScreenFrame+(dt*10)    
        if startScreenFrame >=28 then
            startScreenFrame = 1
        end


        startScreenTimer = startScreenTimer + (dt)
        
        if math.floor(startScreenTimer) == 11 and not(s2LightingLock) then
            s2LightingX = love.math.random(10,love.graphics.getWidth())
            s2Lighting = true
            s2LightingLock = true
            s2LightingSFX:play()
        elseif startScreenTimer >= 11.5 then
            s2Lighting = false
            startScreenTimer = 0
            s2LightingLock = false
        end

        if startButtonY > 250 then
            startButtonY = startButtonY - (dt*100)
        end

        if hoverCheck(mouseX,mouseY,startButtonY,startButtonX,2, startButton:getWidth(), startButton:getHeight()) or love.keyboard.isDown("space") then
            local addScale = .25
            startButtonScale2 = startButtonScale1 +addScale
            startButtonY2 = startButtonY -   (startButtonY*(addScale/8))
            startButtonX2 = startButtonX - (startButtonX*(addScale/2))

            if love.mouse.isDown(1) or (love.keyboard.isDown("space") and love.keyboard.isDown("w")) then
                stage = 3
                bgMusic:stop()
                s2LightingSFX:stop()
            end 
        else
            startButtonScale2 = startButtonScale1
            startButtonY2 = startButtonY
            startButtonX2 = startButtonX
        end
    end    
    -- Stage 2 End --

    -- Stage 3, done w/ start button area screen thing --  
    if stage == 3 then    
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

    if not(ballonActive) then
        ballonTimer = ballonTimer+dt
    end

    if math.floor(ballonTimer) >= 1 then
        ballonX = love.math.random(100,(love.graphics.getWidth()-ballonWidth-100))
        ballonActive = true
        ballonTimer = 0

        ballonSetPre = love.math.random(1,3)
        if ballonSetPre == 1 then
            ballonSet = 1
        else
            ballonSet = (ballonSetPre*4)+1
        end
    end

    if ballonActive then
        ballonY = ballonY+(55*dt)
        ballonFrame = ballonFrame+dt*2
        if ballonFrame >= (ballonSet+3) then
            ballonFrame = ballonSet
        end
        ballonX = ballonX-((love.math.random(-4,4)*dt)*((Diff^3)))

        if ballonY > love.graphics.getHeight() then
            ballonY = 0
            ballonActive = false
        end
    end

    if touchCheck(ballonX,ballonY,ballonWholeHeight,ballonWidth,playerX,playerY,playerWholeHeight,frame_width*3) then
        ballonActive = false
        score = score + (1*math.floor(Diff))
        ballonY = 0 
        ballonFrame = 1
    end

    if love.keyboard.isDown("w") and Diff < 11 then
        Diff = Diff+1*(dt*10)
    elseif love.keyboard.isDown("s") and Diff > 0 then
        Diff = Diff-1*(dt*10)
    end
    if Diff > 11 then
        Diff = 11
    elseif Diff < 1 then
        Diff = 1
    end
end
    -- Stage 3 end--
end

function love.draw()
    

    if stage == 1 then
        love.graphics.draw(introWhole, introFrames[math.floor(introNumFrame)], 0, 0, 0, introScaleX, introScaleY)
    end
    
    if stage == 2 then
        love.graphics.draw(startButton, startButtonX2, startButtonY2, 0,  startButtonScale2, startButtonScale2)
        if s2Lighting then
            love.graphics.draw(s2LightingImage,s2LightingX, 190,0, startScreenScaleX, (startScreenScaleX+.7))
        end
        love.graphics.draw(startScreenWhole, startScreenFrames[math.floor(startScreenFrame)], 0, 0,0, startScreenScaleX, startScreenScaleY)

    end
    
    if stage == 3 then
        
        love.graphics.setBackgroundColor((86/255),(140/255),(253/255))
        if ballonActive then 
            love.graphics.draw(ballonWhole,ballonFrames[math.floor(ballonFrame)],ballonX, ballonY, 0, 2, 2)
        end
        love.graphics.draw(groundImg,0,(love.graphics.getHeight()-(groundImg:getHeight()*startScreenScaleY)),0,startScreenScaleX, startScreenScaleY)
        love.graphics.draw(playerWhole, playerFrames[math.floor(playerNumFrame)], math.floor(playerX), math.floor(playerY), 0, playerScale, playerScale)
        love.graphics.print(score,100,500,0,2,2)
        
        love.graphics.draw(counterWhole,counterFrames[math.floor(Diff)],counterX, counterY, 0,1,1)
    end
end


function hoverCheck(mx,my,iy,ix,is,iw,ih)
    if mx >= ix and my <= iy+(ih*is) and mx <= ix+(iw*is) and my >= iy then
        return true
    else
        return false
    end
end

function touchCheck(x1,y1,h1,w1,x2,y2,h2,w2)
    if 
    x1 < x2 + w2 and
    x1 + w1 > x2 and
    y1 < y2 + h2 and
    y1 + h1 > y2
    then
        return true
    else return false end

    -- holy formatting omg what did I do 


end
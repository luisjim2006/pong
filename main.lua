function love.load()
    math.randomseed(os.time())
    love.window.setMode(1000, 600)

    font = {
        xxl = love.graphics.newFont(200),
        title = love.graphics.newFont(40),
        subt = love.graphics.newFont(30),
        text = love.graphics.newFont(15),
        longText = love.graphics.newFont(20)
    }

    gamestate = "menu"

    screen = {}
    screen.x, screen.y = love.graphics.getDimensions()

    player = {
        sizex = 20,
        sizey = 120
    }

    player1 = {
        x = 0,
        y = screen.y / 2 - player.sizey / 2,
        colr = 1,
        colg = 0,
        colb = 0,
        speed = 400,
        goals = 0
    }

    player2 = {
        x = screen.x - player.sizex,
        y = screen.y / 2 - player.sizey / 2,
        colr = 0,
        colg = 0,
        colb = 1,
        speed = 400,
        goals = 0
    }

    resetBall()
end

function love.update(dt)
    if gamestate == "menu" then
        resetBall()

        player1 = {
        x = 0,
        y = screen.y / 2 - player.sizey / 2,
        colr = 1,
        colg = 0,
        colb = 0,
        speed = 400,
        goals = 0
    }

    player2 = {
        x = screen.x - player.sizex,
        y = screen.y / 2 - player.sizey / 2,
        colr = 0,
        colg = 0,
        colb = 1,
        speed = 400,
        goals = 0
    }
    end

    if gamestate == "goal" then
        player1.y = screen.y / 2 - player.sizey / 2
        player1.colr = 1
        player1.colg = 1
        player1.colb = 1
        player1.speed = 400

        player2.y = screen.y / 2 - player.sizey / 2
        player2.colr = 1
        player2.colg = 1
        player2.colb = 1
        player2.speed = 400
    end

    if gamestate == "playing" then
        controlP1(dt)
        controlP2(dt)

        runP1(dt)
        runP2(dt)

        playerCollisions()

        walls()

        moveBall(dt)
        goals()
    end
end

function love.draw()
    if gamestate == "menu" then
        love.graphics.setColor(1, 1, 1)
        love.graphics.setFont(font.title)
        love.graphics.printf("Pong 2 players", 0, screen.y / 2, screen.x, "center")

        love.graphics.setFont(font.text)
        love.graphics.printf("Controles:\nP1. W/S - Arriba/Abajo   A - Sprint\nP2. Up/Down - Arriba/Abajo   Right - Sprint", 0, 0, screen.x, "left")

        love.graphics.setFont(font.longText)
        love.graphics.printf("Press [Enter] to play", 0, (screen.y / 2) + 60, screen.x, "center")
    end

    if gamestate == "pause" then
        love.graphics.setColor(1, 1, 1, 0.5)
        love.graphics.setFont(font.subt)
        love.graphics.printf("Game paused", 0, screen.y / 2, screen.x, "center")

        love.graphics.setFont(font.longText)
        love.graphics.printf("Press [Enter] to resume", 0, (screen.y / 2) + 60, screen.x, "center")

        love.graphics.setFont(font.text)
        love.graphics.printf("Controles:\nP1. W/S - Arriba/Abajo   A - Sprint\nP2. Up/Down - Arriba/Abajo   Right - Sprint\nEsc - Menu", 0, 0, screen.x, "left")
    end

    love.graphics.setColor(player1.colr, player1.colg, player1.colb)
    love.graphics.rectangle("fill", player1.x, player1.y, player.sizex, player.sizey)

    love.graphics.setColor(player2.colr, player2.colg, player2.colb)
    love.graphics.rectangle("fill", player2.x, player2.y, player.sizex, player.sizey)

    if gamestate == "playing" or gamestate == "pause" then
        love.graphics.setColor(1, 1, 1)
        love.graphics.circle("fill", ball.x, ball.y, ball.size)

        -- goles
        love.graphics.setFont(font.xxl)
        love.graphics.printf(player1.goals, 0, (screen.y / 2) - 100, screen.x / 2, "center")

        love.graphics.printf(player2.goals, screen.x / 2, (screen.y / 2) - 100, screen.x - 500, "center")
    end

    if gamestate == "goal" then
        love.graphics.setColor(1, 1, 1)
        love.graphics.setFont(font.longText)
        love.graphics.printf("[Enter] - Restart", 0, 20, screen.x, "center")

        love.graphics.setFont(font.xxl)
        love.graphics.printf(player1.goals, 0, (screen.y / 2) - 100, screen.x / 2, "center")

        love.graphics.printf(player2.goals, screen.x / 2, (screen.y / 2) - 100, screen.x - 500, "center")

        love.graphics.rectangle("fill", (screen.x / 2) - 2, 50, 4, screen.y - 100)

        love.graphics.setFont(font.longText)
        love.graphics.printf("[Esc] - Salir", 0, screen.y - 50, screen.x, "center")
    end

    if gamestate == "playing" then
        love.graphics.setFont(font.longText)
        love.graphics.setColor(1, 1, 1)
        love.graphics.printf("[Escape] - Pause", 0, 20, screen.x, "center")
        love.graphics.rectangle("fill", (screen.x / 2) - 2, 50, 4, screen.y - 100)
    end
end

function controlP1(dt)
    if love.keyboard.isDown("w") then
        player1.y = player1.y - player1.speed * dt
    end

    if love.keyboard.isDown("s") then
        player1.y = player1.y + player1.speed * dt
    end
end

function controlP2(dt)
    if love.keyboard.isDown("up") then
        player2.y = player2.y - player2.speed * dt
    end

    if love.keyboard.isDown("down") then
        player2.y = player2.y + player2.speed * dt
    end
end

function runP1(dt)
    if love.keyboard.isDown("a") then
        player1.speed = player1.speed + 400 * dt
        if player1.speed > 1000 then
            player1.speed = 1000
        end

        player1.colr = 0
        player1.colg = 0
        player1.colb = 1
    else
        player1.speed = player1.speed - 400 * dt
        if player1.speed < 400 then
            player1.speed = 400
        end

        player1.colr = player1.colr + 2 * dt
        player1.colg = player1.colg + 2 * dt
        player1.colb = player1.colb + 2 * dt
    end
end

function runP2(dt)
    if love.keyboard.isDown("right") then
        player2.speed = player2.speed + 400 * dt
        if player2.speed > 1000 then
            player2.speed = 1000
        end

        player2.colr = 1
        player2.colg = 0
        player2.colb = 0
    else
        player2.speed = player2.speed - 400 * dt
        if player2.speed < 400 then
            player2.speed = 400
        end

        player2.colr = player2.colr + 2 * dt
        player2.colg = player2.colg + 2 * dt
        player2.colb = player2.colb + 2 * dt
    end
end

function walls()
    if player1.y >= screen.y - player.sizey then
        player1.y = screen.y - player.sizey
    end
    if player1.y <= 0 then
        player1.y = 0
    end

    if player2.y >= screen.y - player.sizey then
        player2.y = screen.y - player.sizey
    end
    if player2.y <= 0 then
        player2.y = 0
    end
end

function moveBall(dt)
    ball.x = ball.x + ball.dx * dt
    ball.y = ball.y + ball.dy * dt

    if ball.y > screen.y - ball.size then
        ball.y = ball.y - ball.size
        ball.dy = - ball.dy
    end
    
    if ball.y < ball.size then
        ball.y = ball.y + ball.size
        ball.dy = - ball.dy
    end
end

function resetBall()
    ball = {
        x = screen.x / 2,
        y = screen.y / 2,
        dx = 300,
        dy = 300,
        size = 15
    }

    if love.math.random(1,2) == 1 then
        ball.dx = - ball.dx
    end

    if love.math.random(1,2) == 1 then
        ball.dy = - ball.dy
    end
end

function goals()
    if ball.x > screen.x + ball.size then
        player1.goals = player1.goals + 1
        resetBall()
        gamestate = "goal"
    end

    if ball.x < ball.size then
        player2.goals = player2.goals + 1
        resetBall()
        gamestate = "goal"
    end
end

function playerCollisions()
    if ball.x - ball.size < player1.x + player.sizex and
    ball.y + ball.size > player1.y and
    ball.y - ball.size < player1.y + player.sizey then
        ball.x = player1.x + player.sizex + ball.size

        ball.dx = - ball.dx * 1.1
        ball.dy = ball.dy * 1.05

    elseif ball.x + ball.size > player2.x and
    ball.y + ball.size > player2.y and
    ball.y - ball.size < player2.y + player.sizey then
        ball.x = player2.x - ball.size

        ball.dx = - ball.dx * 1.1
        ball.dy = ball.dy * 1.05
    end
end

function love.keypressed(key)
    if gamestate == "menu" and key == "return" then
        gamestate = "playing"
    elseif gamestate == "playing" and key == "escape" then
        gamestate = "pause"
    elseif gamestate == "pause" and key == "return" then
        gamestate = "playing"
    elseif gamestate == "pause" and key == "escape" then
        gamestate = "menu"
    elseif gamestate == "goal" and key == "return" then
        gamestate = "playing"
    elseif gamestate == "goal" and key == "escape" then
        gamestate = "menu"
    end
end

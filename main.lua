function love.load()
    print("Initialized, World!")
    ticker = 0
end

function love.update(dt)
    ticker = ticker + dt
end

function love.keypressed(key)
    --
end

function love.draw()
    love.graphics.print(os.time(), 400, 300)
end

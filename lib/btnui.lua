BTNUI = Object:extend()

function BTNUI:new()
    self.buttons = {}
end

function BTNUI:createButton(id, x, y, w, h, wake)
    self.buttons[id] = {
        x = x or 0,
        y = y or 0,
        width = w or 0,
        height = h or 0,
        wake = wake,
        hovered = false
    }
end

function BTNUI:editButton(id, x, y, w, h, wake)
        self.buttons[id] = {
            x = x or self.buttons[id].x,
            y = y or self.buttons[id].y,
            width = w or self.buttons[id].width,
            height = h or self.buttons[id].height,
            wake = wake or self.buttons[id].wake,
            hovered = self.buttons[id].hovered
        }
end

function BTNUI:refresh()
    for _, obj in pairs(self.buttons) do
        obj.x = 0
        obj.y = 0
        obj.width = 0
        obj.height = 0
        obj.wake = false
    end
end

function BTNUI:update(dt)
    mx, my = love.mouse.getPosition()

    for _, obj in pairs(self.buttons) do
        obj.hovered = false

        if mx >= obj.x and mx <= obj.x + obj.width and my >= obj.y and my <= obj.y + obj.height then
            obj.hovered = true
        end
    end
end

function BTNUI:isHovered(id)
    return self.buttons[id].hovered  
end

function BTNUI:draw()
    love.graphics.setColor(0, 1, 0)
    for id, obj in pairs(self.buttons) do
        if obj.wake then
            love.graphics.rectangle("line", obj.x, obj.y, obj.width, obj.height)
            love.graphics.print("ID: " .. id, obj.x, obj.y, 0, 0.16, 0.16)
            love.graphics.print("Hovered: " .. tostring(obj.hovered), obj.x, obj.y + obj.height/2, 0, 0.16, 0.16)
        end
    end
    love.graphics.setColor(1, 1, 1)
end
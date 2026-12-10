---@meta autoscroll

--- The autoscroll library is used to create flexible autoscrolling that can change in direction and speed.
---
--- *Note that autoscroll.lua is currently not fully compatible with splitscreen cameras.*
local autoscroll = {}

--- Returns if the section is currently being autoscrolled
---@param section number
---@return boolean
function autoscroll.isSectionScrolling(section) end

--- Locks the screen of the player of the given index to its current position. Use this function before initiating an autoscroll to prevent camera movement on the non-scrolling axis.
---@param playerIdx number?
function autoscroll.lockScreen(playerIdx) end



--- Starts an autoscroll down by the given speed. Optionally, the coordinate which the bottom edge of the camera needs to pass for the camera to stop scrolling, and the section which the autoscroll should be initiated in can be provided. By default, the autoscroll scrolls to the edge of the section as it is defined in the editor, and uses the first player's current section to initiate the scroll in.
---@param speed number
---@param bottomEdge number?
---@param section integer?
function autoscroll.scrollDown(speed, bottomEdge, section) end

--- Starts an autoscroll to the left by the given speed. Optionally, the coordinate which the left edge of the camera needs to pass for the camera to stop scrolling, and the section which the autoscroll should be initiated in can be provided. By default, the autoscroll scrolls to the edge of the section as it is defined in the editor, and uses the first player's current section to initiate the scroll in.
---@param speed number
---@param leftEdge number?
---@param section integer?
function autoscroll.scrollLeft(speed, leftEdge, section) end

--- Starts an autoscroll to the right by the given speed. Optionally, the coordinate which the right edge of the camera needs to pass for the camera to stop scrolling, and the section which the autoscroll should be initiated in can be provided. By default, the autoscroll scrolls to the edge of the section as it is defined in the editor, and uses the first player's current section to initiate the scroll in.
---@param speed number
---@param rightEdge number?
---@param section integer?
function autoscroll.scrollRight(speed, rightEdge, section) end

--- Starts an autoscroll towards a location defined by the leftEdge and bottomEdge, by a given speed. When the camera reaches the given coordinates, it will stop scrolling. Optionally, the section can be provided. By default, the autoscroll and uses the first player's current section to initiate the scroll in.
---@param leftEdge number
---@param bottomEdge number
---@param speed number?
---@param section integer?
function autoscroll.scrollTo(leftEdge, bottomEdge, speed, section) end

--- Starts an autoscroll towards a location defined by the camera's bounding box by the end of the scroll, by a given speed. When the camera reaches the given coordinates, it will stop scrolling. Optionally, the section can be provided. By default, the autoscroll and uses the first player's current section to initiate the scroll in.
---@param leftEdge number
---@param topEdge number
---@param rightEdge number
---@param bottomEdge number
---@param speed number?
---@param section integer?
function autoscroll.scrollToBox(leftEdge, topEdge, rightEdge, bottomEdge, speed, section) end

--- Starts an autoscroll upwards by the given speed. Optionally, the coordinate which the top edge of the camera needs to pass for the camera to stop scrolling, and the section which the autoscroll should be initiated in can be provided. By default, the autoscroll scrolls to the edge of the section as it is defined in the editor, and uses the first player's current section to initiate the scroll in.
---@param speed number
---@param topEdge number?
---@param section integer?
function autoscroll.scrollUp(speed, topEdge, section) end

--- Reverts a section's bounds to those defined in the editor originally. Defaults to the player section, and a speed of 0 (instant).
---@param section integer?
---@param speed number?
function autoscroll.unlockSection(section, speed) end

--- Locks the screen of the player of the given index to its current position. Use this function before initiating an autoscroll to prevent camera movement on the non-scrolling axis.
---@param playerIndex integer
function autoscroll.lockSection(playerIndex) end

--- Returns the position of the camera for the player of the given index.
---@param playerIndex integer
---@return number x
---@return number y
function autoscroll.getCameraXY(playerIndex) end




--- Internal event.
function autoscroll._onCameraDraw() end

--- Internal event.
function autoscroll._onLoop() end

--- Internal event.
function autoscroll.onInitAPI() end

return autoscroll

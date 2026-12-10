---@meta npcs.npcutils

--- As a module, npcutils needs to be loaded in order to be accessible in your level or episode. The npcutils file is in the scripts/npcs folder, thus, the path needs to be specified as such:
--- 
--- ```local npcutils = require("npcs/npcutils")```
--- 
--- Npcutils includes functions that streamline common actions required by custom NPCs, such as the ability for an NPC to face the closest player, be rendered at a different priority, or be hidden outright.
local npcutils = {}

--- Renders an NPC invisible for this frame. Best used at the end of an NPC's onDraw code.
---@param npcObject NPC
function npcutils.hideNPC(npcObject) end

--- Delays the advance of the NPC's animation by a frame.
---@param npcObject NPC
function npcutils.restoreAnimation(npcObject) end

--- Returns the player that's closest to the center of the passed NPC.
---@param npcObject NPC
---@return Player nearestPlayer
function npcutils.getNearestPlayer(npcObject) end

--- Set's the NPC's direction value based on the position of the player closest to the NPC's center.
---@param npcObject NPC
function npcutils.faceNearestPlayer(npcObject) end

---@class NU.TFBFArgs
---@field frames integer Total number of frames in the frame loop. Defaults to NPC.config[npc.id].frames.
---@field gap integer Number of frames after the frame loop that belong to one direction of the animation.
---@field offset integer Number of frames before the frame loop that belong to one direction of the animation. **To summarize: offset + frames + gap = total frames per facing direction in the framestyle.**

---@class NU.FBFArgs : NU.TFBFArgs
---@field frame number Current frame of the NPC to calculate. Defaults to the NPC's animationFrame field.
---@field direction DirectionType Current direction of the NPC to use for calculation. Defaults to vanilla direction.

--- Used for calculating an NPC's frame based on the properties of its current frame cycle.
---@param npcObject NPC
---@param args NU.FBFArgs?
function npcutils.getFrameByFramestyle(npcObject,args) end

--- Returns the total number of animation frames on the NPC based on advanced properties.
---@param npcObject NPC
---@param args NU.TFBFArgs?
function npcutils.getTotalFramesByFramestyle(npcObject,args) end

---@class NU.DrawArgs
---@field frame integer? The frame to render. Defaults to the NPC's animationFrame field.
---@field priority number? Render priroity to render to. Defaults to -45 or -15 depending on the NPC config's foreground setting, or -75 if the NPC is considered in a spawning state.
---@field width number? Width of the rendered area. Defaults to the config's gfxwidth setting.
---@field height number? Height of the rendered area. Defaults to the config's gfxheight setting.
---@field sourceX integer? Pixel offset from the left edge of the NPC spritesheet to start drawing.
---@field sourceY integer? Pixel offset from the top edge of the NPC's selected animation frame to start drawing.
---@field xOffset number? X-coordinate offset relative to the NPC coordinates. Defaults to the config's gfxoffsetx setting.
---@field yOffset number? Y-coordinate offset relative to the NPC coordinates. Defaults to the config's gfxoffsety setting.
---@field texture Texture|CaptureBuffer? The texture to draw. Defaults to the NPC's texture (Graphics.sprites.npc[id].img).
---@field frames integer? Defaults to the config's frames setting. Can be overridden here if the NPC should be considered to have a different number of frames per framestyle direction.
---@field opacity number? Opacity between 0 and 1.
---@field applyFrameStyle boolean? Defaults to true. If set to false, frame calculations based on the NPC's framestyle are skipped.


--- Draws the NPC to the scene according to the provided render arguments. If no arguments are specified, the NPC renders identically to how it usually would.
---@param npcObject NPC
---@param args NU.DrawArgs?
function npcutils.drawNPC(npcObject,args) end

--- Randomizes the NPC's facing direction.
---@param npcObject NPC
function npcutils.setRandomDirection(npcObject) end

--- Returns the NPC's gfxwidth. Falls back to the NPC's width if the gfxwidth property is 0.
---@param npcObject NPC
---@param ID integer?
---@return integer gfxwidth
function npcutils.gfxwidth(npcObject,ID) end

--- Returns the NPC's gfxheight. Falls back to the NPC's height if the gfxheight property is 0.
---@param npcObject NPC
---@param ID integer?
---@return integer gfxheight
function npcutils.gfxheight(npcObject,ID) end

--- Returns the NPC's frames, accounting for edge cases.
---@param npcObject NPC
---@param ID integer?
---@return integer frames
function npcutils.frames(npcObject,ID) end

--- Returns the NPC's framespeed, accounting for edge cases.
---@param npcObject NPC
---@param ID integer?
---@return integer framespeed
function npcutils.framespeed(npcObject,ID) end

--- Returns the NPC's framestyle, accounting for edge cases.
---@param npcObject NPC
---@param ID integer?
---@return integer framestyle
function npcutils.framestyle(npcObject,ID) end

--- Returns the speed values the NPC currently inherits from its layer, if the layer is not paused.
---@param npcObject NPC
---@return number xSpeed
---@return number ySpeed
function npcutils.getLayerSpeed(npcObject) end

--- Applies the NPC's layer's speeds to the NPC's coordinates directly, if the layer is not paused.
---@param npcObject NPC
function npcutils.applyLayerMovement(npcObject) end

--- Slows down and halts the NPC
---@param npcObject NPC
function npcutils.applyStationary(npcObject) end

--- Prevents an NPC from dying from being crushed.
---@param npcObject NPC
function npcutils.preventWallDeath(npcObject) end

return npcutils
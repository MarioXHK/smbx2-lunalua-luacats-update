---@meta blocks.blockutils

--- As a module, blockutils needs to be loaded in order to be accessible in your level or episode. The blockutils file is in the scripts/blocks folder, thus, the path needs to be specified as such:
--- 
--- ```local blockutils = require("blocks/blockutils")```
--- 
--- Blockutils includes functions that streamline common actions required by custom Blocks, such as whether they're onscreen, or which frame they should display.
local blockutils = {}

--- Returns whether the block's bounding box is within the visible area of the given camera.
---@param camera Camera
---@param x number
---@param y number
---@param width number
---@param height number
---@return boolean isOnScreen
function blockutils.visible(camera,x,y,width,height) end

--- Returns whether the block's bounding box is within the visible area of any camera, plus a buffer that defaults to 32 pixels.
---@param blockObject Block
---@param buffer number?
---@return boolean isOnScreen
function blockutils.isOnScreen(blockObject,buffer) end

--- Moves the block to the specified layer.
---@param blockObject Block
---@param layerName string
function blockutils.setLayer(blockObject,layerName) end

--- Adds the specified block IDs to the switch queue, causing blocks of the specified IDs to swap IDs the next time the queue is resolved.
---@param idA integer
---@param idB integer
function blockutils.queueSwitch(idA,idB) end

--- Switches the IDs registered to the switch queue and empties the queue. This action is automatically performed in onTickEnd.
function resolveSwitchQueue() end

--- Returns an estimate of the block's section by assuming the block exists in one of the player's sections.
---@param blockObject Block
---@return integer sectionIdx
function blockutils.getBlockSection(blockObject) end

--- Returns an estimate of the block's section. Blocks have no inherent "section" field, so this returns whichever section is closest. If multiple sections overlap, the lower index is preferred.
---@param blockObject Block
---@return integer sectionIdx
function blockutils.getClosestPlayerSection(blockObject) end

--- Returns true if the block is contained within any active section, up to a 32 pixel buffer.
---@param blockObject Block
---@return boolean isInActiveSection
function blockutils.isInActiveSection(blockObject) end

--- Returns true if the block isn't hidden by any method of block invisibility.
---@param blockObject Block
---@return boolean isVisible
function blockutils.hiddenFilter(blockObject) end

--- Spawns an NPC in the middle of the block's coordinates. The NPC ID is taken from the data._basegame.content field of the block, or the contentID field if the data field is not used. IDs between 1 and 99 are coins (1-99 spawned at a time), while IDs above 1000 are NPC IDs (npcID = contentID - 1000).
---@param blockObject Block
function blockutils.spawnNPC(blockObject) end

--- Removes the block with a puff animation and sound. This function invokes blockutils.spawnNPC().
---@param blockObject Block
function blockutils.puffRemove(blockObject) end

--- Causes a chain reaction of puffRemove-calls in orthogonal directions on a delay. Affects only IDs in the idFilter, whose data._basegame.timer variable is set to 0 upon activation. Ignores hidden blocks.
---@param blockObject Block
---@param idFilter table<integer>
function blockutils.kirbyDetonate(blockObject,idFilter) end

--- Causes a visible block to get hit if it is currently overlapping an explosion.
---@param blockObject Block
function blockutils.hitExplosion(blockObject) end

--- Causes a bomb explosion at the center of the block, removing the block in the process.
---@param blockObject Block
---@param explosionType number?
function blockutils.detonate(blockObject,explosionType) end

--- Zeroes out an ongoing bump animation.
---@param blockObject Block
function blockutils.zeroBump(blockObject) end

--- Performs a bump animation.
---@param blockObject Block
function blockutils.bump(blockObject) end

--- Performs a bump animation while Defines.levelFreeze is enabled.
---@param blockObject Block
function blockutils.bumpDuringTimeFreeze(blockObject) end

--- Sets the frame number of the Block ID's animation.
---@param id integer
---@param frame integer
function blockutils.setBlockFrame(id,frame) end

--- Returns the frame number of the Block ID's animation.
---@param id integer
---@return integer frame
function blockutils.setBlockFrame(id) end

--- Moves the contents of the contentID field into the data._basegame.content field, emptying the contentID field in the process.
---@param blockObject Block
function blockutils.storeContainedNPC(blockObject) end

--- Plays the specified sound if a block of the given ID is onscreen. Volume ranges from 0 to 1, defaulting to 1.
---@param id integer
---@param sound integer|string|Mix_Chunk
---@param volume number?
function blockutils.playSound(id,sound,volume) end

--- Returns a collider shaped around the block (not valid across multiple frames or calls).
---@param blockObject Block
---@param swell number?
---@return Collider
function blockutils.getHitbox(blockObject,swell) end

--- Performs a collision check between an NPC and all blocks that pass the filterFunction.
---@param blockObject Block
---@param filterFunction function?
---@return table
function blockutils.checkNPCCollisions(blockObject,filterFunction) end

--- Can not be used on the overworld. Renders all visible blocks to a capture buffer to be used as a mask.
---@param camera Camera
---@param useDistanceField boolean?
function blockutils.getMask(camera,useDistanceField) end

return blockutils
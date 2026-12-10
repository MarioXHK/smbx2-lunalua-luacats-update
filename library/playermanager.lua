---@meta playermanager

-- PlayerManager controls SMBX2-specific player character settings and utility.
local playerManager = {}

--- Overrides the character library for the specified SMBX2-specific character with the library provided.
---@param character CharacterType
---@param library any
function playerManager.overrideCharacterLib(character,library) end

--- Registers the graphic as an overridable graphic stored in a subfolder named after the character it is registered to.
---@param character CharacterType
---@param identifier string
---@param filename string
---@return string identifier
function playerManager.registerGraphic(character,identifier,filename) end

--- Returns a graphic registered to the character by its identifier.
---@param character CharacterType
---@param identifier string
---@return Texture graphic
function playerManager.getGraphic(character,identifier) end

--- Registers the sound effect as an overridable sound stored in a "sound/character/" subfolder.
---@param character CharacterType
---@param identifier string
---@param filename string
---@return string identifier
function playerManager.registerSound(character,identifier,filename) end

--- Returns a sound registered to the character by its identifier.
---@param character CharacterType
---@param identifier string
---@return Mix_Chunk sound
function playerManager.getSound(character,identifier) end

--- Registers a collider to the player. playerIndex relates to multiplayer: Index 1 is player 1, Index 2 is player 2, etc (for supermario128 cheat there can be up to 128). Colliders registered via this method have a special "active" boolean field.
---@param character CharacterType
---@param playerIndex integer
---@param identifier string
---@param collider Collider
---@return Collider collider
function playerManager.registerCollider(character,playerIndex,identifier,collider) end

--- The same as player:getCollider. Returns an active registered collider of the given name for the specified player index and character. nil if none are found.
---@param character CharacterType
---@param playerIndex integer
---@param identifier string
---@return Collider collider
function playerManager.getCollider(character,playerIndex,identifier) end

--- Returns a list of all characters with fields name (name of the character), switchBlock (id of the switch block), filterBlock (id of the block that is passthrough when that character), base (id of the base character), deathEffect (id of the death effect).
---@return table characterInfo
function playerManager.getCharacters() end

--- Gets the specified character's name.
---@param character CharacterType
---@return string name
function playerManager.getName(character) end

--- Gets the specified character's base character id.
---@param character CharacterType
---@return CharacterType baseCharacter
function playerManager.getBaseID(character) end

--- Searches for the specified character hitbox ini using an extended Misc.resolveFile that includes the default location for character configuration files.
---@param filename string
---@param filepath string
---@return string trueFilePath
function resolveIni(filename,filepath) end

--- Returns the file path for the ini configuration for the specified character+powerup combo.
---@param character CharacterType
---@param powerup PowerupType
function getHitboxPath(character,powerup) end

--- Refreshes the character hitboxes. **Warning:** Could mess things up if used on characters that are currently not active. Use with caution.
---@param character CharacterType
function playerManager.refreshHitbox(character) end

--- The same as Player.setCostume/player:setCostume. Sets a costume for a character. If volatile is true, the costume is discarded upon next load.
---@param character CharacterType
---@param filepath string
---@param volatile boolean?
function playerManager.setCostume(character,filepath,volatile) end

--- The same as Player.getCostume/player:getCostume. Gets the name of the currently equipped costume by the specified character.
---@param character CharacterType
---@return string costumeName
function playerManager.getCostume(character) end

--- Returns the current costume name if a non-volatile costume is stored in SaveData for the character.
---@param character CharacterType
---@return string costumeName
function playerManager.getCostumeFromData(character) end

--- Returns a list of all costumes registered to the character.
---@param character CharacterType
---@return table<string> costumeNames
function playerManager.getCostumes(character) end

--- Returns the player spritesheet for the specified player and powerup given the currently equipped costume.
---@param character CharacterType
---@param powerup PowerupType
---@return Texture
function playerManager.getCostumeImage(character,powerup) end

--- Forces player keys to false if the player has won the level. Currently incompatible with multiplayer.
function winStateCheck() end

--- A list of all characters available to switch between on the overworld. Defaults to all characters unless otherwise specified in the world file.
---@type table<CharacterType>
playerManager.overrideCharacters = {}

--- Internal event.
function playerManager.onInitAPI() end

--- Internal event.
function playerManager.onStart() end

--- Internal event.
function playerManager.onLoop() end

--- Internal event.
function playerManager.onTickEnd() end

--- Internal event.
function playerManager.onDraw() end

--- Internal event.
function playerManager.onInputUpdate() end

--- Internal event.
function playerManager.onExit() end

--- Internal event.
function playerManager.onSaveGame() end

--- A custom event that runs every time a costume changes
---@param character CharacterType
---@param costume string?
function playerManager.onCostumeChange(character,costume) end

return playerManager
---@meta _

---Events, also often called "Classic Events", or "Vanilla Events", are pieces of logic that can be configured in the "Classic Events" tab in the Editor. Events are not to be confused with Event Tokens or Lunalua Events.
---
---By using Events, you can resize sections, change music, change autoscroll speed and direction and trigger other events.
---
---In addition to the editor functions, editing events in lua also allows you to add actions (functions) and Routines that execute when the event is triggered.
Events = {}

--- A table of event names currently waiting to trigger a different event.
---@type table<string>
Events.waitingTimers = {}

--- A table of timers that events in the waitingNames list are currently waiting for.
---@type table<number>
Events.waitingNames = {}

--- Returns all existing events.
---@return table<Event>
function Events.get() end

--- Returns the event object for the eventName. If no event object with eventName is found then nil is returned.
---@param eventName string
---@return table<Event>
function Events.get(eventName) end

--- Triggers an event. Functionally identical to triggerEvent(eventName).
---@param eventName string
function Events.trigger(eventName) end

--- Returns the number of Events in the level.
---@return number
function Events.count() end

--- Creates a new event of the name eventName. You can optionally provide an event to trigger, a delay on which to trigger it, and set it to automatically execute.
---@param eventName string
---@param triggerEvent string?
---@param triggerDelay number?
---@param autorun boolean?
---@return Event
function Events.add(eventName,triggerEvent,triggerDelay,autorun) end

---@class Event : LuaHelperClass
---@field idx integer The event's index in the internal list of Events. (Read-only)
---@field name string|VBStr The name of the event.
---@field isValid boolean True if the event is valid.
---@field noSmoke boolean If true, layers that are shown/hidden by this event will not spawn a smoke effect.
---@field soundID integer ID of sound effect to play. See SFX List
---@field msg string|VBStr Text message to show when the event is triggered.
---@field endGameType 0|1 0 if the event does not end the game, 1 if it ends the game.
---@field moveLayer string|VBStr The name of the layer moved by the event.
---@field moveLayerObj Layer The layer object moved by the event.
---@field moveLayerSpeedX number The layer's horizontal movement speed.
---@field moveLayerSpeedY number The layer's vertical movement speed.
---@field layersToHide table<string> A list of layers to hide. This list cannot be overwritten, but it can be added to or removed from.
---@field layersToShow table<string> A list of layers to show. This list cannot be overwritten, but it can be added to or removed from.
---@field layersToToggle table<string> A list of layers to toggle. This list cannot be overwritten, but it can be added to or removed from.
---@field triggerEvent string|VBStr Name of the event to trigger after the delay.
---@field triggerDelay number Delay before this event triggers another event.
---@field autostart boolean Whether or not the event runs immediately.
---@field autorun boolean Whether or not the event runs immediately.
---@field forceUp boolean Whether to hold the player's up key for the duration of the event.
---@field forceDown boolean Whether to hold the player's down key for the duration of the event.
---@field forceLeft boolean Whether to hold the player's left key for the duration of the event.
---@field forceRight boolean Whether to hold the player's right key for the duration of the event.
---@field forceJump boolean Whether to hold the player's jump key for the duration of the event.
---@field forceAltJump boolean Whether to hold the player's alt jump key for the duration of the event.
---@field forceAltRun boolean Whether to hold the player's run key for the duration of the event. It seems like this field was misnamed.
---@field forceDropItem boolean Whether to hold the player's alt run key for the duration of the event. It seems like this field was misnamed.
---@field forcePause boolean Whether to hold the player's drop item key for the duration of the event. It seems like this field was misnamed. There is no field corresponding to holding the pause key.
---@field sectionMusicPath table<string> Table of the paths to the custom music to set for all sections. (Read-only)
---@field sectionMusic table<integer> Table of the indices of the music to change to for all sections. (Read-only)
---@field sectionBg table<integer> Table of the indices of the backgrounds for all sections. (Read-only)
---@field position table<number> Table of section boundaries for all sections, with values left, top, right and bottom for each entry. (Read-only)
---@field positionLeft table<number> Table of section left boundaries for all sections. (Read-only)
---@field positionTop table<number> Table of section top boundaries for all sections. (Read-only)
---@field positionRight table<number> Table of section right boundaries for all sections. (Read-only)
---@field positionBottom table<number> Table of section bottom boundaries for all sections. (Read-only)
---@field autoscrollSection integer Index of the section set to autoscroll. Due to a bug this doesn't really matter and the index of the event in the events list is what determines the autosrolling section instead.
---@field autoscrollSectionObj integer Reference to the section set to autoscroll. This will return the wrong section since it is based on autoscrollSection. (Read-only but it sucks so it doesn't matter)
---@field autoscrollSpeedX number Horizontal speed of the autoscrolling section when the event triggers.
---@field autoscrollSpeedY number Horizontal speed of the autoscrolling section when the event triggers.
---@field actions table<function> Table of actions that have been added via addAction or addRoutine. (Read-only)
local Event

---@type boolean
---@deprecated Deprecated alias for noSmoke.
Event.noSmok = false

---@type boolean
---@deprecated Deprecated alias for forceUp.
Event.controlUp = false

---@type boolean
---@deprecated Deprecated alias for forceDown.
Event.controlDown = false

---@type boolean
---@deprecated Deprecated alias for forceLeft.
Event.controlLeft = false

---@type boolean
---@deprecated Deprecated alias for forceRight.
Event.controlRight = false

---@type boolean
---@deprecated Deprecated alias for forceJump.
Event.controlJump = false

---@type boolean
---@deprecated Deprecated alias for forceAltJump.
Event.controlAltJump = false

---@type boolean
---@deprecated Deprecated alias for forceAltRun.
Event.controlAltRun = false

---@type boolean
---@deprecated Deprecated alias for forceDropItem.
Event.controlDropItem = false

---@type boolean
---@deprecated Deprecated alias for forcePause.
Event.controlPause = false


--- Returns a value of the Events struct at a specific memory address-offset.
--- @param offset EventMemoryOffset Memory offset to access or modify.
--- @param type MemoryFieldType The type of data to read or write.
--- @return any value Returns the value at the specified memory offset.
function Event:mem(offset, type) end

--- Sets a value of the Events struct at a specific memory address-offset.
--- @param offset EventMemoryOffset Memory offset to access or modify.
--- @param type MemoryFieldType The type of data to read or write.
--- @param value any The value to set at the specified offset.
function Event:mem(offset, type, value) end

--- Adds a function to be triggered when the event is triggered. The function is added to the end of the .actions table of the event. The arguments will be passed to the function when it is called.
---@param action function
---@param arguments ...
function Event:addAction(action,arguments) end

--- Adds a function as a routine to be triggered when the event is triggered. The routine is added to the end of the .actions table of the event. The arguments will be passed to the routine when it is called.
---@param action Routine
---@param arguments ...
function Event:addRoutine(action,arguments) end

--- Sets the boundaries for the section with index idx to set when the event is triggered.
---@param sectionIdx integer
---@param left number
---@param top number
---@param right number
---@param bottom number
function Event:positionSection(sectionIdx,left,top,right,bottom) end

--- Triggers this event.
function Event:trigger() end

---@alias EventMemoryOffset
--- | `0x56E` # Whether to hold the run key for the duration of the event. `FIELD_BOOL`
--- | `0x570` # Whether to hold the alt run key for the duration of the event. `FIELD_BOOL`
--- | `0x572` # Whether to hold the drop item key for the duration of the event. `FIELD_BOOL`
--- | `0x574` # Whether to hold the pause key for the duration of the event. `FIELD_BOOL`
---@meta _

---BGOs (background objects) are scenery elements for levels.
BGO = {}

--- Returns a table of references to all BGOs in the level.
--- @return BGO[] bgos A table of all BGOs.
function BGO.get() end

--- Returns a table of references to all BGOs of the given id(s).
--- @param ids integer|integer[] The ID(s) of the BGOs to retrieve.
--- @return BGO[] bgos A table of all BGOs with the given ID(s).
function BGO.get(ids, sections) end

--- Returns a table of references to all BGOs that are within the rectangle defined by the 4 coordinates, where x1 and y1 must be smaller than x2 and y2 respectively.
--- @param x1 number The x-coordinate of the top-left corner of the rectangle.
--- @param y1 number The y-coordinate of the top-left corner of the rectangle.
--- @param x2 number The x-coordinate of the bottom-right corner of the rectangle.
--- @param y2 number The y-coordinate of the bottom-right corner of the rectangle.
--- @return BGO[] bgos A table of all BGOs within the specified rectangle.
function BGO.getIntersecting(x1, y1, x2, y2) end

--- Returns a table of references to all BGOs of the given id(s). Unlike `get`, the table in this should be formatted as a lookup table, where the BGO indices are the keys.
--- @param idMap table<integer, boolean> A lookup table where BGO indices are the keys.
--- @return BGO[] bgos A table of all BGOs with the given ID(s).
function BGO.getByFilterMap(idMap) end

--- Returns an iterator for iterating over a table of references to all BGOs in the level.
--- @return fun():number, BGO iterator An iterator for all BGOs.
function BGO.iterate() end

--- Returns an iterator for iterating over a table of references to all BGOs of the given id(s).
--- @param ids integer|integer[] The ID(s) of the BGOs to retrieve.
--- @return fun():number, BGO iterator An iterator for all BGOs with the given ID(s).
function BGO.iterate(ids, sections) end

--- Returns an iterator for iterating over a table of references to all BGOs that are within the rectangle defined by the 4 coordinates, where x1 and y1 must be smaller than x2 and y2 respectively.
--- @param x1 number The x-coordinate of the top-left corner of the rectangle.
--- @param y1 number The y-coordinate of the top-left corner of the rectangle.
--- @param x2 number The x-coordinate of the bottom-right corner of the rectangle.
--- @param y2 number The y-coordinate of the bottom-right corner of the rectangle.
--- @return fun():number, BGO iterator An iterator for all BGOs within the specified rectangle.
function BGO.iterateIntersecting(x1, y1, x2, y2) end

--- Returns an iterator for iterating over a table of references to all BGOs of the given id(s). Unlike `iterate`, the table in this should be formatted as a lookup table, where the BGO indices are the keys.
--- @param idMap table<number, boolean> A lookup table where BGO indices are the keys.
--- @return fun():number, BGO iterator An iterator for all BGOs with the given ID(s).
function BGO.iterateByFilterMap(idMap) end

---@type table<number, BGOConfig>
BGO.config = {}

---@class BGO
---@field isValid boolean Validates that the BGO object exists. (Read-only)
---@field isHidden boolean Whether or not the BGO is currently visible.
---@field idx integer The BGO's index in the internal list of BGOs. (Read-only)
---@field id integer The BGO's ID
---@field data table The BGO's Data Table.
---@field x number The BGO's x coordinate.
---@field y number The BGO's y coordinate.
---@field width number The BGO's width.
---@field height number The BGO's height.
---@field speedX number The BGO's horizontal speed. Unused.
---@field speedY number The BGO's vertical speed. Unused.
---@field layer Layer The layer of the BGO.
---@field layerObj Layer The layer of the BGO.
---@field layerName string|VBStr The name of the BGO's layer.
---@field lightSource Light The Light Source attached to the BGO.
local BGOInstance = {}

--- Transforms the BGO into a BGO of a different ID. Centered defaults to true and will cause the transformation to happen relative to the center of the old and new BGO sizes.
--- @param newID number The new BGO ID.
--- @param centered boolean? Whether to transform centered. Defaults to true.
function BGOInstance:transform(newID, centered) end
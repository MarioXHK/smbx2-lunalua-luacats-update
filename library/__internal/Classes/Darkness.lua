---@meta _

---The Darkness class allows you to create and manipulate darkness fields and lighting.
Darkness = {}

--- Creates a new darkness field in the scene.
--- @param args table The arguments for the darkness field.
--- @return DarknessField field The created darkness field.
function Darkness.create(args) end

--- Creates a new light source, but does not add it to the scene.
--- @param args table The arguments for the light source.
--- @return Light source The created light source.
function Darkness.light(args) end

--- Creates a new light source, but does not add it to the scene.
--- @param x number The x position of the light source.
--- @param y number The y position of the light source.
--- @param radius number The radius of the light source.
--- @param brightness number The brightness of the light source.
--- @param color Color The color of the light source.
--- @return Light source The created light source.
function Darkness.light(x, y, radius, brightness, color) end

--- Creates a new light source, but does not add it to the scene.
--- @param x number The x position of the light source.
--- @param y number The y position of the light source.
--- @param radius number The radius of the light source.
--- @param brightness number The brightness of the light source.
--- @param color Color The color of the light source.
--- @param flicker boolean Whether the light should flicker.
--- @return Light source The created light source.
function Darkness.light(x, y, radius, brightness, color, flicker) end

--- Adds a light to the global light list, adding it to every darkness field in the scene.
--- @param light Light The light to add.
--- @return Light light The added light.
function Darkness.addLight(light) end

--- Removes a light from the global light list, removing it from the scene (unless it has been added to a specific darkness field separately).
--- @param light Light The light to remove.
function Darkness.removeLight(light) end

---@enum Darkness.falloff
Darkness.falloff = {
	--- A light falloff mode that fades the light with the inverse square of the distance (closest to physically accurate).
	---@type string
	INV_SQR = "",
	--- A light falloff mode that fades the light linearly with distance.
	---@type string
	LINEAR = "",
	--- A light falloff mode that cuts off the light suddenly as the distance passes a threshold.
	---@type string
	HARD = "",
	--- A light falloff mode that fades the light using an S-curve sigmoid function.
	---@type string
	SIGMOID = "",
	--- A light falloff mode that steps the light intensity in linear, hard-edged stages.
	---@type string
	STEP = "",
	--- A light falloff mode that steps the light intensity in hard-edges stages following the inverse square of the distance.
	---@type string
	SQR_STEP = "",
	--- The default light falloff mode. Equivalent to the inverse square falloff.
	---@type string
	DEFAULT = "",
}

---@enum Darkness.shadow
Darkness.shadow = {
	--- No shadows will be cast by objects.
	---@type string
	NONE = "",
	--- Soft shadows will be cast by objects. *This is performance intensive!*
	---@type string
	RAYMARCH = "",
	--- Hard shadows will be cast by objects. *This is performance intensive!*
	---@type string
	HARD_RAYMARCH = "",
	--- The default shadow casting mode. Equivalent to no shadows. (`Darkness.shadow.NONE`)
	---@type string
	DEFAULT = "",
}

---@enum Darkness.lighttype
Darkness.lighttype = {
	--- A light source emanating from a single point in all directions.
	---@type integer
	POINT = 0,
	--- A light source emanating from a single point in a cone with a given width and direction.
	---@type integer
	SPOT = 1,
	--- A light source emanating from an axis-aligned rectangle.
	---@type integer
	BOX = 2,
	--- A light source emanating from a line defined by 2 points.
	---@type integer
	LINE = 3,
}

---@enum Darkness.priority
Darkness.priority = {
	--- A sorting method to determine which lights should be drawn if too many are visible. Prioritises those close to the centre of the screen.
	---@type integer
	DISTANCE = 0,
	--- A sorting method to determine which lights should be drawn if too many are visible. Prioritises lights with a larger radius.
	---@type integer
	SIZE = 1,
	--- A sorting method to determine which lights should be drawn if too many are visible. Prioritises brighter lights.
	---@type integer
	BRIGHTNESS = 2,
	--- The default light sorting method. Equivalent to sorting by distance from the centre of the screen. (`Darkness.priority.DISTANCE`)
	---@type integer
	DEFAULT = 0,
}

---@class DarknessField
---@field isValid boolean Returns `true` if the darkness field has not been destroyed. (Read-only)
---@field falloff Darkness.falloff The path to the falloff function used by this darkness field. Can be directly assigned values from the `Darkness.falloff` enum. *myField:rebuildShader() must be called after modifying this value*
---@field shadows Darkness.shadow The path to the shadow casting function used by this darkness field. Can be directly assigned values from the `Darkness.shadow` enum. *myField:rebuildShader() must be called after modifying this value*
---@field maxLights integer The maximum number of lights that this darkness field can display at any one time. *myField:rebuildShader() must be called after modifying this value*
---@field uniforms table Shader uniforms to be supplied to the darkness rendering function.
---@field priorityType Darkness.priority The sorting method used by this darkness field to determine how to choose which lights should be displayed when too many are on screen at once. Should be assigned values from the `Darkness.priority` enum.
---@field bounds RECT? The optional bounding box for the darkness field, outside which neither it nor any of its lights will be visible. Can be assigned nil to display the field over the entire section.
---@field boundBlendLength number The length of the fade at the edges of the darkness field bounding box. Only used if `bounds` is not nil.
---@field section table<integer,number> The section to display the darkness field in. If set to `-1`, the darkness field will be visible in every section. If set to a list of numbers, the darkness field will be visible in every section in the list.
---@field ambient Color The ambient light color of the darkness field. When no other light is illuminating the scene, this color will be used as a base light level.
---@field priority number The render priority of the darkness field and its contained lights and shadows.
---@field additiveBrightness boolean If set to `true`, total light levels greater than `1` will cause "overbrightening", causing light bloom. If set to `false`, total light levels will be capped at `1`, which fully illuminates the scene.
---@field enabled boolean Enables or disables the darkness field.
---@field shader Shader The shader used by the darkness rendering function. **Modifying this value may cause things to break**
---@field subshaders table<Shader> A list of shaders used by the darkness rendering function, automatically generated by `myField:rebuildShader()` to save on performance. **Modifying this value may cause things to break**
local DarknessFieldInstance = {}

--- Adds a light to this darkness field only.
--- @param light Light The light to add.
--- @return Light light The added light.
function DarknessFieldInstance:addLight(light) end

--- Removes a light from this darkness field only.
--- @param light Light The light to remove.
function DarknessFieldInstance:removeLight(light) end

--- Recompiles the darkness field's shader. This is necessary when updating certain values in the field data, such as `maxLights`, `falloff`, and `shadows`.
function DarknessFieldInstance:rebuildShader() end

--- Destroys the darkness field, removing it from the scene and preventing it from being reused.
function DarknessFieldInstance:destroy() end

---@class Light
---@field isValid boolean Returns true if the light has not been destroyed. (Read-only)
---@field x number The X coordinate of the light source.
---@field y number The Y coordinate of the light source.
---@field radius number The falloff radius of the light source.
---@field brightness number The brightness intensity of the light source.
---@field intensity number The brightness intensity of the light source.
---@field color Color The color of the light source.
---@field flicker boolean Whether the light should flicker slightly.
---@field type Darkness.lighttype The light source type, from the Darkness.lighttype list. *Be sure to set necessary additional values when changing this to SPOT or BOX*
---@field dir Vector2 The direction of the light. *Only used when type is SPOT or LINE*
---@field direction Vector2 The direction of the light. *Only used when type is SPOT or LINE*
---@field spotangle number The angular width of the spot light, in degrees. *Only used when type is SPOT*
---@field spotpower number The sharpness power of the edges of the spot light. Higher values means sharper edges. *Only used when type is SPOT*
---@field width number The width of the box light source. *Only used when type is BOX*
---@field height number The height of the box light source. Only used when type is BOX
local LightInstance = {}

--- Attaches the light to an object, automatically updating its position to match the object it is attached to.
--- @param object table The object to attach the light to.
--- @param snap boolean Whether to snap the light to the centre of the object.
function LightInstance:attach(object, snap) end

--- Detaches the light from a previously attached object.
function LightInstance:detach() end

--- Removes the light from all darkness fields, including the global light list, and prevents it from being reused.
function LightInstance:destroy() end

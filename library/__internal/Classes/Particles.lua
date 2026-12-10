---@meta _
-- To be fair to any inaccuracies, as of rn the page for particles isn't even finished. What the frick?

-- The Particles class handles particle and ribbon effects, including the ones used by some NPCs such as Foos [ID 401], Grafs [IDs 492, 493, 719], and King Bills [IDs 428, 429] as well as the [Section] weather effects.
Particles = {}

---@class Particles.Emitter
---@field isValid boolean Validates that the emitter object exists. (Read-only)
---@field enabled boolean Whether the emitter is currently emitting new particles, if it has a `rate` greater than 0. Toggling this property does not affect existing particles.
---@field x number The x position of the emitter.
---@field y number The y position of the emitter.
---@field initPrewarm number The number of seconds the emitter prewarms (instantly processes as if it has already been running for that long).
---@field prewarm number The timer for prewarming the emitter. Counts down from `initPrewarm`.
---@field hasPrewarmed boolean If true, the emitter has processed its prewarming.
---@field isFlippedX boolean If true, the emitter is mirrored horizontally.
---@field isFlippedY boolean If true, the emitter is mirrored vertically.
---@field particles table An ordered list of all existing particles created by the emitter.
---@field forcefields table A list of references to all PointField and LineField objects affecting the emitter, regardless of whether they attract or repel particles.
---@field forcefieldAttractors table A list of references to all PointField and LineField objects affecting the emitter that attract particles.
---@field forcefieldRepulsors table A list of references to all PointField and LineField objects affecting the emitter that repel particles.
---@field desapwnCount integer The despawn timer for the emitter when it's being drawn offscreen. Counts down from `despawnTime`.
---@field despawnTime integer The number of ticks before the emitter despawns when it's being drawn offscreen.
local Emitter

---Get the default value of a given parameter.
---@param name string name The name of the parameter.
---@return function?
function Emitter:getParamDefault(name) end

---Sets the value of a given parameter.
---@param name string name The name of the parameter.
---@param value number value to set the parameter to. This can be set directly, or can be passed a string in the format used in a particle descriptor file.
---@param stack table?
function Emitter:setParam(name,value,stack) end

---Flips the emitter horizontally.
function Emitter:FlipX() end

---Flips the emitter vertically.
function Emitter:FlipY() end

---Attaches the emitter to a given Camera object.
---@function Emitter:attachToCamera
---@param cam Camera The camera to attach the emitter to.
---@param snap boolean? Whether the emitter should snap to the centre of the camera, or retain its initial offset. Defaults to true
function Emitter:AttachToCamera(cam, snap) end

---Attaches the emitter to an object.
---@param object table The object to attach the emitter to.
---@param snap boolean? Whether the emitter should snap to the object, or retain its initial offset.
---@param flipDirection boolean? If the object can change direction (for example, it is an NPC or Player), this setting will flip the emitter to match the direction of the attached object.
---@param startDirection DirectionType? If `flipDirection` is true, this setting can override the emitters initial direction, otherwise it will be assumed to be facing the same direction as the object it is attached to.
function Emitter:Attach(object, snap, flipDirection, startDirection) end

---Gets the offset from an attached object. Returns two values, in the form `x,y`.
---@return number x
---@return number y
function Emitter:GetOffset() end

---Sets the offset from an attached object.
---@param x number
---@param y number
function Emitter:SetOffset(x,y) end

---Removes the emitter from an attached object. 
function Emitter:Detach() end

---Instantly destroys all particles spawned by this emitter.
function Emitter:KillParticles() end

---Instantly destroys all particles spawned by this emitter, and prevents more from spawning. This permanently destroys the emitter.
function Emitter:Destroy() end

---Updates the prewarm state of an emitter, allowing to prewarm effect to be recalculated.
---@param value number time How long to prewarm the emitter for.
function Emitter:setPrewarm(value) end

---Counts the number of live particles spawned by this emitter.
---@return number
function Emitter:Count() end

---Resizes the emitter (only applies to newly spawned particles).
---@param n number scale The scale multiplier to resize the emitter by.
function Emitter:Scale(n) end

---Instantly emits particles from the emitter.
---@param n integer? amount The number of particles to emit.
function Emitter:Emit(n) end

---Updates and draws the particles to the scene. Should be called inside `onDraw` on `onCameraDraw`, and is required for particles to appear in the scene.
---@function Emitter:draw
---@param priority number|table? The render priority to draw the particles at. (or all of these arguments as a named table)
---@param nocull boolean? If true, the particles will still be updated and drawn even if they are offscreen.
---@param target CaptureBuffer? The render target to draw the particles to.
---@param sceneCoords boolean? Whether the particles should be drawn in world space or screen space.
---@param color Color? A global tint for all particles produced by the emitter.
---@param timeScale number? A multiplier for the speed of time for the emitter.
---@param updateWhilePaused boolean? Whether the emitter should be updated even when the game is paused.
function Emitter:Draw(priority, nocull, target, sceneCoords, color, timeScale, updateWhilePaused) end

---@class Particles.Ribbon
local Ribbon

---Flips the emitter horizontally.
function Ribbon:FlipX() end

---Flips the emitter vertically.
function Ribbon:FlipY() end

---Instantly destroys the trail spawned by this emitter.
function Ribbon:KillTrail() end

---Instantly destroys the trail spawned by this emitter, and prevents more from spawning. This permanently destroys the emitter.
function Ribbon:Destroy() end

---Counts the number of live trail segments spawned by this emitter.
---@return number
function Ribbon:Count() end

---Resizes the emitter (only applies to newly spawned trail segments).
---@param scale number The scale multiplier to resize the emitter by.
function Ribbon:Scale(scale) end

---Instantly emits trail segments from the emitter.
---@param amount integer The number of segments to emit.
function Ribbon:Emit(amount) end

---Breaks the trail off and starts a new trail on the next emit.
function Ribbon:Break() end

---Updates and draws the trail to the scene. Should be called inside `onDraw` on `onCameraDraw`, and is required for trails to appear in the scene.
---@param priority number? The render priority to draw the trail at.
---@param target CaptureBuffer? The render target to draw the trail to.
---@param sceneCoords boolean? Whether the trail should be drawn in world space or screen space.
---@param color Color? A global tint for all segments produced by the emitter.
---@param timeScale number? A multiplier for the speed of time for the emitter.
---@param updateWhilePaused boolean? Whether the emitter should be updated even when the game is paused.
function Ribbon:Draw(priority, target, sceneCoords, color, timeScale, updateWhilePaused) end

---@class Particles.Col
local Col

---@class Particles.Grad
local Grad

---Gets the value of the gadient at a given index. Equivalent to `myGrad(x)`.
---@param x number
---@return unknown
function Grad:get(x) end

---@class Particles.PointField
local PointField

---Gets the strength of a point field at a given location, returning both x and y components of the force.
---@param x number
---@param y number
---@return number x
---@return number y
function PointField:get(x,y) end

---Adds an @{Emitter} to the force field, allowing the field to affect the particles produced by it.
---@param emitter Particles.Emitter The emitter to add.
---@param attract boolean? Whether this force field should attract or repel these particles.
function PointField:addEmitter(emitter,attract) end

---Removes an @{Emitter} from the force field, preventing the field from affecting the particles produced by it.
---@param emitter Particles.Emitter The emitter to remove.
function PointField:removeEmitter(emitter) end

---@class Particles.LineField
local LineField

---Gets the strength of a line field at a given location, returning both x and y components of the force.
---@param x number
---@param y number
---@return number x
---@return number y
function LineField:get(x,y) end

---Adds an @{Emitter} to the force field, allowing the field to affect the particles produced by it.
---@param emitter Particles.Emitter The emitter to add.
---@param attract boolean Whether this force field should attract or repel these particles.
function LineField:addEmitter(emitter,attract) end

---Removes an @{Emitter} from the force field, preventing the field from affecting the particles produced by it.
---@param emitter Particles.Emitter The emitter to remove.
function LineField:removeEmitter(emitter) end

--- Creates a new Emitter object from the .ini file specified for *source* at the given position. If *prewarm* is specified, the emitter will begin emitting as if that many seconds have already passed. Emitters are the source objects for particle effects; they contain the definition of a particle system and spawn the particles.
---@param x number
---@param y number
---@param source string
---@param prewarm number?
---@return Particles.Emitter
function Particles.Emitter(x,y,source,prewarm) end

--- Creates a new Ribbon object from the .ini file specified for `source` at the given position. Ribbons are the source objects for ribbon trails; they contain the definition of a ribbon trail and spawn the trail segments.
---@param x number
---@param y number
---@param source string
function Particles.Ribbon(x,y,source) end

--- Loads a set of particle properties from the specified descriptor file. Returns two tables, the first containing the parsed values, and the second containing a stack of variables; The first table can be fed into `Particles.Emitter` or `Particles.Ribbon`.
---@param path string
---@return table result
---@return table stack
function Particles.loadEmitterProperties(path) end

--- Creates a new Col object that represents the Colour type in descriptor files. This is a distinct object type from the Color class used exclusively by the particle system.
---@param r number
---@param g number
---@param b number
---@param a number
---@return Particles.Col color
function Particles.Col(r,g,b,a) end

--- Creates a new Grad object that represents the gradient type in descriptor files. points is an ordered list of numbers between 0 and 1 representing the key positions along the gradient and vals is the corresponding ordered list of the values at those positions. res is optional and determines the precision of the gradient; a higher number means higher precision (default 512).
---@param points table
---@param vals table
---@param res number
---@return Particles.Grad gradient
function Particles.Grad(points,vals,res) end

--- Creates a new PointField object at the given coordinates. PointFields are force field objects that can affect the movement of particles, defined by a single point of attraction or repulsion.
---@param x number
---@param y number
---@param radius number
---@param strength number
---@param falloff function?
---@return Particles.PointField
function Particles.PointField(x,y,radius,strength,falloff) end

--- Creates a new LineField object at the given coordinates. LineFields are force field objects that can affect the movement of particles, defined by a line segment of attraction or repulsion.
---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@param radius number
---@param strength number
---@param falloff function?
function Particles.LineField(x1,y1,x2,y2,radius,strength,falloff) end

--- Creates a new Col object that represents the Colour type in descriptor files. This is a distinct object type from the Color class used exclusively by the particle system.
---@param rgba integer
---@return Particles.Col color
function Particles.ColFromHexRGBA(rgba) end

--- Creates a new Col object that represents the Colour type in descriptor files. This is a distinct object type from the Color class used exclusively by the particle system.
---@param rgb integer
---@return Particles.Col color
function Particles.ColFromHexRGB(rgb) end

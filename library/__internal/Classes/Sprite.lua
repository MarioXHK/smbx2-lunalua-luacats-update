---@meta _

-- This file needs a lot of work.

---The Sprite class is designed for more in-depth drawing functions, without the use of Graphics.glDraw. It is used to create objects that can be moved, rotated, animated, stretched, and applied to an object hierarchy using Transforms.
Sprite = {}

---@enum Sprite.ScaleType
Sprite.barscale = {
    BOTH = 0,
    HORIZONTAL = 1,
    VERTICAL = -1,
}

Sprite.align = {}

---@type Vector2
Sprite.align.LEFT = vector(0,0.5)

---@type Vector2
Sprite.align.BOTTOMRIGHT = vector(1,1)

---@type Vector2
Sprite.align.CENTER = vector(0.5,0.5)

---@type Vector2
Sprite.align.MIDDLE = vector(0.5,0.5)

---@type Vector2
Sprite.align.TOP = vector(0.5,0)

---@type Vector2
Sprite.align.BOTTOMLEFT = vector(0,1)

---@type Vector2
Sprite.align.TOPLEFT = vector(0,0)

---@type Vector2
Sprite.align.TOPRIGHT = vector(1,0)

---@type Vector2
Sprite.align.RIGHT = vector(1,0.5)

---@type Vector2
Sprite.align.CENTRE = vector(0.5,0.5)

---@type Vector2
Sprite.align.BOTTOM = vector(0.5,1)

---Creates a new Progress Bar.
---@param args table
---@return SpriteBar bar
function Sprite.bar(args) end

---Creates a new Box-shaped Sprite object
---@param args table
---@return Sprite sprite
function Sprite.box(args) end

---Creates and draws a Sprite object immediately. This function is slow and is not recommended. Sprite.box is preferred for almost all use cases. This function accepts all arguments from Graphics.glDraw (see Graphics) with the exception of: vertexCoords, textureCoords, texture, and primitive.
---@param args table
function Sprite.draw(args) end

---Creates a new Poly-shaped Sprite object.
---@param args table
---@return Sprite sprite
function Sprite.poly(args) end

---Creates a new Circle-shaped Sprite object.
---@param args table
---@return Sprite sprite
function Sprite.circle(args) end

---Creates a new Sprite object. The supplied arguments will determine the shape of the object.
---@param args table
---@return Sprite sprite
function Sprite(args) end

---@class Sprite.Shared : Transformable
--- @field x number The local x coordinate of the Sprite/Bar.
--- @field y number The local y coordinate of the Sprite/Bar.
--- @field position Vector2 The local position of the Sprite/Bar.
--- @field rotation number The local rotation of the Sprite/Bar, in degrees.
--- @field scale number The local scale of the Sprite/Bar.
--- @field texture LuaImageResource The image displayed on the Sprite/Bar.
--- @field image LuaImageResource The image displayed on the Sprite/Bar.
--- @field width number The width of a Box-shaped Sprite/Bar.
--- @field height number The height of a Box-shaped Sprite/Bar.
--- @field wposition Vector2 The global position of the Sprite/Bar. Can only by modified by directly assigning to the field.
--- @field wrotation number The global rotation of the Sprite/Bar, in degrees.
--- @field wscale Vector2 The global scale of the Sprite. Can only by modified by directly assigning to the field.
--- @field pivot Vector2 The relative pivot position of the Sprite/Bar object (between (0,0) and (1,1)). This is unused in Poly-shaped Sprite/Bar objects.
--- @field align Vector2 The relative pivot position of the Sprite/Bar object (between (0,0) and (1,1)). This is unused in Poly-shaped Sprite/Bar objects.
--- @field transform Transform The Transform object that defines the Sprite/Bar's position, rotation, and scale. (Read-only)
--- @field parent Transform The parent Transform object of the Sprite/Bar. Will be nil if no parent exists.
--- @field up Vector2 The local "up" vector of the Sprite/Bar. Can only by modified by directly assigning to the field.
--- @field right Vector2 The local "right" vector of the Sprite/Bar. Can only by modified by directly assigning to the field.
--- @field wup Vector2 The global "up" vector of the Sprite/Bar. Can only by modified by directly assigning to the field.
--- @field wright Vector2 The global "right" vector of the Sprite/Bar. Can only by modified by directly assigning to the field.
--- @field siblingIdx number The sibling index of the Sprite/Bar in its parent Transform's child list.
--- @field root Transform The topmost parent Transform in the scene hierarchy.
local SharingIsCaring

---@class Sprite : Sprite.Shared
--- @field radius number The radius of a Circle-shaped Sprite.
--- @field verts Vector2[] A list of vertices in a Poly-shaped Sprite.
--- @field texpivot Vector2 The relative pivot position of the texture on the Sprite (between (0,0) and (1,1)).
--- @field texalign Vector2 The relative pivot position of the texture on the Sprite (between (0,0) and (1,1)).
--- @field bordertexture LuaImageResource The image displayed on the Sprite's border, if one exists. This is unused in Poly-shaped Sprite objects.
--- @field borderimage LuaImageResource The image displayed on the Sprite's border, if one exists. This is unused in Poly-shaped Sprite objects.
--- @field borderwidth number The width of the Sprite border. 0 can be used to disable the border entirely. This is unused in Poly-shaped Sprite objects.
--- @field frames number|number[] The number of frames the texture contains. If assigned to a single number, the frames will be assumed to stack vertically. Otherwise, if a two-number table is assigned, the first number will provide the horizontal frame count and the second will provide the vertical frame count.
--- @field textransform Transform The Transform object that defines the texture's position, rotation, and scale on the Sprite.
--- @field vertexCount number The number of vertices in the Sprite object.
--- @field texposition Vector2 The relative position of the texture within the Sprite.
--- @field texrotation number The relative rotation of the texture within the Sprite, in degrees.
--- @field texscale Vector2 The relative size of the texture within the Sprite, in pixels.
--- @field texwposition Vector2 The global position of the texture within the Sprite. Can only by modified by directly assigning to the field.
--- @field texwrotation number The global rotation of the texture within the Sprite, in degrees.
--- @field texwscale Vector2 The global size of the texture within the Sprite, in pixels. Can only by modified by directly assigning to the field.
local Sprite = {}

---Gets the number of vertices in this `Sprite` object.
---@return number vertices
function Sprite:getVertexCount() end

---@class Sprite.DrawArgs : GL.DrawArgs
---@field frame number|table<number>? The current frame to draw, using the same format as the `frames` parameter used when creating the Sprite.
---@field bordercolor Color? The color to tint the Sprite border. Defaults to `Color.white`.
---@field bordershader Shader? The shader to apply to the Sprite border. Defaults to `nil`.
---@field borderuniforms table? The uniform list to pass to the Sprite border shader. If not provided, the main `uniforms` list will be used.
---@field borderattributes table? The attribute list to pass to the Sprite border shader. If not provided, the main `attributes` list will be used.
local DrawArgs


---Draws the Sprite object to the screen. This function accepts all arguments from `Graphics.glDraw` (see Graphics) with the exception of: `vertexCoords`, `textureCoords`, `texture`, and `primitive`
---@param args Sprite.DrawArgs
function Sprite:draw(args) end

--- Rotates the texture transform by the specified number of degrees.
--- @param angle number The angle to rotate by.
--- @param worldspace boolean? If `true`, the rotation will occur in world space. Defaults to `false`.
function Sprite:texrotate(angle, worldspace) end

---Moves the texture by the given vector.
---## Usage
---```lua
---mySprite:textranslate(vector.up2, true)
---```
---@param vector2 Vector2 The motion vector to apply.
---@param worldspace boolean? Whether the motion should be applied in world-space. Defaults to `false`.
function Sprite:textranslate(vector2, worldspace) end

---@class Bar.DrawArgs : GL.DrawArgs
---@field barcolor Color? The color to tint the Bar.
---@field bgcolor Color? The color to tint the background.
---@field trailcolor Color? The color to tint the Bar trail.
---@field bgshader Shader? The shader to apply to the background behind the Bar. Defaults to `nil`.
---@field bguniforms table? The uniform list to pass to the Bar background shader. If not provided, the main `uniforms` list will be used.
---@field bgattributes table? The attribute list to pass to the Bar background shader. If not provided, the main `attributes` list will be used.
---@field trailshader Shader? The shader to apply to the Bar trail. Defaults to `nil`.
---@field trailuniforms table?The uniform list to pass to the Bar trail shader. If not provided, the main `uniforms` list will be used.
---@field barattributes table? The attribute list to pass to the Bar trail shader. If not provided, the main `attributes` list will be used.
local BarArgs

---@class SpriteBar : Sprite.Shared
--- @field bgbordertexture LuaImageResource? The image displayed on the Bar background's border. If set to `nil`, the `bgtexture` field will be used.
--- @field bgborderimage LuaImageResource? The image displayed on the Bar background's border. If set to `nil`, the `bgtexture` field will be used.
--- @field bgtexture LuaImageResource The image displayed on the Bar background.
--- @field bgimage LuaImageResource The image displayed on the Bar background.
--- @field trailtexture LuaImageResource? The image displayed on the Bar trail.
--- @field trailimage LuaImageResource? The image displayed on the Bar trail.
--- @field trailvalue number The value of the Bar trail, between 0 and 1.
--- @field scaletype Sprite.ScaleType Wich axes the Bar will scale on when the value changes.
--- @field trailspeed boolean How fast the trail value will follow the main value. Set to 0 to remove the trail entirely.
--- @field pausetrail boolean If set to `true`, the trail will stop updating, and will resume when pausetrail is set to `false` again.
--- @field autopausetrail boolean If set to `true`, the trail will stop updating automatically when the game is paused, and resume when the game resumes.
--- @field barpivot Vector2 The relative pivot position of the main Bar, used to determine how the Bar scales (between (0,0) and (1,1)).
--- @field baralign Vector2 The relative pivot position of the main Bar, used to determine how the Bar scales (between (0,0) and (1,1)).
local SpriteBar

---Draws the Sprite object to the screen. This function accepts all arguments from `Graphics.glDraw` (see Graphics) with the exception of: `vertexCoords`, `textureCoords`, `texture`, and `primitive`
---@param args Bar.DrawArgs
function SpriteBar:draw(args) end
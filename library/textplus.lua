---@meta textplus

-- Textplus is a library for advanced text rendering. It features text rendering options such as custom fonts, render tags, colors, icons, and shaders.
local textplus = {}

---@class Font
local Font

---@class CharacterCodes
local CharacterCodes

---@class FormattedText
local FormattedText

---@class TextplusLayout
---@field width number Width of the layout.
---@field height number Height of the layout.
local TextplusLayout

---@class TP.FormattingArgs
---@field font Font? The font to use
---@field color Color? Tint
---@field xscale number? Horizontal scale factor
---@field yscale number? Vertical scale factor
local FormattingArgs

---@class TP.RenderArgs
---@field x number X-Coordinate to render from
---@field y number Y-Coordinate to render from
---@field layout TextplusLayout The text layout to render.
---@field limit number? Maximum number of characters to render. The rest will be truncated.
---@field sceneCoords boolean? If set to true, scene coordinates are used.
---@field priority number? Render priority. Defaults to 0.
---@field target CaptureBuffer? CaptureBuffer to render to.
---@field shader Shader? Shader to render text with.
---@field color Color? Tint
local RenderArgs

---@class TP.PrintArgs
---@field x number X-Coordinate to render from
---@field y number Y-Coordinate to render from
---@field text string The text to render.
---@field maxWidth number? Maximum width for the text to fit in.
---@field limit number? Maximum number of characters to render. The rest will be truncated.
---@field pivot Vector2? Pivot point to align the center against.
---@field sceneCoords boolean? If set to true, scene coordinates are used.
---@field priority number? Render priority. Defaults to 0.
---@field target CaptureBuffer? CaptureBuffer to render to.
---@field shader Shader? Shader to render text with.
---@field color Color? Tint
local PrintArgs

--- Takes an input text and lays it out (wraps it), returning the layout that can be used for rendering.
---@param input string|FormattedText
---@return TextplusLayout
function textplus.layout(input) end

--- Takes an input text and lays it out (wraps it), returning the layout that can be used for rendering. A maximum width can be provided for wrapping.
---@param input string|FormattedText
---@param maxWidth number?
---@return TextplusLayout
function textplus.layout(input,maxWidth) end

--- Takes an input text and lays it out (wraps it), returning the layout that can be used for rendering. If the input text is a string, layout internally calls parse(). As such, the optional overloads for parse are also available for this function. They are only relevant when providing an unparsed string input text.
---@param input string|FormattedText
---@param maxWidth number?
---@param formattingArgs TP.FormattingArgs?
---@param customTags table<function>?
---@param autoSelfClosingTags table<string>?
---@return TextplusLayout
function textplus.layout(input,maxWidth,formattingArgs,customTags,autoSelfClosingTags) end

--- Loads a font of a given filename. The filename corresponds to the relative path from the level folder to the font ini.
---@param filename string
---@return Font
function textplus.loadFont(filename) end

--- Parses the input text, returning a table containing formatted text information that can be used as input to other functions.
---@param text string|table<CharacterCodes>
---@return FormattedText formattedText
function textplus.parse(text) end

--- Parses the input text, returning a table containing formatted text information that can be used as input to other functions.
---@param text string|table<CharacterCodes>
---@param formattingArgs TP.FormattingArgs?
---@return FormattedText formattedText
function textplus.parse(text,formattingArgs) end

--- Parses the input text, returning a table containing formatted text information that can be used as input to other functions. Additionally, custom tags can be provided. Each custom tag handler also gets passed the formattingArgs table, so you can expand it with whatever arguments you need for your custom tags.
---@param text string|table<CharacterCodes>
---@param formattingArgs TP.FormattingArgs?
---@param customTags table<function>?
---@return FormattedText formattedText
function textplus.parse(text,formattingArgs,customTags) end

--- Parses the input text, returning a table containing formatted text information that can be used as input to other functions. This overload is mostly identical to the previous one, but additionally allows you to provide a string of tags that are considered automatically self-closing. More info on that in the tag section below.
---@param text string|table<CharacterCodes>
---@param formattingArgs TP.FormattingArgs?
---@param customTags table<function>?
---@param autoSelfClosingTags table<string>?
---@return FormattedText formattedText
function textplus.parse(text,formattingArgs,customTags,autoSelfClosingTags) end

---Convenience function to parse/layout/render text all at once. Accepts all parameters as named
--- arguments, and extra named arguments will be treated as formatting data.
---@param args unknown?
---@return ...
function textplus.print(args) end

---Renders a text layout
---@param args unknown?
---@return ...
function textplus.render(args) end

---Function to turn a UTF-8 string into a table of character codes.
---@param input string
---@return table<CharacterCodes>
function textplus.strToCodes(input) end

---
---@type table
textplus.settings = nil

---
---@type string
textplus.version = nil

return textplus
